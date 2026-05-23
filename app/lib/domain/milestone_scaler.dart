/// PRD P-C1 / content-catalog-outline §1.1
List<int> scaleMilestoneDays(int targetDays) {
  const base = <int>[1, 3, 7, 14, 21, 30, 42];
  final scaled = base
      .map((d) => (d * targetDays / 42).round().clamp(1, targetDays))
      .where((d) => d <= targetDays)
      .toSet()
      .toList()
    ..sort();
  return scaled;
}
