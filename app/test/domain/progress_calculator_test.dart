import 'package:flutter_test/flutter_test.dart';
import 'package:quivow_app/core/constants.dart';
import 'package:quivow_app/domain/progress_calculator.dart';

void main() {
  test('stepDays for 42 target is 1', () {
    expect(stepDays(42), 1);
  });

  test('stageIndex clamps at maxStage', () {
    expect(stageIndex(41, 42), 41);
    expect(stageIndex(42, 42), QuivowConstants.maxStage);
  });

  test('stageAssetIndex clamps to 41', () {
    expect(stageAssetIndex(42), 41);
    expect(stageAssetPath(42), 'assets/stages/stage_41.webp');
  });

  test('elapsedDays from same day is 0', () {
    final start = DateTime(2026, 1, 1, 10);
    final now = DateTime(2026, 1, 1, 22);
    expect(elapsedDaysFromStart(start, now), 0);
  });
}
