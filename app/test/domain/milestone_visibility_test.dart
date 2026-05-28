import 'package:flutter_test/flutter_test.dart';
import 'package:quivow_app/domain/challenge_status.dart';
import 'package:quivow_app/domain/milestone_visibility.dart';

void main() {
  test('nextMilestoneDay after D+10 on 42-day challenge is 14', () {
    expect(nextMilestoneDay(42, 10), 14);
  });

  test('failed shows through next milestone day', () {
    expect(
      visibleMilestoneThroughDay(
        status: ChallengeStatus.failed,
        targetDays: 42,
        dayIndex: 10,
      ),
      14,
    );
  });

  test('active also exposes next milestone day for guidance', () {
    expect(
      visibleMilestoneThroughDay(
        status: ChallengeStatus.active,
        targetDays: 42,
        dayIndex: 10,
      ),
      14,
    );
  });
}
