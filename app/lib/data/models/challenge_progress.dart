import 'package:quivow_app/domain/challenge_status.dart';

class ChallengeProgress {
  const ChallengeProgress({
    required this.challengeId,
    required this.status,
    required this.targetDays,
    required this.dayIndex,
    required this.stageIndex,
    required this.remainingDays,
    required this.label,
    required this.abstinenceDefinition,
  });

  final String challengeId;
  final ChallengeStatus status;
  final int targetDays;
  final int dayIndex;
  final int stageIndex;
  final int remainingDays;
  final String label;
  final String abstinenceDefinition;
}
