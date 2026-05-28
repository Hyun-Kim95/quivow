import 'package:flutter/widgets.dart';

/// Stitch-앱 비교 시 공통으로 사용하는 UI 기준선.
abstract final class UiBaseline {
  static const EdgeInsets screenPadding = EdgeInsets.symmetric(
    horizontal: 16,
    vertical: 16,
  );

  static const double sectionGap = 16;
  static const double elementGap = 12;
  static const double cardRadius = 16;
  static const double buttonRadius = 12;

  /// Stitch stage frame (280x400) 비율.
  static const double stageAspectRatio = 280 / 400;
}
