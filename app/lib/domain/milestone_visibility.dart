import 'package:quivow_app/domain/challenge_status.dart';
import 'package:quivow_app/domain/milestone_scaler.dart';

/// PRD: 실패 후 재시작은 새 챌린지(P-C4). 이정표는 **다음 마일스톤까지** 노출해 동기 유지.
int? nextMilestoneDay(int targetDays, int dayIndex) {
  final days = scaleMilestoneDays(targetDays);
  for (final d in days) {
    if (d > dayIndex) return d;
  }
  return null;
}

/// `failed`일 때 카드 본문을 보여줄 마지막 일자(도달분 + 바로 다음 이정표).
int visibleMilestoneThroughDay({
  required ChallengeStatus status,
  required int targetDays,
  required int dayIndex,
}) {
  if (status == ChallengeStatus.active) {
    final next = nextMilestoneDay(targetDays, dayIndex);
    return next ?? dayIndex;
  }
  if (status != ChallengeStatus.failed) return dayIndex;
  final next = nextMilestoneDay(targetDays, dayIndex);
  if (next == null) return dayIndex;
  return next;
}

int daysUntilNextMilestone(int targetDays, int dayIndex) {
  final next = nextMilestoneDay(targetDays, dayIndex);
  if (next == null) return 0;
  return (next - dayIndex).clamp(0, targetDays);
}
