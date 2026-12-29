import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:retiremate/core/database/app_database.dart';
import 'package:retiremate/core/database/database_providers.dart';
import 'package:retiremate/core/theme/theme_providers.dart';

void main() {
  setUpAll(() {
    driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  });

  test('ThemeModeNotifier defaults to system, persists selection, and rehydrates', () async {
    final db = AppDatabase(NativeDatabase.memory());
    addTearDown(db.close);

    final container1 = ProviderContainer(
      overrides: [appDatabaseProvider.overrideWithValue(db)],
    );
    addTearDown(container1.dispose);

    expect(container1.read(themeModeProvider), ThemeMode.system);

    await container1.read(themeModeProvider.notifier).setThemeMode(
          ThemeMode.dark,
        );
    expect(container1.read(themeModeProvider), ThemeMode.dark);
    expect(await db.getSetting(kThemeModeSettingKey), 'dark');

    // Fresh container hydrates saved ThemeMode.dark from SQLite.
    final container2 = ProviderContainer(
      overrides: [appDatabaseProvider.overrideWithValue(db)],
    );
    addTearDown(container2.dispose);
    final sub = container2.listen(themeModeProvider, (_, _) {});
    addTearDown(sub.close);
    await Future<void>.delayed(const Duration(milliseconds: 30));
    expect(container2.read(themeModeProvider), ThemeMode.dark);

    // Switch to light and back to system.
    await container2.read(themeModeProvider.notifier).setThemeMode(
          ThemeMode.light,
        );
    expect(await db.getSetting(kThemeModeSettingKey), 'light');

    await container2.read(themeModeProvider.notifier).setThemeMode(
          ThemeMode.system,
        );
    expect(await db.getSetting(kThemeModeSettingKey), 'system');
  });
}
