import 'package:quivow_app/core/constants.dart';

/// Elapsed days from [startAt] to [now] in local calendar days.
int elapsedDaysFromStart(DateTime startAt, DateTime now) {
  final start = DateTime(startAt.year, startAt.month, startAt.day);
  final today = DateTime(now.year, now.month, now.day);
  return today.difference(start).inDays.clamp(0, 1 << 30);
}

int stepDays(int targetDays) {
  return (targetDays / QuivowConstants.maxStage).ceil().clamp(
        1,
        targetDays,
      );
}

/// Logical stage index 0..maxStage (42 at D+42).
int stageIndex(int dayIndex, int targetDays) {
  final step = stepDays(targetDays);
  return (dayIndex / step).floor().clamp(0, QuivowConstants.maxStage);
}

/// F2 asset file index 0..41.
int stageAssetIndex(int logicalStageIndex) {
  return logicalStageIndex.clamp(0, QuivowConstants.maxStage - 1);
}

String stageAssetPath(int logicalStageIndex) {
  final idx = stageAssetIndex(logicalStageIndex);
  final nn = idx.toString().padLeft(2, '0');
  return 'assets/stages/stage_$nn.webp';
}

int remainingDays(int storedElapsed, int targetDays) {
  return (targetDays - storedElapsed).clamp(0, targetDays);
}

String dayLabel(int dayIndex) => 'D+$dayIndex';
