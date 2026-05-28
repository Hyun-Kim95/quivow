import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:quivow_app/core/providers/app_providers.dart';
import 'package:quivow_app/core/theme/app_theme.dart';
import 'package:quivow_app/core/ui_baseline.dart';
import 'package:quivow_app/domain/challenge_status.dart';
import 'package:quivow_app/domain/milestone_scaler.dart';
import 'package:quivow_app/domain/milestone_visibility.dart';
import 'package:quivow_app/widgets/quivow_banner.dart';
import 'package:quivow_app/widgets/quivow_buttons.dart';
import 'package:quivow_app/widgets/quivow_card.dart';

class MilestonesScreen extends ConsumerWidget {
  const MilestonesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: const Text('이정표')),
      body: ref.watch(challengeProgressProvider).when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (_, __) => const _MilestonesMessage(message: '이정표를 불러오지 못했어요.'),
        data: (progress) {
          if (progress == null) {
            return const _MilestonesMessage(
              message: '챌린지를 시작하면 이정표가 열려요.',
            );
          }

          final days = scaleMilestoneDays(progress.targetDays);
          final content = ref.watch(contentRepositoryProvider);
          final isFailed = progress.status == ChallengeStatus.failed;
          final nextDay = nextMilestoneDay(progress.targetDays, progress.dayIndex);
          final daysToNext =
              daysUntilNextMilestone(progress.targetDays, progress.dayIndex);
          final visibleThrough = visibleMilestoneThroughDay(
            status: progress.status,
            targetDays: progress.targetDays,
            dayIndex: progress.dayIndex,
          );

          if (days.isEmpty) {
            return const _MilestonesMessage(
              message: '표시할 이정표가 없어요. 잠시 후 다시 확인해 주세요.',
            );
          }

          return ListView(
            padding: UiBaseline.screenPadding,
            children: [
              if (isFailed) ...[
                QuivowBanner(
                  message: nextDay != null
                      ? '${progress.label}까지 왔어요. 다시 시작하면 D+$nextDay(이정표)까지 이어갈 수 있어요.'
                      : '챌린지가 종료되었어요. 다시 시작하면 처음부터 새로 진행해요.',
                  variant: QuivowBannerVariant.info,
                ),
                const SizedBox(height: UiBaseline.elementGap),
              ] else if (nextDay != null && daysToNext > 0) ...[
                QuivowBanner(
                  message: '다음 이정표까지 $daysToNext일 남았어요 (D+$nextDay).',
                  variant: QuivowBannerVariant.info,
                ),
                const SizedBox(height: UiBaseline.elementGap),
              ],
              ...days.map((day) {
                final achieved = progress.dayIndex >= day;
                final isNextTarget =
                    !achieved && day == nextDay && day <= visibleThrough;
                final showBody = achieved || isNextTarget;
                final item = content.milestoneForDay(day);

                return Padding(
                  padding: const EdgeInsets.only(bottom: UiBaseline.elementGap),
                  child: QuivowCard(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(
                          achieved
                              ? Icons.check_circle
                              : isNextTarget
                                  ? Icons.flag
                                  : Icons.lock,
                          color: achieved
                              ? QuivowColors.primary
                              : isNextTarget
                                  ? QuivowColors.primary
                                  : QuivowColors.muted,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item?.title ?? 'D+$day',
                                style: Theme.of(context)
                                    .textTheme
                                    .titleMedium
                                    ?.copyWith(
                                      fontWeight: FontWeight.w600,
                                    ),
                              ),
                              if (isNextTarget)
                                Padding(
                                  padding: const EdgeInsets.only(top: 4),
                                  child: Text(
                                    isFailed ? '다음 목표' : '곧 도달',
                                    style: Theme.of(context)
                                        .textTheme
                                        .labelSmall
                                        ?.copyWith(
                                          color: QuivowColors.primary,
                                          fontWeight: FontWeight.w600,
                                        ),
                                  ),
                                ),
                              const SizedBox(height: 4),
                              Text(
                                showBody
                                    ? (item?.body ??
                                        '이정표에 도달했어요.')
                                    : 'D+$day에 열려요.',
                                style: TextStyle(
                                  color: showBody
                                      ? null
                                      : QuivowColors.muted,
                                ),
                              ),
                              if (isNextTarget && isFailed)
                                Padding(
                                  padding: const EdgeInsets.only(top: 8),
                                  child: Text(
                                    '재시작 후 여기까지 다시 향해 보세요.',
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodySmall
                                        ?.copyWith(
                                          color: QuivowColors.muted,
                                        ),
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }),
              if (isFailed) ...[
                const SizedBox(height: 8),
                QuivowPrimaryButton(
                  label: '다시 시작하기',
                  onPressed: () => context.push('/restart'),
                ),
              ],
            ],
          );
        },
      ),
    );
  }
}

class _MilestonesMessage extends StatelessWidget {
  const _MilestonesMessage({
    required this.message,
  });

  final String message;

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
            ],
          ),
        ),
      ],
    );
  }
}
