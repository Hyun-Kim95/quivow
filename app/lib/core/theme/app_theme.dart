import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

abstract final class QuivowColors {
  static const primary = Color(0xFF2D7D8E);
  static const failure = Color(0xFFD98C7A);
  static const surface = Color(0xFFFBF9F6);
  static const onSurface = Color(0xFF1A1A1A);
  static const muted = Color(0xFF6B7280);
  static const toxin = Color(0xFF5A6B5E);
  static const toxinLight = Color(0xFF8FA894);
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
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: Colors.black.withValues(alpha: 0.06)),
      ),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: QuivowColors.primary,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: QuivowColors.primary,
        side: const BorderSide(color: QuivowColors.primary),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    ),
  );
}

ThemeData buildQuivowDarkTheme() {
  final base = ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: QuivowColors.primary,
      brightness: Brightness.dark,
    ),
  );
  return base.copyWith(
    textTheme: GoogleFonts.notoSansKrTextTheme(base.textTheme),
  );
}
