import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:quivow_app/core/providers/app_providers.dart';
import 'package:drift/drift.dart';
import 'package:quivow_app/data/local/app_database.dart';
import 'package:quivow_app/domain/challenge_status.dart';

class HistoryScreen extends ConsumerWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: const Text('기록')),
      body: FutureBuilder<List<Challenge>>(
        future: () async {
          final db = ref.read(databaseProvider);
          return (db.select(db.challenges)
                ..orderBy([(t) => OrderingTerm.desc(t.startAt)]))
              .get();
        }(),
        builder: (context, snap) {
          if (snap.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          final items = snap.data ?? [];
          if (items.isEmpty) {
            return const Center(child: Text('아직 기록이 없어요.'));
          }
          final fmt = DateFormat.yMMMd('ko');
          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: items.length,
            separatorBuilder: (_, __) => const Divider(height: 1),
            itemBuilder: (context, i) {
              final c = items[i];
              final status = ChallengeStatus.fromString(c.status);
              return ListTile(
                title: Text('${c.targetDays}일 · ${_statusLabel(status)}'),
                subtitle: Text(
                  '${fmt.format(c.startAt)}${c.endedAt != null ? ' — ${fmt.format(c.endedAt!)}' : ''}',
                ),
                trailing: Text('D+${c.lastCommittedElapsed}'),
              );
            },
          );
        },
      ),
    );
  }

  String _statusLabel(ChallengeStatus s) => switch (s) {
        ChallengeStatus.active => '진행 중',
        ChallengeStatus.completed => '완료',
        ChallengeStatus.failed => '실패',
      };
}
