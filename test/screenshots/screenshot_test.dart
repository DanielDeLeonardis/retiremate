import 'dart:io';

import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:path/path.dart' as p;
import 'package:retiremate/app.dart';
import 'package:retiremate/core/database/app_database.dart';
import 'package:retiremate/core/navigation/app_router.dart';
import 'package:retiremate/features/electricity/domain/electricity_calculator.dart';
import 'package:retiremate/features/superannuation/domain/superannuation_models.dart';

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
  final alexId = await db.addMember(
    householdId: householdId,
    name: 'Alex',
    dateOfBirth: DateTime(1963, 4, 15),
    biologicalSex: BiologicalSex.female,
    now: _demoFixedNow,
  );
  final jordanId = await db.addMember(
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
    totalAdjustmentYears: 9.5,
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

  // Seed anonymised synthetic Income & Expense demo data for living screenshots.
  final dao = db.incomeExpenseDao;
  await dao.ensureUnknownReferences();
  final acctOffset = await dao.getOrCreateAccount(
    accountNumber: '083004-100001',
    accountName: 'Everyday Offset',
  );
  final acctCard = await dao.getOrCreateAccount(
    accountNumber: '083004-200002',
    accountName: 'Rewards Card',
    accountType: FinancialAccountType.creditCard,
  );
  final supEmployer = await dao.getOrCreateSupplier('Southern Cross Engineering');
  final supGrocer = await dao.getOrCreateSupplier('FreshMart Grocers');
  final supEnergy = await dao.getOrCreateSupplier('AusGrid Energy');
  final supBroker = await dao.getOrCreateSupplier('ASX Share Registry');
  final supTax = await dao.getOrCreateSupplier('Bayside Tax Advisory');
  final supCafe = await dao.getOrCreateSupplier('Harbourside Bistro');

  final svcSalary = await dao.getOrCreateService(name: 'Salary & Wages', isTax: true);
  final svcDividends = await dao.getOrCreateService(
    name: 'ASX Dividends',
    isInvestment: true,
    isTax: true,
  );
  final svcGroceries = await dao.getOrCreateService(name: 'Groceries');
  final svcElectricity = await dao.getOrCreateService(name: 'Electricity');
  final svcTaxAgent = await dao.getOrCreateService(name: 'Accounting Fees', isTax: true);
  final svcDining = await dao.getOrCreateService(
    name: 'Dining & Coffee',
    isDiscretionary: true,
  );

  await dao.saveTransaction(
    datePaid: DateTime(2026, 7, 15),
    accountId: acctOffset.id,
    supplierId: supEmployer.id,
    serviceId: svcSalary.id,
    description: 'Fortnightly net salary',
    amount: 4250.00,
    now: _demoFixedNow,
  );
  await dao.saveTransaction(
    datePaid: DateTime(2026, 7, 22),
    accountId: acctOffset.id,
    supplierId: supBroker.id,
    serviceId: svcDividends.id,
    description: 'Fully franked interim dividend',
    amount: 1180.50,
    now: _demoFixedNow,
  );
  await dao.saveTransaction(
    datePaid: DateTime(2026, 7, 18),
    accountId: acctCard.id,
    supplierId: supGrocer.id,
    serviceId: svcGroceries.id,
    description: 'Weekly groceries',
    amount: -245.80,
    now: _demoFixedNow,
  );
  await dao.saveTransaction(
    datePaid: DateTime(2026, 7, 12),
    accountId: acctOffset.id,
    supplierId: supEnergy.id,
    serviceId: svcElectricity.id,
    description: 'Quarterly electricity bill',
    amount: -392.40,
    now: _demoFixedNow,
  );
  await dao.saveTransaction(
    datePaid: DateTime(2026, 7, 28),
    accountId: acctCard.id,
    supplierId: supTax.id,
    serviceId: svcTaxAgent.id,
    description: 'Annual FY26 tax return preparation',
    amount: -385.00,
    now: _demoFixedNow,
  );
  await dao.saveTransaction(
    datePaid: DateTime(2026, 6, 25),
    accountId: acctCard.id,
    supplierId: supCafe.id,
    serviceId: svcDining.id,
    description: 'Weekend lunch with family',
    amount: -112.00,
    now: _demoFixedNow,
  );

  // Seed anonymised synthetic Electricity bills across FY25, FY26 & FY27
  // (including a cross-30 June split bill & summer solar credit) for screenshots.
  final elecDao = db.electricityDao;
  await elecDao.saveBill(
    ElectricityBillInput(
      startDate: DateTime(2024, 7, 1),
      endDate: DateTime(2024, 9, 30),
      retailer: 'AusGrid Energy',
      planName: 'Solar Saver',
      peakAmount: 435.20,
      offPeakAmount: 492.80,
      dailySupplyAmount: 136.16,
      solarExportAmount: -312.40,
      billReliefAmount: -75.00,
      peakKwh: 1020.0,
      offPeakKwh: 1580.0,
      solarExportKwh: 1640.0,
    ),
    now: _demoFixedNow,
  );
  await elecDao.saveBill(
    ElectricityBillInput(
      startDate: DateTime(2024, 10, 1),
      endDate: DateTime(2024, 12, 31),
      retailer: 'AusGrid Energy',
      planName: 'Solar Saver',
      peakAmount: 168.40,
      offPeakAmount: 245.60,
      dailySupplyAmount: 136.16,
      solarExportAmount: -742.50,
      billReliefAmount: -75.00,
      peakKwh: 410.0,
      offPeakKwh: 790.0,
      solarExportKwh: 3890.0,
    ),
    now: _demoFixedNow,
  );
  await elecDao.saveBill(
    ElectricityBillInput(
      startDate: DateTime(2025, 1, 1),
      endDate: DateTime(2025, 3, 31),
      retailer: 'AusGrid Energy',
      planName: 'Solar Saver',
      peakAmount: 185.10,
      offPeakAmount: 262.40,
      dailySupplyAmount: 133.20,
      solarExportAmount: -698.30,
      billReliefAmount: -75.00,
      peakKwh: 455.0,
      offPeakKwh: 840.0,
      solarExportKwh: 3650.0,
    ),
    now: _demoFixedNow,
  );
  await elecDao.saveBill(
    ElectricityBillInput(
      startDate: DateTime(2025, 4, 1),
      endDate: DateTime(2025, 6, 30),
      retailer: 'AusGrid Energy',
      planName: 'Solar Saver',
      peakAmount: 462.90,
      offPeakAmount: 428.50,
      dailySupplyAmount: 134.68,
      solarExportAmount: -294.10,
      billReliefAmount: -75.00,
      peakKwh: 1090.0,
      offPeakKwh: 1360.0,
      solarExportKwh: 1520.0,
    ),
    now: _demoFixedNow,
  );
  await elecDao.saveBill(
    ElectricityBillInput(
      startDate: DateTime(2026, 4, 15),
      endDate: DateTime(2026, 7, 14),
      retailer: 'AusGrid Energy',
      planName: 'Solar Saver',
      peakAmount: 488.40,
      offPeakAmount: 446.20,
      dailySupplyAmount: 139.23,
      solarExportAmount: -268.80,
      billReliefAmount: -75.00,
      peakKwh: 1140.0,
      offPeakKwh: 1410.0,
      solarExportKwh: 1380.0,
    ),
    now: _demoFixedNow,
  );

  // Seed anonymised synthetic Superannuation accounts, strategies, nominations
  // and 5 years of historical statements for living screenshots (`FR-SUP-01` –
  // `FR-SUP-03`).
  final superDao = db.superannuationDao;
  final alexSuperId = await superDao.saveAccount(
    SuperAccountInput(
      memberId: alexId,
      fundName: 'AustralianSuper',
      accountName: 'Accumulation',
      accountNumber: 'SUP-40182',
      phase: SuperAccountPhase.accumulation,
      taxFreeComponent: 115000.0,
      taxableComponent: 465250.0,
    ),
    now: _demoFixedNow,
  );
  await superDao.saveInvestmentStrategy(
    accountId: alexSuperId,
    effectiveDate: DateTime(2025, 7, 1),
    allocations: const [
      SuperInvestmentAllocationInput(categoryName: 'Growth', allocationPct: 70),
      SuperInvestmentAllocationInput(
        categoryName: 'Indexed',
        allocationPct: 30,
      ),
    ],
  );
  await superDao.saveNomination(
    SuperNominationInput(
      accountId: alexSuperId,
      nominationType: SuperNominationType.bindingLapsing,
      effectiveDate: DateTime(2023, 8, 20),
      expiryDate: DateTime(2026, 8, 20),
      beneficiaries: const [
        SuperBeneficiaryInput(
          beneficiaryName: 'Jordan',
          relationship: SuperBeneficiaryRelationship.spouse,
          isTaxDependant: true,
          allocationPct: 100,
        ),
      ],
    ),
    now: _demoFixedNow,
  );

  final demoSuperRows = [
    (DateTime(2022, 6, 30), 108000.0, 325000.0, 21500.0, -1080.0, -240.0, -3225.0, -9850.0),
    (DateTime(2023, 6, 30), 112000.0, 332105.0, 23200.0, -1120.0, -250.0, -3480.0, 31450.0),
    (DateTime(2024, 6, 30), 116500.0, 381905.0, 25000.0, -1160.0, -260.0, -3750.0, 38920.0),
    (DateTime(2025, 6, 30), 121000.0, 440655.0, 27500.0, -1210.0, -275.0, -4125.0, 43850.0),
    (DateTime(2026, 6, 30), 125500.0, 506395.0, 29500.0, -1260.0, -285.0, -4425.0, 50325.0),
  ];
  for (final r in demoSuperRows) {
    final closing = r.$3 + r.$4 + r.$5 + r.$6 + r.$7 + r.$8;
    await superDao.saveStatement(
      SuperStatementInput(
        accountId: alexSuperId,
        statementDate: r.$1,
        salaryAmount: r.$2,
        openingBalance: r.$3,
        paymentsIn: r.$4,
        insurancePremiums: r.$5,
        fixedCosts: r.$6,
        netTax: r.$7,
        investmentEarnings: r.$8,
        withdrawalBenefit: closing,
        deathBenefit: closing + 200000.0,
        tpdBenefit: closing + 150000.0,
        incomeProtectionBenefit: 7500.0,
      ),
      now: _demoFixedNow,
    );
  }

  final jordanSuperId = await superDao.saveAccount(
    SuperAccountInput(
      memberId: jordanId,
      fundName: 'UniSuper',
      accountName: 'Flexi Pension',
      accountNumber: 'PEN-88210',
      phase: SuperAccountPhase.pension,
      taxFreeComponent: 180000.0,
      taxableComponent: 318500.0,
    ),
    now: _demoFixedNow,
  );
  await superDao.saveInvestmentStrategy(
    accountId: jordanSuperId,
    effectiveDate: DateTime(2025, 7, 1),
    allocations: const [
      SuperInvestmentAllocationInput(
        categoryName: 'Balanced',
        allocationPct: 80,
      ),
      SuperInvestmentAllocationInput(categoryName: 'Cash', allocationPct: 20),
    ],
  );
  await superDao.saveNomination(
    SuperNominationInput(
      accountId: jordanSuperId,
      nominationType: SuperNominationType.reversionaryPension,
      effectiveDate: DateTime(2025, 7, 1),
      beneficiaries: const [
        SuperBeneficiaryInput(
          beneficiaryName: 'Alex',
          relationship: SuperBeneficiaryRelationship.spouse,
          isTaxDependant: true,
          allocationPct: 100,
        ),
      ],
    ),
    now: _demoFixedNow,
  );
  await superDao.saveStatement(
    SuperStatementInput(
      accountId: jordanSuperId,
      statementDate: DateTime(2026, 6, 30),
      openingBalance: 485000.0,
      paymentsOut: -24250.0,
      fixedCosts: -310.0,
      investmentEarnings: 38060.0,
      withdrawalBenefit: 498500.0,
    ),
    now: _demoFixedNow,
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

  testWidgets('captures Income & Expense Ledger desktop screenshot', (
    tester,
  ) async {
    final db = await _createSeededDemoDatabase();

    tester.view.physicalSize = const Size(1280, 900);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(
      buildRetireMateTestApp(
        db: db,
        initialLocation: AppRoutes.incomeExpense,
        fixedNow: _demoFixedNow,
      ),
    );
    await tester.pumpAndSettle();

    await expectLater(
      find.byType(RetireMateApp),
      matchesGoldenFile('../../docs/images/income_expense_ledger_desktop.png'),
    );
    await disposeRetireMateTestApp(tester, db);
  });

  testWidgets('captures Income & Expense Tax Report desktop screenshot', (
    tester,
  ) async {
    final db = await _createSeededDemoDatabase();

    tester.view.physicalSize = const Size(1280, 900);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(
      buildRetireMateTestApp(
        db: db,
        initialLocation: AppRoutes.incomeExpense,
        fixedNow: _demoFixedNow,
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Summaries & Tax'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Tax Report'));
    await tester.pumpAndSettle();

    await expectLater(
      find.byType(RetireMateApp),
      matchesGoldenFile('../../docs/images/income_expense_tax_report_desktop.png'),
    );
    await disposeRetireMateTestApp(tester, db);
  });

  testWidgets('captures Money Hub desktop screenshot', (tester) async {
    final db = await _createSeededDemoDatabase();

    tester.view.physicalSize = const Size(1280, 860);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(
      buildRetireMateTestApp(
        db: db,
        initialLocation: AppRoutes.money,
        fixedNow: _demoFixedNow,
      ),
    );
    await tester.pumpAndSettle();

    await expectLater(
      find.byType(RetireMateApp),
      matchesGoldenFile('../../docs/images/money_hub_desktop.png'),
    );
    await disposeRetireMateTestApp(tester, db);
  });

  testWidgets('captures Income & Expense Import & Review desktop screenshot', (
    tester,
  ) async {
    final db = await _createSeededDemoDatabase();

    tester.view.physicalSize = const Size(1280, 900);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(
      buildRetireMateTestApp(
        db: db,
        initialLocation: AppRoutes.incomeExpense,
        fixedNow: _demoFixedNow,
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Import & Review'));
    await tester.pumpAndSettle();

    await expectLater(
      find.byType(RetireMateApp),
      matchesGoldenFile('../../docs/images/income_expense_import_desktop.png'),
    );
    await disposeRetireMateTestApp(tester, db);
  });

  testWidgets('captures Income & Expense Reference & Rules desktop screenshot', (
    tester,
  ) async {
    final db = await _createSeededDemoDatabase();

    tester.view.physicalSize = const Size(1280, 900);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(
      buildRetireMateTestApp(
        db: db,
        initialLocation: AppRoutes.incomeExpense,
        fixedNow: _demoFixedNow,
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Reference & Rules'));
    await tester.pumpAndSettle();

    await expectLater(
      find.byType(RetireMateApp),
      matchesGoldenFile('../../docs/images/income_expense_reference_desktop.png'),
    );
    await disposeRetireMateTestApp(tester, db);
  });

  testWidgets('captures Electricity Bills desktop screenshot', (tester) async {
    final db = await _createSeededDemoDatabase();

    tester.view.physicalSize = const Size(1280, 900);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(
      buildRetireMateTestApp(
        db: db,
        initialLocation: AppRoutes.electricity,
        fixedNow: _demoFixedNow,
      ),
    );
    await tester.pumpAndSettle();

    await expectLater(
      find.byType(RetireMateApp),
      matchesGoldenFile('../../docs/images/electricity_bills_desktop.png'),
    );
    await disposeRetireMateTestApp(tester, db);
  });

  testWidgets('captures Electricity FY Summary desktop screenshot', (
    tester,
  ) async {
    final db = await _createSeededDemoDatabase();

    tester.view.physicalSize = const Size(1280, 860);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(
      buildRetireMateTestApp(
        db: db,
        initialLocation: AppRoutes.electricity,
        fixedNow: _demoFixedNow,
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('FY Summary'));
    await tester.pumpAndSettle();

    await expectLater(
      find.byType(RetireMateApp),
      matchesGoldenFile('../../docs/images/electricity_summary_desktop.png'),
    );
    await disposeRetireMateTestApp(tester, db);
  });

  testWidgets('captures Electricity Trends & Charts desktop screenshot', (
    tester,
  ) async {
    final db = await _createSeededDemoDatabase();

    tester.view.physicalSize = const Size(1280, 920);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(
      buildRetireMateTestApp(
        db: db,
        initialLocation: AppRoutes.electricity,
        fixedNow: _demoFixedNow,
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Trends & Charts'));
    await tester.pumpAndSettle();

    await expectLater(
      find.byType(RetireMateApp),
      matchesGoldenFile('../../docs/images/electricity_charts_desktop.png'),
    );
    await disposeRetireMateTestApp(tester, db);
  });

  testWidgets('captures Superannuation Accounts desktop screenshot', (
    tester,
  ) async {
    final db = await _createSeededDemoDatabase();

    tester.view.physicalSize = const Size(1280, 920);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(
      buildRetireMateTestApp(
        db: db,
        initialLocation: AppRoutes.superannuation,
        fixedNow: _demoFixedNow,
      ),
    );
    await tester.pumpAndSettle();

    await expectLater(
      find.byType(RetireMateApp),
      matchesGoldenFile('../../docs/images/super_accounts_desktop.png'),
    );
    await disposeRetireMateTestApp(tester, db);
  });

  testWidgets('captures Superannuation Statements desktop screenshot', (
    tester,
  ) async {
    final db = await _createSeededDemoDatabase();

    tester.view.physicalSize = const Size(1280, 860);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(
      buildRetireMateTestApp(
        db: db,
        initialLocation: AppRoutes.superannuation,
        fixedNow: _demoFixedNow,
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.widgetWithText(Tab, 'Statements'));
    await tester.pumpAndSettle();

    await expectLater(
      find.byType(RetireMateApp),
      matchesGoldenFile('../../docs/images/super_statements_desktop.png'),
    );
    await disposeRetireMateTestApp(tester, db);
  });

  testWidgets('captures Superannuation Dynamic Charts desktop screenshot', (
    tester,
  ) async {
    final db = await _createSeededDemoDatabase();

    tester.view.physicalSize = const Size(1280, 1020);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(
      buildRetireMateTestApp(
        db: db,
        initialLocation: AppRoutes.superannuation,
        fixedNow: _demoFixedNow,
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.widgetWithText(Tab, 'Dynamic Charts'));
    await tester.pumpAndSettle();

    // Overlay Cumulative Payments In & Cumulative Earnings alongside Closing Balance.
    await tester.tap(
      find.byKey(const ValueKey('super_metric_chip_cumulativePaymentsIn')),
    );
    await tester.pumpAndSettle();
    await tester.tap(
      find.byKey(const ValueKey('super_metric_chip_cumulativeEarnings')),
    );
    await tester.pumpAndSettle();

    await expectLater(
      find.byType(RetireMateApp),
      matchesGoldenFile('../../docs/images/super_charts_desktop.png'),
    );
    await disposeRetireMateTestApp(tester, db);
  });
}
