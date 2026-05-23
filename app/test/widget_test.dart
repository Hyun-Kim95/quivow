import 'package:flutter_test/flutter_test.dart';
import 'package:quivow_app/domain/milestone_scaler.dart';
import 'package:quivow_app/domain/progress_calculator.dart';

void main() {
  test('MVP domain smoke', () {
    expect(scaleMilestoneDays(42).isNotEmpty, true);
    expect(remainingDays(10, 42), 32);
    expect(dayLabel(12), 'D+12');
  });
}
