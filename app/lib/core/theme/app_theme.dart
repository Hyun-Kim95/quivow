import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:quivow_app/core/ui_baseline.dart';

abstract final class QuivowColors {
  static const primary = Color(0xFF2D7D8E);
  static const secondaryMint = Color(0xFFB9E2D5);
  static const failure = Color(0xFFD98C7A);
  static const surface = Color(0xFFFBF9F6);
  static const surfaceNeutral = Color(0xFFF2F0ED);
  static const onSurface = Color(0xFF1A1A1A);
  static const muted = Color(0xFF6B7280);
  static const toxin = Color(0xFF5A6B5E);
  static const toxinLight = Color(0xFF8FA894);

  static const darkSurface = Color(0xFF1A2428);
  static const darkCard = Color(0xFF243038);
}

ThemeData buildQuivowLightTheme() {
  final base = ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: QuivowColors.primary,
      surface: QuivowColors.surface,
      brightness: Brightness.light,
    ),
    scaffoldBackgroundColor: QuivowColors.surface,
  );
  final textTheme = GoogleFonts.notoSansKrTextTheme(base.textTheme);
  return base.copyWith(
    textTheme: textTheme,
    appBarTheme: AppBarTheme(
      backgroundColor: QuivowColors.surface,
      foregroundColor: QuivowColors.onSurface,
      elevation: 0,
      titleTextStyle: textTheme.titleLarge?.copyWith(
        fontWeight: FontWeight.w600,
      ),
    ),
    cardTheme: CardThemeData(
      color: Colors.white,
      elevation: 0,
      margin: const EdgeInsets.symmetric(vertical: 4),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(UiBaseline.cardRadius),
        side: BorderSide(color: Colors.black.withValues(alpha: 0.06)),
      ),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: QuivowColors.primary,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(UiBaseline.buttonRadius),
        ),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: QuivowColors.primary,
        side: const BorderSide(color: QuivowColors.primary),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(UiBaseline.buttonRadius),
        ),
      ),
    ),
    listTileTheme: const ListTileThemeData(
      contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 4),
    ),
  );
}

ThemeData buildQuivowDarkTheme() {
  final base = ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: QuivowColors.primary,
      brightness: Brightness.dark,
      surface: QuivowColors.darkSurface,
    ),
    scaffoldBackgroundColor: QuivowColors.darkSurface,
  );
  final textTheme = GoogleFonts.notoSansKrTextTheme(base.textTheme);
  return base.copyWith(
    textTheme: textTheme,
    appBarTheme: AppBarTheme(
      backgroundColor: QuivowColors.darkSurface,
      elevation: 0,
      titleTextStyle: textTheme.titleLarge?.copyWith(
        fontWeight: FontWeight.w600,
      ),
    ),
    cardTheme: CardThemeData(
      color: QuivowColors.darkCard,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(UiBaseline.cardRadius),
        side: BorderSide(color: Colors.white.withValues(alpha: 0.08)),
      ),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: QuivowColors.primary,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(UiBaseline.buttonRadius),
        ),
      ),
    ),
  );
}
