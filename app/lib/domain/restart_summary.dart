class RestartSummary {
  const RestartSummary({
    required this.summaryLine,
    required this.suggestedActionId,
  });

  final String? summaryLine;
  final String suggestedActionId;
}

RestartSummary buildRestartSummary(
  List<({List<String>? tags})> events, {
  String defaultActionId = 'walk',
}) {
  if (events.length < 2) {
    return RestartSummary(
      summaryLine: null,
      suggestedActionId: defaultActionId,
    );
  }
  final tagCounts = <String, int>{};
  for (final e in events.take(5)) {
    for (final t in e.tags ?? const <String>[]) {
      tagCounts[t] = (tagCounts[t] ?? 0) + 1;
    }
  }
  String? line;
  if (tagCounts.isNotEmpty) {
    final top = tagCounts.entries.reduce(
      (a, b) => a.value >= b.value ? a : b,
    );
    line = '최근 실패에서 「${top.key}」 태그가 자주 보여요.';
  } else {
    line = '최근 실패 기록이 있어요. 오늘은 한 가지 작은 행동부터 시작해 보세요.';
  }
  return RestartSummary(
    summaryLine: line,
    suggestedActionId: defaultActionId,
  );
}
