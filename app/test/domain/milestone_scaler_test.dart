import 'package:flutter_test/flutter_test.dart';
import 'package:quivow_app/domain/milestone_scaler.dart';

void main() {
  test('scaleMilestoneDays for 21 matches contract example', () {
    final scaled = scaleMilestoneDays(21);
    expect(scaled, [1, 2, 4, 7, 11, 15, 21]);
  });

  test('scaleMilestoneDays for 42 includes 42', () {
    final scaled = scaleMilestoneDays(42);
    expect(scaled, contains(42));
  });
}
