import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:quivow_app/core/providers/app_providers.dart';
import 'package:quivow_app/core/theme/app_theme.dart';
import 'package:quivow_app/widgets/quivow_buttons.dart';
import 'package:quivow_app/widgets/toxin_stage_visual.dart';

class CompleteScreen extends ConsumerWidget {
  const CompleteScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: const Text('완료')),
      body: FutureBuilder(
        future: ref.read(challengeRepositoryProvider).currentProgress(
              DateTime.now(),
            ),
        builder: (context, snap) {
          final progress = snap.data;
          return Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                const Icon(
                  Icons.celebration,
                  size: 64,
                  color: QuivowColors.primary,
                ),
                const SizedBox(height: 16),
                Text(
                  '축하해요!',
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                const SizedBox(height: 8),
                Text(
                  progress != null
                      ? '${progress.label} · 목표 ${progress.targetDays}일을 마쳤어요.'
                      : '챌린지를 완료했어요.',
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 24),
                if (progress != null)
                  ToxinStageVisual(stageIndex: progress.stageIndex),
                const Spacer(),
                Semantics(
                  button: true,
                  label: '새 챌린지 시작',
                  child: QuivowPrimaryButton(
                    label: '새 챌린지 시작',
                    onPressed: () => context.push('/restart'),
                  ),
                ),
                const SizedBox(height: 12),
                OutlinedButton(
                  onPressed: () => context.go('/home'),
                  child: const Text('홈으로'),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
