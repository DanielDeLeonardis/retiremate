import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../database/database_providers.dart';

/// Setting key storing the user's preferred [ThemeMode].
const String kThemeModeSettingKey = 'app_theme_mode';

/// Manages and persists the application's Light / Dark / System [ThemeMode].
class ThemeModeNotifier extends Notifier<ThemeMode> {
  @override
  ThemeMode build() {
    Future.microtask(_loadSaved);
    return ThemeMode.system;
  }

  Future<void> _loadSaved() async {
    final saved = await ref
        .read(appDatabaseProvider)
        .getSetting(kThemeModeSettingKey);
    if (saved == null) {
      return;
    }
    state = parseThemeMode(saved);
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    state = mode;
    await ref
        .read(appDatabaseProvider)
        .setSetting(kThemeModeSettingKey, mode.name);
  }

  static ThemeMode parseThemeMode(String raw) {
    return switch (raw) {
      'light' => ThemeMode.light,
      'dark' => ThemeMode.dark,
      _ => ThemeMode.system,
    };
  }
}

final themeModeProvider = NotifierProvider<ThemeModeNotifier, ThemeMode>(
  ThemeModeNotifier.new,
);
