import 'package:drift/drift.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:quivow_app/core/constants.dart';
import 'package:quivow_app/core/providers/app_providers.dart';
import 'package:quivow_app/data/local/app_database.dart';
import 'package:quivow_app/data/repositories/challenge_repository.dart';
import 'package:quivow_app/domain/challenge_status.dart';
import 'package:quivow_app/domain/progress_calculator.dart';

class HistoryScreen extends ConsumerStatefulWidget {
  const HistoryScreen({super.key});

  @override
  ConsumerState<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends ConsumerState<HistoryScreen> {
  int _refreshToken = 0;

  Future<({
    List<Challenge> challenges,
    List<FailureEvent> failures,
    Challenge? latest,
    List<DailyMoodNote> dailyMoodNotes,
  })> _loadData() async {
    final repo = ref.read(challengeRepositoryProvider);
    final db = ref.read(databaseProvider);
    final challenges = await (db.select(db.challenges)
          ..orderBy([(t) => OrderingTerm.desc(t.startAt)]))
        .get();
    final failures = await repo.recentFailureEvents(limit: 50);
    final latest = challenges.isEmpty ? null : challenges.first;
    final dailyMoodNotes = latest == null
        ? <DailyMoodNote>[]
        : await repo.listDailyMoodNotes(challengeId: latest.id, limit: 50);
    return (
      challenges: challenges,
      failures: failures,
      latest: latest,
      dailyMoodNotes: dailyMoodNotes,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('기록')),
      body: FutureBuilder<
          ({
            List<Challenge> challenges,
            List<FailureEvent> failures,
            Challenge? latest,
            List<DailyMoodNote> dailyMoodNotes,
          })>(
        future: _loadData(),
        builder: (context, snap) {
          if (snap.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snap.hasError) {
            return Center(child: Text('기록을 불러오지 못했어요. (${snap.error})'));
          }
          final data = snap.data!;
          if (data.challenges.isEmpty && data.failures.isEmpty) {
            return const Center(child: Text('아직 기록이 없어요.'));
          }
          final fmt = DateFormat.yMMMd('ko');
          return ListView(
            key: ValueKey(_refreshToken),
            padding: const EdgeInsets.all(16),
            children: [
              Text(
                '챌린지',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 8),
              ...data.challenges.map((c) {
                final status = ChallengeStatus.fromString(c.status);
                return ListTile(
                  title: Text('${c.targetDays}일 · ${_statusLabel(status)}'),
                  subtitle: Text(
                    '${fmt.format(c.startAt)}${c.endedAt != null ? ' — ${fmt.format(c.endedAt!)}' : ''} · ${dayLabel(c.lastCommittedElapsed)}',
                  ),
                );
              }),
              const SizedBox(height: 24),
              Text(
                '하루 기분 메모',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 8),
              if (data.latest == null)
                const Text('메모를 남길 챌린지가 없어요.')
              else ...[
                FilledButton.tonalIcon(
                  onPressed: () => _pickDateAndEditNote(
                    context: context,
                    challenge: data.latest!,
                  ),
                  icon: const Icon(Icons.edit_calendar),
                  label: const Text('날짜 선택해 메모 작성/수정'),
                ),
                const SizedBox(height: 8),
                if (data.dailyMoodNotes.isEmpty)
                  const Text('아직 작성한 하루 메모가 없어요.')
                else
                  ...data.dailyMoodNotes.map(
                    (note) => ListTile(
                      title: Text(fmt.format(note.date)),
                      subtitle: Text(
                        note.note,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () => _editDailyNote(
                        challengeId: note.challengeId,
                        date: note.date,
                        initialNote: note.note,
                      ),
                    ),
                  ),
              ],
              const SizedBox(height: 24),
              Text(
                '실패 기록 (최근 ${data.failures.length}건)',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 8),
              if (data.failures.isEmpty)
                const Text('실패 기록이 없어요.')
              else
                ...data.failures.map((e) {
                  final tags = decodeTags(e.tagsJson);
                  return ListTile(
                    title: Text(fmt.format(e.at)),
                    subtitle: Text(
                      [
                        if (tags.isNotEmpty) tags.join(', '),
                        if (e.note != null && e.note!.isNotEmpty) e.note,
                      ].where((s) => s != null && s.isNotEmpty).join(' · '),
                    ),
                  );
                }),
            ],
          );
        },
      ),
    );
  }

  Future<void> _pickDateAndEditNote({
    required BuildContext context,
    required Challenge challenge,
  }) async {
    final now = DateTime.now();
    final start = DateTime(
      challenge.startAt.year,
      challenge.startAt.month,
      challenge.startAt.day,
    );
    final endCandidate = challenge.endedAt ?? now;
    final end = DateTime(
      endCandidate.year,
      endCandidate.month,
      endCandidate.day,
    );
    final selected = await showDatePicker(
      context: context,
      firstDate: start,
      lastDate: end,
      initialDate: end,
      helpText: '메모 날짜 선택',
    );
    if (!mounted || selected == null) return;
    await _editDailyNote(
      challengeId: challenge.id,
      date: selected,
      initialNote: null,
    );
  }

  Future<void> _editDailyNote({
    required String challengeId,
    required DateTime date,
    String? initialNote,
  }) async {
    final repo = ref.read(challengeRepositoryProvider);
    final existing = initialNote == null
        ? await repo.getDailyMoodNote(challengeId: challengeId, date: date)
        : null;
    if (!mounted) return;
    final controller = TextEditingController(text: initialNote ?? existing?.note ?? '');
    final fmt = DateFormat.yMMMd('ko');
    final saved = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text('${fmt.format(date)} 메모'),
          content: TextField(
            controller: controller,
            maxLines: 5,
            maxLength: QuivowConstants.dailyMoodNoteMaxLength,
            decoration: const InputDecoration(
              labelText: '오늘 기분/메모',
              hintText: '짧게 남겨보세요.',
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: const Text('취소'),
            ),
            FilledButton(
              onPressed: () => Navigator.of(dialogContext).pop(true),
              child: const Text('저장'),
            ),
          ],
        );
      },
    );
    if (!mounted || saved != true) return;
    try {
      await repo.upsertDailyMoodNote(
        challengeId: challengeId,
        date: date,
        note: controller.text,
      );
      if (!mounted) return;
      setState(() {
        _refreshToken++;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            controller.text.trim().isEmpty ? '메모를 삭제했어요.' : '메모를 저장했어요.',
          ),
        ),
      );
    } on StorageException catch (e) {
      if (!mounted) return;
      final message = switch (e.code) {
        'VALIDATION_DAILY_MOOD_NOTE' =>
          '메모는 ${QuivowConstants.dailyMoodNoteMaxLength}자 이하로 입력해 주세요.',
        _ => '메모 저장에 실패했어요. 다시 시도해 주세요.',
      };
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(message)),
      );
    }
  }

  String _statusLabel(ChallengeStatus s) => switch (s) {
        ChallengeStatus.active => '진행 중',
        ChallengeStatus.completed => '완료',
        ChallengeStatus.failed => '실패',
      };

}
