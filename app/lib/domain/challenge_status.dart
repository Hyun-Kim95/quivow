enum ChallengeStatus {
  active('active'),
  completed('completed'),
  failed('failed');

  const ChallengeStatus(this.value);
  final String value;

  static ChallengeStatus fromString(String raw) {
    return ChallengeStatus.values.firstWhere(
      (e) => e.value == raw,
      orElse: () => ChallengeStatus.active,
    );
  }
}
