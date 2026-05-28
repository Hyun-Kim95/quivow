/// Static legal / crisis links (MVP). See docs/legal/disclaimer-and-privacy-outline.md
abstract final class LegalLinks {
  static const emergencyTel = 'tel:119';
  static const suicidePreventionTel = 'tel:109';
  static const emergencyLabel = '응급 119';
  static const suicidePreventionLabel = '자살예방 상담 109';

  static const disclaimerTitle = '면책 및 앱 안내';
  static const privacyTitle = '개인정보 처리 안내';

  static const disclaimerBody = '''
Quivow는 동기 부여·습관 기록 도구이며, 의료기기·진단·치료 서비스가 아닙니다.

표시되는 효과 정보는 일반적으로 알려진 내용이며 개인차가 있을 수 있습니다.

금단·우울·자해 생각 등 위기 상황에서는 전문가·응급 연락이 필요합니다.
''';

  static const privacyBody = '''
수집·저장: 챌린지·실패 기록·설정은 기기 내부(DB)에만 저장됩니다.

전송: MVP 기본값은 서버·제3자 분석 SDK로 개인 실패 내용을 보내지 않습니다.

삭제: 설정에서 「모든 데이터 삭제」 시 기기 내 기록이 제거됩니다.
''';

  static const ageNotice = '만 17세 이상만 이용할 수 있어요.';
}
