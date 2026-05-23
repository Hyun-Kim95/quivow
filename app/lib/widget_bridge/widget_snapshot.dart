import 'dart:convert';

class WidgetSnapshot {
  const WidgetSnapshot({
    required this.schemaVersion,
    required this.updatedAt,
    required this.challengeId,
    required this.status,
    required this.dayIndex,
    required this.targetDays,
    required this.stageIndex,
    required this.remainingDays,
    required this.label,
    this.widgetMessage,
  });

  final int schemaVersion;
  final String updatedAt;
  final String? challengeId;
  final String status;
  final int dayIndex;
  final int targetDays;
  final int stageIndex;
  final int remainingDays;
  final String label;
  final String? widgetMessage;

  factory WidgetSnapshot.none() => WidgetSnapshot(
        schemaVersion: 1,
        updatedAt: DateTime.now().toIso8601String(),
        challengeId: null,
        status: 'none',
        dayIndex: 0,
        targetDays: 42,
        stageIndex: 0,
        remainingDays: 42,
        label: 'D+0',
        widgetMessage: '챌린지를 시작해 보세요',
      );

  Map<String, dynamic> toJson() => {
        'schemaVersion': schemaVersion,
        'updatedAt': updatedAt,
        'challengeId': challengeId,
        'status': status,
        'dayIndex': dayIndex,
        'targetDays': targetDays,
        'stageIndex': stageIndex,
        'remainingDays': remainingDays,
        'label': label,
        'widgetMessage': widgetMessage,
      };

  String toJsonString() => jsonEncode(toJson());
}
