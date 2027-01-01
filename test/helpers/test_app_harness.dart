import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:retiremate/app.dart';
import 'package:retiremate/core/database/app_database.dart';
import 'package:retiremate/core/database/backup_file_gateway.dart';
import 'package:retiremate/core/database/database_providers.dart';
import 'package:retiremate/core/help/bundled_help_content_provider.dart';
import 'package:retiremate/core/help/external_link_launcher.dart';
import 'package:retiremate/core/help/help_providers.dart';
import 'package:retiremate/core/interfaces/report_exporter.dart';
import 'package:retiremate/core/navigation/app_router.dart';
import 'package:retiremate/core/rates/bundled_regulatory_rates_provider.dart';
import 'package:retiremate/core/rates/regulatory_rates_providers.dart';
import 'package:retiremate/core/time/clock_provider.dart';
import 'package:retiremate/features/income_expense/application/income_expense_file_gateway.dart';
import 'package:retiremate/features/time/application/time_providers.dart';
import 'package:retiremate/features/time/data/abs_life_table_repository.dart';
import 'package:url_launcher/url_launcher.dart';

import 'test_asset_bundle.dart';

/// Deterministic in-memory [BackupFileGateway] for testing file-based JSON
/// backup & restore flows without native OS dialogs.
class FakeBackupFileGateway implements BackupFileGateway {
  FakeBackupFileGateway({
    this.saveResult = true,
    this.nextPickContent,
    this.pickCancelled = false,
  });

  bool saveResult;
  String? nextPickContent;
  bool pickCancelled;
  String? lastSavedFileName;
  String? lastSavedContent;

  @override
  Future<bool> saveJsonBackup({
    required String suggestedFileName,
    required String jsonContent,
  }) async {
    if (!saveResult) {
      return false;
    }
    lastSavedFileName = suggestedFileName;
    lastSavedContent = jsonContent;
    return true;
  }

  @override
  Future<String?> pickJsonBackup() async {
    if (pickCancelled) {
      return null;
    }
    return nextPickContent ?? lastSavedContent;
  }
}

/// Deterministic in-memory [IncomeExpenseFileGateway] for statement CSV,
/// Expenses.xlsx, and report export widget tests.
class FakeIncomeExpenseFileGateway implements IncomeExpenseFileGateway {
  FakeIncomeExpenseFileGateway({
    this.nextCsvFiles = const [],
    this.nextXlsxFile,
    this.saveExportResult = true,
  });

  List<PickedBinaryFile> nextCsvFiles;
  PickedBinaryFile? nextXlsxFile;
  bool saveExportResult;
  final List<ExportPayload> savedExports = <ExportPayload>[];

  @override
  Future<List<PickedBinaryFile>> pickCsvFiles({
    bool allowMultiple = true,
  }) async {
    return nextCsvFiles;
  }

  @override
  Future<PickedBinaryFile?> pickXlsxFile() async {
    return nextXlsxFile;
  }

  @override
  Future<bool> saveExportPayload(ExportPayload payload) async {
    if (!saveExportResult) {
      return false;
    }
    savedExports.add(payload);
    return true;
  }
}

/// Builds a fully wired [RetireMateApp] inside a [ProviderScope] with
/// deterministic local assets, clock, link launcher, and file gateways.
Widget buildRetireMateTestApp({
  required AppDatabase db,
  String initialLocation = AppRoutes.dashboard,
  bool launcherSucceeds = true,
  List<String>? launchedUrls,
  BackupFileGateway? backupGateway,
  IncomeExpenseFileGateway? incomeExpenseFileGateway,
  DateTime? fixedNow,
}) {
  final bundle = SyncFileAssetBundle();
  final gateway = backupGateway ?? FakeBackupFileGateway();
  final incExpGateway =
      incomeExpenseFileGateway ?? FakeIncomeExpenseFileGateway();
  return ProviderScope(
    overrides: [
      appDatabaseProvider.overrideWithValue(db),
      clockProvider.overrideWithValue(
        () => fixedNow ?? DateTime(2026, 7, 1),
      ),
      backupFileGatewayProvider.overrideWithValue(gateway),
      incomeExpenseFileGatewayProvider.overrideWithValue(incExpGateway),
      regulatoryRatesProvider.overrideWithValue(
        BundledRegulatoryRatesProvider(bundle: bundle),
      ),
      helpContentProvider.overrideWithValue(
        BundledHelpContentProvider(bundle: bundle),
      ),
      absLifeTableRepositoryProvider.overrideWithValue(
        AbsLifeTableRepository(database: db, bundle: bundle),
      ),
      externalLinkLauncherProvider.overrideWithValue(
        ExternalLinkLauncher(
          launcher: (uri, {mode = LaunchMode.platformDefault}) async {
            launchedUrls?.add(uri.toString());
            return launcherSucceeds;
          },
        ),
      ),
    ],
    child: RetireMateApp(initialLocation: initialLocation),
  );
}

/// Cleanly unmounts the widget tree and flushes Drift's `Duration.zero`
/// `StreamQueryStore.markAsClosed` timer before closing [db].
Future<void> disposeRetireMateTestApp(
  WidgetTester tester,
  AppDatabase db,
) async {
  await tester.pumpWidget(const SizedBox.shrink());
  await tester.pump(Duration.zero);
  await db.close();
  await tester.pump(Duration.zero);
}
