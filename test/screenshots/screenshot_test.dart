import 'dart:io';

import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:path/path.dart' as p;
import 'package:retiremate/app.dart';
import 'package:retiremate/core/database/app_database.dart';
import 'package:retiremate/core/navigation/app_router.dart';

import '../helpers/test_app_harness.dart';

final DateTime _demoFixedNow = DateTime(2026, 7, 1);

/// Seeds anonymised synthetic demo data for reproducible living documentation
/// screenshots (`docs/images/*.png`).
Future<AppDatabase> _createSeededDemoDatabase() async {
  final db = AppDatabase(NativeDatabase.memory());
  final householdId = await db.upsertPrimaryHousehold(
    name: 'Alex & Jordan Household',
    householdType: HouseholdType.couple,
    stateTerritory: 'VIC',
    now: _demoFixedNow,
  );
  await db.addMember(
    householdId: householdId,
    name: 'Alex',
    dateOfBirth: DateTime(1963, 4, 15),
    biologicalSex: BiologicalSex.female,
    now: _demoFixedNow,
  );
  await db.addMember(
    householdId: householdId,
    name: 'Jordan',
    dateOfBirth: DateTime(1961, 11, 20),
    biologicalSex: BiologicalSex.male,
    now: _demoFixedNow,
  );
  await db.saveLongevityAssessment(
    label: 'Active 2026 Lifestyle Plan',
    currentAge: 63,
    biologicalSex: BiologicalSex.female,
    tableVersion: 'ALT_2020_22',
    baselineExpectancyYears: 24.67,
    totalAdjustmentYears: 8.5,
    adjustedExpectancyYears: 32.8,
    selectedPercentile: 90,
    planningHorizonAge: 105.4,
    assessedAt: _demoFixedNow,
    factors: const [
      (factorKey: 'exercise', optionKey: 'moderate', yearDelta: 1.5),
      (factorKey: 'companionship', optionKey: 'strong', yearDelta: 1.5),
      (factorKey: 'diet', optionKey: 'balanced', yearDelta: 1.5),
      (factorKey: 'smoking', optionKey: 'never', yearDelta: 1.0),
      (factorKey: 'alcohol', optionKey: 'guidelines', yearDelta: 0.5),
      (factorKey: 'bmi', optionKey: 'healthy', yearDelta: 1.0),
      (factorKey: 'blood_pressure', optionKey: 'optimal', yearDelta: 1.5),
      (factorKey: 'sleep_stress', optionKey: 'consistent', yearDelta: 1.0),
      (factorKey: 'family_longevity', optionKey: 'average', yearDelta: 0.0),
    ],
  );
  return db;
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

    await tester.pumpWidget(
      buildRetireMateTestApp(
        db: db,
        initialLocation: AppRoutes.dashboard,
        fixedNow: _demoFixedNow,
      ),
    );
    await tester.pumpAndSettle();

    await expectLater(
      find.byType(RetireMateApp),
      matchesGoldenFile('../../docs/images/dashboard_desktop.png'),
    );
    await disposeRetireMateTestApp(tester, db);
  });

  testWidgets('captures Dashboard mobile screenshot', (tester) async {
    final db = await _createSeededDemoDatabase();

    tester.view.physicalSize = const Size(412, 915);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(
      buildRetireMateTestApp(
        db: db,
        initialLocation: AppRoutes.dashboard,
        fixedNow: _demoFixedNow,
      ),
    );
    await tester.pumpAndSettle();

    await expectLater(
      find.byType(RetireMateApp),
      matchesGoldenFile('../../docs/images/dashboard_mobile.png'),
    );
    await disposeRetireMateTestApp(tester, db);
  });

  testWidgets('captures Glossary desktop screenshot', (tester) async {
    final db = await _createSeededDemoDatabase();

    tester.view.physicalSize = const Size(1280, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(
      buildRetireMateTestApp(
        db: db,
        initialLocation: AppRoutes.glossary,
        fixedNow: _demoFixedNow,
      ),
    );
    await tester.pumpAndSettle();

    await expectLater(
      find.byType(RetireMateApp),
      matchesGoldenFile('../../docs/images/glossary_desktop.png'),
    );
    await disposeRetireMateTestApp(tester, db);
  });

  testWidgets('captures Settings desktop screenshot', (tester) async {
    final db = await _createSeededDemoDatabase();

    tester.view.physicalSize = const Size(1280, 960);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(
      buildRetireMateTestApp(
        db: db,
        initialLocation: AppRoutes.settings,
        fixedNow: _demoFixedNow,
      ),
    );
    await tester.pumpAndSettle();

    await expectLater(
      find.byType(RetireMateApp),
      matchesGoldenFile('../../docs/images/settings_desktop.png'),
    );
    await disposeRetireMateTestApp(tester, db);
  });

  testWidgets('captures Time Overview desktop screenshot', (tester) async {
    final db = await _createSeededDemoDatabase();

    tester.view.physicalSize = const Size(1280, 920);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(
      buildRetireMateTestApp(
        db: db,
        initialLocation: AppRoutes.time,
        fixedNow: _demoFixedNow,
      ),
    );
    await tester.pumpAndSettle();

    await expectLater(
      find.byType(RetireMateApp),
      matchesGoldenFile('../../docs/images/time_overview_desktop.png'),
    );
    await disposeRetireMateTestApp(tester, db);
  });

  testWidgets('captures Time Calculator desktop screenshot', (tester) async {
    final db = await _createSeededDemoDatabase();

    tester.view.physicalSize = const Size(1280, 920);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(
      buildRetireMateTestApp(
        db: db,
        initialLocation: AppRoutes.time,
        fixedNow: _demoFixedNow,
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Personalised Calculator'));
    await tester.pumpAndSettle();

    await expectLater(
      find.byType(RetireMateApp),
      matchesGoldenFile('../../docs/images/time_calculator_desktop.png'),
    );
    await disposeRetireMateTestApp(tester, db);
  });
}
