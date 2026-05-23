import 'dart:convert';

import 'package:flutter/services.dart';

class QuoteItem {
  const QuoteItem({
    required this.id,
    required this.text,
    required this.attribution,
  });

  final String id;
  final String text;
  final String attribution;
}

class MilestoneItem {
  const MilestoneItem({
    required this.day,
    required this.title,
    required this.body,
  });

  final int day;
  final String title;
  final String body;
}

class RestartActionItem {
  const RestartActionItem({
    required this.id,
    required this.label,
    required this.description,
  });

  final String id;
  final String label;
  final String description;
}

class ContentRepository {
  ContentRepository();

  List<QuoteItem>? _quotes;
  List<MilestoneItem>? _milestones;
  List<RestartActionItem>? _restartActions;

  Future<void> load() async {
    _quotes = await _loadQuotes();
    _milestones = await _loadMilestones();
    _restartActions = await _loadRestartActions();
  }

  Future<List<QuoteItem>> _loadQuotes() async {
    final raw = await rootBundle.loadString('assets/content/quotes.json');
    final map = jsonDecode(raw) as Map<String, dynamic>;
    final items = map['items'] as List<dynamic>;
    return items
        .map((e) {
          final m = e as Map<String, dynamic>;
          return QuoteItem(
            id: m['id'] as String,
            text: m['text'] as String,
            attribution: (m['attribution'] as String?) ?? '',
          );
        })
        .where((q) => q.attribution.trim().isNotEmpty && q.text.isNotEmpty)
        .toList();
  }

  Future<List<MilestoneItem>> _loadMilestones() async {
    final raw = await rootBundle.loadString('assets/content/milestones.json');
    final map = jsonDecode(raw) as Map<String, dynamic>;
    final items = map['items'] as List<dynamic>;
    return items
        .map((e) {
          final m = e as Map<String, dynamic>;
          return MilestoneItem(
            day: m['day'] as int,
            title: m['title'] as String,
            body: m['body'] as String,
          );
        })
        .toList();
  }

  Future<List<RestartActionItem>> _loadRestartActions() async {
    final raw =
        await rootBundle.loadString('assets/content/restart-actions.json');
    final map = jsonDecode(raw) as Map<String, dynamic>;
    final items = map['items'] as List<dynamic>;
    return items
        .map((e) {
          final m = e as Map<String, dynamic>;
          return RestartActionItem(
            id: m['id'] as String,
            label: m['label'] as String,
            description: m['description'] as String,
          );
        })
        .toList();
  }

  QuoteItem getDailyQuote(DateTime date) {
    final quotes = _quotes ?? [];
    if (quotes.isEmpty) {
      return const QuoteItem(
        id: 'fallback',
        text: '오늘도 한 걸음이면 충분해요.',
        attribution: 'Quivow',
      );
    }
    final dayOfYear = date.difference(DateTime(date.year)).inDays;
    return quotes[dayOfYear % quotes.length];
  }

  MilestoneItem? milestoneForDay(int day) {
    final items = _milestones ?? [];
    for (final m in items) {
      if (m.day == day) return m;
    }
    return null;
  }

  List<RestartActionItem> get restartActions => _restartActions ?? [];

  RestartActionItem defaultRestartAction() {
    final actions = restartActions;
    if (actions.isEmpty) {
      return const RestartActionItem(
        id: 'walk',
        label: '10분 산책하기',
        description: '가벼운 움직임으로 기분을 전환해 보세요.',
      );
    }
    return actions.first;
  }
}
