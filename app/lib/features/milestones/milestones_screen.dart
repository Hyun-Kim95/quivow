import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:quivow_app/core/providers/app_providers.dart';
import 'package:quivow_app/core/theme/app_theme.dart';
import 'package:quivow_app/domain/milestone_scaler.dart';
import 'package:quivow_app/widgets/quivow_card.dart';

class MilestonesScreen extends ConsumerWidget {
  const MilestonesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: const Text('이정표')),
      body: FutureBuilder(
        future: ref.read(challengeRepositoryProvider).currentProgress(
              DateTime.now(),
            ),
        builder: (context, snap) {
          if (!snap.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          final progress = snap.data;
          if (progress == null) {
            return const Center(child: Text('진행 중인 챌린지가 없어요.'));
          }
          final days = scaleMilestoneDays(progress.targetDays);
          final content = ref.watch(contentRepositoryProvider);
          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: days.length,
            itemBuilder: (context, i) {
              final day = days[i];
              final unlocked = progress.dayIndex >= day;
              final item = content.milestoneForDay(day);
              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: QuivowCard(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(
                        unlocked ? Icons.lock_open : Icons.lock,
                        color: unlocked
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
                            const SizedBox(height: 4),
                            Text(
                              unlocked
                                  ? (item?.body ??
                                      '이정표에 도달했어요.')
                                  : 'D+$day에 열려요.',
                              style: TextStyle(
                                color: unlocked
                                    ? null
                                    : QuivowColors.muted,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
