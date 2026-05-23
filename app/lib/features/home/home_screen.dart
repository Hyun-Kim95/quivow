import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:quivow_app/core/providers/app_providers.dart';
import 'package:quivow_app/core/theme/app_theme.dart';
import 'package:quivow_app/data/models/challenge_progress.dart';
import 'package:quivow_app/domain/challenge_status.dart';
import 'package:quivow_app/widgets/quivow_banner.dart';
import 'package:quivow_app/widgets/quivow_buttons.dart';
import 'package:quivow_app/widgets/quote_card.dart';
import 'package:quivow_app/widgets/toxin_stage_visual.dart';

final homeProgressProvider = FutureProvider<ChallengeProgress?>((ref) async {
  final repo = ref.watch(challengeRepositoryProvider);
  await repo.refreshProgressOnForeground(DateTime.now());
  return repo.currentProgress(DateTime.now());
});

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(homeProgressProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('홈')),
      body: async.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('오류: $e')),
        data: (progress) {
          if (progress == null) return _EmptyHome(onStart: () => context.push('/onboarding'));
          return _HomeBody(progress: progress);
        },
      ),
    );
  }
}

class _EmptyHome extends StatelessWidget {
  const _EmptyHome({required this.onStart});
  final VoidCallback onStart;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('아직 진행 중인 챌린지가 없어요.'),
            const SizedBox(height: 24),
            QuivowPrimaryButton(label: '챌린지 시작', onPressed: onStart),
          ],
        ),
      ),
    );
  }
}

class _HomeBody extends ConsumerWidget {
  const _HomeBody({required this.progress});
  final ChallengeProgress progress;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final content = ref.watch(contentRepositoryProvider);
    final quote = content.getDailyQuote(DateTime.now());

    if (progress.status == ChallengeStatus.completed) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (context.mounted) context.push('/complete');
      });
    }

    final isFailed = progress.status == ChallengeStatus.failed;
    final isActive = progress.status == ChallengeStatus.active;

    return RefreshIndicator(
      onRefresh: () async {
        ref.invalidate(homeProgressProvider);
        await ref.read(homeProgressProvider.future);
      },
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          if (isFailed)
            const QuivowBanner(
              message: '챌린지가 종료되었어요. 언제든 다시 시작할 수 있어요.',
              variant: QuivowBannerVariant.warn,
            ),
          if (isFailed) const SizedBox(height: 16),
          ToxinStageVisual(stageIndex: progress.stageIndex),
          const SizedBox(height: 16),
          Text(
            progress.label,
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: QuivowColors.primary,
                ),
            textAlign: TextAlign.center,
          ),
          Text(
            '남은 ${progress.remainingDays}일 · 목표 ${progress.targetDays}일',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: QuivowColors.muted,
                ),
          ),
          const SizedBox(height: 20),
          QuoteCard(text: quote.text, attribution: quote.attribution),
          const SizedBox(height: 24),
          if (isActive) ...[
            QuivowPrimaryButton(
              label: '실패 기록',
              onPressed: () => context.push('/failure'),
            ),
            const SizedBox(height: 12),
            OutlinedButton(
              onPressed: () => context.go('/milestones'),
              child: const Text('이정표 보기'),
            ),
          ],
          if (isFailed) ...[
            QuivowPrimaryButton(
              label: '다시 시작하기',
              onPressed: () => context.push('/restart'),
            ),
          ],
        ],
      ),
    );
  }
}
