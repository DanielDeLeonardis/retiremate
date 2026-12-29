import 'dart:io';

import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:path/path.dart' as p;
import 'package:retiremate/app.dart';
import 'package:retiremate/core/database/app_database.dart';
import 'package:retiremate/core/database/database_providers.dart';
import 'package:retiremate/core/help/bundled_help_content_provider.dart';
import 'package:retiremate/core/help/help_providers.dart';
import 'package:retiremate/core/navigation/app_router.dart';
import 'package:retiremate/core/rates/bundled_regulatory_rates_provider.dart';
import 'package:retiremate/core/rates/regulatory_rates_providers.dart';

class _FileAssetBundle extends CachingAssetBundle {
  @override
  Future<ByteData> load(String key) {
    final bytes = File(key).readAsBytesSync();
    return Future<ByteData>.value(ByteData.sublistView(bytes));
  }
}

/// Seeds anonymised synthetic demo data for reproducible living documentation
/// screenshots (`docs/images/*.png`).
Future<AppDatabase> _createSeededDemoDatabase() async {
  final db = AppDatabase(NativeDatabase.memory());
  final householdId = await db.upsertPrimaryHousehold(
    name: 'Alex & Jordan Household',
    householdType: HouseholdType.couple,
    stateTerritory: 'VIC',
    now: DateTime(2026, 7, 1),
  );
  await db.addMember(
    householdId: householdId,
    name: 'Alex',
    dateOfBirth: DateTime(1963, 4, 15),
    biologicalSex: BiologicalSex.female,
    now: DateTime(2026, 7, 1),
  );
  await db.addMember(
    householdId: householdId,
    name: 'Jordan',
    dateOfBirth: DateTime(1961, 11, 20),
    biologicalSex: BiologicalSex.male,
    now: DateTime(2026, 7, 1),
  );
  return db;
}

Widget _buildDemoApp(AppDatabase db, String initialLocation) {
  final bundle = _FileAssetBundle();
  return ProviderScope(
    overrides: [
      appDatabaseProvider.overrideWithValue(db),
      regulatoryRatesProvider.overrideWithValue(
        BundledRegulatoryRatesProvider(bundle: bundle),
      ),
      helpContentProvider.overrideWithValue(
        BundledHelpContentProvider(bundle: bundle),
      ),
    ],
    child: RetireMateApp(initialLocation: initialLocation),
  );
}

Future<void> _disposeDemoApp(WidgetTester tester, AppDatabase db) async {
  await tester.pumpWidget(const SizedBox.shrink());
  await tester.pump(Duration.zero);
  await db.close();
  await tester.pump(Duration.zero);
}

/// Loads real Roboto & MaterialIcons fonts from the active Flutter SDK so
/// living documentation screenshots render crisp, readable typography and
/// icons instead of Flutter's test-only Ahem placeholder boxes.
Future<void> _loadSdkMaterialFonts() async {
  final flutterRoot = Platform.environment['FLUTTER_ROOT'] ??
      p.dirname(
        p.dirname(
          p.dirname(p.dirname(p.dirname(Platform.resolvedExecutable))),
        ),
      );
  final fontsDir = Directory(
    p.join(flutterRoot, 'bin', 'cache', 'artifacts', 'material_fonts'),
  );
  if (!fontsDir.existsSync()) {
    return;
  }

  final robotoLoader = FontLoader('Roboto');
  for (final fileName in const [
    'Roboto-Regular.ttf',
    'Roboto-Medium.ttf',
    'Roboto-Bold.ttf',
  ]) {
    final file = File(p.join(fontsDir.path, fileName));
    if (file.existsSync()) {
      final bytes = file.readAsBytesSync();
      robotoLoader.addFont(Future.value(ByteData.sublistView(bytes)));
    }
  }
  await robotoLoader.load();

  final iconsFile = File(p.join(fontsDir.path, 'MaterialIcons-Regular.otf'));
  if (iconsFile.existsSync()) {
    final iconsLoader = FontLoader('MaterialIcons')
      ..addFont(Future.value(ByteData.sublistView(iconsFile.readAsBytesSync())));
    await iconsLoader.load();
  }
}

void main() {
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
    await initializeDateFormatting('en_AU');
    await _loadSdkMaterialFonts();
  });

  testWidgets('captures Dashboard desktop screenshot', (tester) async {
    final db = await _createSeededDemoDatabase();

    tester.view.physicalSize = const Size(1280, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(_buildDemoApp(db, AppRoutes.dashboard));
    await tester.pumpAndSettle();

    await expectLater(
      find.byType(RetireMateApp),
      matchesGoldenFile('../../docs/images/dashboard_desktop.png'),
    );
    await _disposeDemoApp(tester, db);
  });

  testWidgets('captures Dashboard mobile screenshot', (tester) async {
    final db = await _createSeededDemoDatabase();

    tester.view.physicalSize = const Size(412, 915);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(_buildDemoApp(db, AppRoutes.dashboard));
    await tester.pumpAndSettle();

    await expectLater(
      find.byType(RetireMateApp),
      matchesGoldenFile('../../docs/images/dashboard_mobile.png'),
    );
    await _disposeDemoApp(tester, db);
  });

  testWidgets('captures Glossary desktop screenshot', (tester) async {
    final db = await _createSeededDemoDatabase();

    tester.view.physicalSize = const Size(1280, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(_buildDemoApp(db, AppRoutes.glossary));
    await tester.pumpAndSettle();

    await expectLater(
      find.byType(RetireMateApp),
      matchesGoldenFile('../../docs/images/glossary_desktop.png'),
    );
    await _disposeDemoApp(tester, db);
  });

  testWidgets('captures Settings desktop screenshot', (tester) async {
    final db = await _createSeededDemoDatabase();

    tester.view.physicalSize = const Size(1280, 900);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(_buildDemoApp(db, AppRoutes.settings));
    await tester.pumpAndSettle();

    await expectLater(
      find.byType(RetireMateApp),
      matchesGoldenFile('../../docs/images/settings_desktop.png'),
    );
    await _disposeDemoApp(tester, db);
  });
}
