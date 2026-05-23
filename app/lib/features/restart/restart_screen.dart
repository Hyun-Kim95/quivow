import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:quivow_app/core/providers/app_providers.dart';
import 'package:quivow_app/features/home/home_screen.dart';
import 'package:quivow_app/widgets/quivow_buttons.dart';
import 'package:quivow_app/widgets/quivow_card.dart';

class RestartScreen extends ConsumerStatefulWidget {
  const RestartScreen({super.key});

  @override
  ConsumerState<RestartScreen> createState() => _RestartScreenState();
}

class _RestartScreenState extends ConsumerState<RestartScreen> {
  String? _selectedActionId;
  bool _loading = false;

  @override
  Widget build(BuildContext context) {
    final content = ref.watch(contentRepositoryProvider);
    final actions = content.restartActions;
    final summaryAsync = ref.watch(_restartSummaryProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('다시 시작')),
      body: summaryAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('$e')),
        data: (summary) {
          _selectedActionId ??= summary.suggestedActionId;
          return ListView(
            padding: const EdgeInsets.all(24),
            children: [
              if (summary.summaryLine != null)
                QuivowCard(
                  child: Text(summary.summaryLine!),
                ),
              const SizedBox(height: 16),
              Text(
                '오늘의 작은 행동',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 8),
              ...actions.map((a) {
                return RadioListTile<String>(
                  title: Text(a.label),
                  subtitle: Text(a.description),
                  value: a.id,
                  groupValue: _selectedActionId,
                  onChanged: (v) => setState(() => _selectedActionId = v),
                );
              }),
              const SizedBox(height: 24),
              QuivowPrimaryButton(
                label: _loading ? '시작 중…' : '새 챌린지 시작',
                enabled: !_loading,
                onPressed: () => _startNew(),
              ),
            ],
          );
        },
      ),
    );
  }

  Future<void> _startNew() async {
    setState(() => _loading = true);
    try {
      final repo = ref.read(challengeRepositoryProvider);
      final settings = await repo.getSettings();
      await repo.startNewChallenge(
        targetDays: settings.targetDaysDefault,
        abstinenceDefinition:
            '술·담배·카페인 등 나에게 맞는 금주·금연 범위를 지킵니다.',
      );
      ref.invalidate(homeProgressProvider);
      if (!mounted) return;
      context.go('/home');
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('시작에 실패했어요. ($e)')),
        );
      }
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }
}

final _restartSummaryProvider = FutureProvider((ref) async {
  return ref.watch(challengeRepositoryProvider).buildRestartSummary();
});
