import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:quivow_app/core/providers/app_providers.dart';
import 'package:quivow_app/core/theme/app_theme.dart';
import 'package:quivow_app/core/ui_baseline.dart';
import 'package:quivow_app/data/models/challenge_progress.dart';
import 'package:quivow_app/domain/challenge_status.dart';
import 'package:quivow_app/widgets/quivow_banner.dart';
import 'package:quivow_app/widgets/quivow_buttons.dart';
import 'package:quivow_app/widgets/quivow_card.dart';
import 'package:quivow_app/widgets/quote_card.dart';
import 'package:quivow_app/widgets/toxin_stage_visual.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  Future<void> _reload(WidgetRef ref) async {
    ref.invalidate(challengeProgressProvider);
    await ref.read(challengeProgressProvider.future);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(challengeProgressProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('홈')),
      body: async.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => _HomeError(
          message: '진행 상태를 불러오지 못했어요.',
          onRetry: () => _reload(ref),
        ),
        data: (progress) {
          if (progress == null) {
            return _EmptyHome(onStart: () => context.push('/onboarding'));
          }
          return _HomeBody(progress: progress, onRefresh: () => _reload(ref));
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
    return ListView(
      padding: UiBaseline.screenPadding,
      children: [
        const SizedBox(height: 24),
        QuivowCard(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('아직 진행 중인 챌린지가 없어요.'),
              const SizedBox(height: UiBaseline.sectionGap),
              QuivowPrimaryButton(label: '챌린지 시작', onPressed: onStart),
            ],
          ),
        ),
      ],
    );
  }
}

class _HomeBody extends ConsumerWidget {
  const _HomeBody({required this.progress, required this.onRefresh});

  final ChallengeProgress progress;
  final Future<void> Function() onRefresh;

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
      onRefresh: onRefresh,
      child: ListView(
        padding: UiBaseline.screenPadding,
        children: [
          if (isFailed)
            const QuivowBanner(
              message: '챌린지가 종료되었어요. 언제든 다시 시작할 수 있어요.',
              variant: QuivowBannerVariant.warn,
            ),
          if (isFailed) const SizedBox(height: UiBaseline.sectionGap),
          ToxinStageVisual(stageIndex: progress.stageIndex),
          const SizedBox(height: UiBaseline.sectionGap),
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
          const SizedBox(height: UiBaseline.sectionGap),
          QuoteCard(text: quote.text, attribution: quote.attribution),
          const SizedBox(height: UiBaseline.sectionGap),
          if (isActive) ...[
            Semantics(
              button: true,
              label: '실패 기록',
              child: QuivowPrimaryButton(
                label: '실패 기록',
                onPressed: () => context.push('/failure'),
              ),
            ),
            const SizedBox(height: UiBaseline.elementGap),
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
            const SizedBox(height: UiBaseline.elementGap),
            OutlinedButton(
              onPressed: () => context.go('/milestones'),
              child: const Text('이정표 보기 (다음 목표까지)'),
            ),
          ],
        ],
      ),
    );
  }
}

class _HomeError extends StatelessWidget {
  const _HomeError({required this.message, required this.onRetry});

  final String message;
  final Future<void> Function() onRetry;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: UiBaseline.screenPadding,
      children: [
        QuivowCard(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(message, textAlign: TextAlign.center),
              const SizedBox(height: UiBaseline.sectionGap),
              QuivowPrimaryButton(
                label: '다시 시도',
                onPressed: () => onRetry(),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
