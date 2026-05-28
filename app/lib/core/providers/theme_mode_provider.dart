import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:quivow_app/core/providers/app_providers.dart';

final themeModeProvider = FutureProvider<ThemeMode>((ref) async {
  final settings = await ref.watch(challengeRepositoryProvider).getSettings();
  return switch (settings.theme) {
    'light' => ThemeMode.light,
    'dark' => ThemeMode.dark,
    _ => ThemeMode.system,
  };
});
