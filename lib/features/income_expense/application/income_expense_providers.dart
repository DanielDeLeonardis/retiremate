import 'dart:async';
import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/app_database.dart';
import '../../../core/database/database_providers.dart';
import '../../../core/export/report_exporters.dart';
import '../../../core/interfaces/bank_statement_parser.dart';
import '../../../core/interfaces/report_exporter.dart';
import '../../../core/time/clock_provider.dart';
import '../data/income_expense_dao.dart';
import '../domain/bank_statement_service.dart';
import '../domain/income_expense_reports.dart';
import '../domain/legacy_expenses_xlsx_importer.dart';
import '../domain/legacy_ref_data_importer.dart';
import '../domain/nab_csv_statement_parser.dart';

/// Provides the Drift [IncomeExpenseDao] bound to [appDatabaseProvider].
final incomeExpenseDaoProvider = Provider<IncomeExpenseDao>((ref) {
  return ref.watch(appDatabaseProvider).incomeExpenseDao;
});

/// Default NAB CSV bank statement parser.
final bankStatementParserProvider = Provider<BankStatementParser>((ref) {
  return const NabCsvStatementParser();
});

/// Orchestrates bank statement staging, idempotent re-runs, and final commit.
final bankStatementServiceProvider = Provider<BankStatementService>((ref) {
  return BankStatementService(ref.watch(incomeExpenseDaoProvider));
});

/// Importer for legacy `ref_data/*.csv` files.
final legacyRefDataImporterProvider = Provider<LegacyRefDataCsvImporter>((ref) {
  return LegacyRefDataCsvImporter(ref.watch(incomeExpenseDaoProvider));
});

/// Importer for legacy `Expenses.xlsx` (`Transactions` worksheet).
final legacyExpensesImporterProvider = Provider<LegacyExpensesXlsxImporter>((
  ref,
) {
  return LegacyExpensesXlsxImporter(
    ref.watch(incomeExpenseDaoProvider),
    nowProvider: ref.watch(clockProvider),
  );
});

/// Registered tabular report exporters (CSV, PDF, Excel).
final reportExportersProvider =
    Provider<Map<ExportFormat, ReportExporter>>((ref) {
  return const {
    ExportFormat.csv: CsvReportExporter(),
    ExportFormat.pdf: PdfReportExporter(),
    ExportFormat.excel: ExcelReportExporter(),
  };
});

// ---------------------------------------------------------------------------
// Reactive Reference & Rule Streams
// ---------------------------------------------------------------------------

final accountsProvider = StreamProvider<List<AccountRow>>((ref) {
  return ref.watch(incomeExpenseDaoProvider).watchAccounts();
});

final suppliersProvider = StreamProvider<List<SupplierRow>>((ref) {
  return ref.watch(incomeExpenseDaoProvider).watchSuppliers();
});

final providersListProvider = StreamProvider<List<ProviderRow>>((ref) {
  return ref.watch(incomeExpenseDaoProvider).watchProviders();
});

final servicesProvider = StreamProvider<List<ServiceRow>>((ref) {
  return ref.watch(incomeExpenseDaoProvider).watchServices();
});

final dropRulesProvider = StreamProvider<List<DropTransactionRuleRow>>((ref) {
  return ref.watch(incomeExpenseDaoProvider).watchDropRules();
});

final mappingRulesProvider =
    StreamProvider<List<TransactionMappingRuleRow>>((ref) {
  return ref.watch(incomeExpenseDaoProvider).watchMappingRules();
});

final splitRulesProvider = StreamProvider<List<SplitRuleWithLines>>((ref) {
  return ref.watch(incomeExpenseDaoProvider).watchSplitRulesWithLines();
});

final processingPeriodsProvider =
    StreamProvider<List<ProcessingPeriodRow>>((ref) {
  return ref.watch(incomeExpenseDaoProvider).watchProcessingPeriods();
});

final stagedTransactionsProvider =
    StreamProvider.family<List<StagedTransactionRow>, int>((ref, periodId) {
  return ref.watch(incomeExpenseDaoProvider).watchStagedTransactions(periodId);
});

// ---------------------------------------------------------------------------
// Ledger & Memoised Report Providers (Zero Math Inside Widget.build)
// ---------------------------------------------------------------------------

final transactionDetailsProvider =
    StreamProvider<List<TransactionDetail>>((ref) {
  return ref.watch(incomeExpenseDaoProvider).watchTransactionDetails();
});

/// Precomputed transaction counts per reference entity ID so Reference & Rules
/// cards display live counts and enforce delete protection without scanning in
/// `Widget.build`.
class ReferenceTransactionCounts {
  const ReferenceTransactionCounts({
    this.byServiceId = const <int, int>{},
    this.byAccountId = const <int, int>{},
    this.bySupplierId = const <int, int>{},
    this.byProviderId = const <int, int>{},
  });

  final Map<int, int> byServiceId;
  final Map<int, int> byAccountId;
  final Map<int, int> bySupplierId;
  final Map<int, int> byProviderId;

  int forService(int id) => byServiceId[id] ?? 0;
  int forAccount(int id) => byAccountId[id] ?? 0;
  int forSupplier(int id) => bySupplierId[id] ?? 0;
  int forProvider(int id) => byProviderId[id] ?? 0;
}

final referenceTransactionCountsProvider =
    Provider<ReferenceTransactionCounts>((ref) {
  final rows = ref.watch(transactionDetailsProvider).valueOrNull ?? const [];
  final byService = <int, int>{};
  final byAccount = <int, int>{};
  final bySupplier = <int, int>{};
  final byProvider = <int, int>{};
  for (final d in rows) {
    byService[d.service.id] = (byService[d.service.id] ?? 0) + 1;
    byAccount[d.account.id] = (byAccount[d.account.id] ?? 0) + 1;
    bySupplier[d.supplier.id] = (bySupplier[d.supplier.id] ?? 0) + 1;
    final pid = d.provider?.id;
    if (pid != null) {
      byProvider[pid] = (byProvider[pid] ?? 0) + 1;
    }
  }
  return ReferenceTransactionCounts(
    byServiceId: Map<int, int>.unmodifiable(byService),
    byAccountId: Map<int, int>.unmodifiable(byAccount),
    bySupplierId: Map<int, int>.unmodifiable(bySupplier),
    byProviderId: Map<int, int>.unmodifiable(byProvider),
  );
});

final ledgerFilterProvider = StateProvider<TransactionFilter>((ref) {
  return const TransactionFilter();
});

/// App settings keys persisted for Income & Expense user preferences (`TD-40`).
abstract final class IncomeExpenseSettingKeys {
  static const String ledgerSortJson = 'inc_exp_ledger_sort_json';
  static const String reportPreset = 'inc_exp_report_preset';
  static const String lastBackupAt = 'settings_last_backup_at';
}

/// Active multi-column sort specification for the Transactions Ledger,
/// persisted in `app_settings` across restarts (`TD-40`).
class LedgerSortNotifier extends StateNotifier<List<TransactionSortCriterion>> {
  LedgerSortNotifier(this._db) : super(defaultTransactionSort) {
    unawaited(_hydrate());
  }

  final AppDatabase _db;

  Future<void> _hydrate() async {
    final raw = await _db.getSetting(IncomeExpenseSettingKeys.ledgerSortJson);
    if (!mounted || raw == null || raw.isEmpty) return;
    try {
      final decoded = jsonDecode(raw) as List<dynamic>;
      final parsed = <TransactionSortCriterion>[];
      for (final item in decoded) {
        if (item is Map<String, dynamic>) {
          final fieldName = item['field'] as String?;
          final ascending = item['ascending'] as bool? ?? true;
          final field = TransactionSortField.values
              .where((f) => f.name == fieldName)
              .firstOrNull;
          if (field != null) {
            parsed.add(
              TransactionSortCriterion(field: field, ascending: ascending),
            );
          }
        }
      }
      if (parsed.isNotEmpty && mounted) {
        state = List<TransactionSortCriterion>.unmodifiable(parsed);
      }
    } on FormatException {
      // Ignore malformed legacy preference value.
    }
  }

  void setCriteria(List<TransactionSortCriterion> criteria) {
    final next = List<TransactionSortCriterion>.unmodifiable(
      criteria.isEmpty ? defaultTransactionSort : criteria,
    );
    state = next;
    final encoded = jsonEncode([
      for (final c in next) {'field': c.field.name, 'ascending': c.ascending},
    ]);
    unawaited(
      _db.setSetting(IncomeExpenseSettingKeys.ledgerSortJson, encoded),
    );
  }
}

final ledgerSortProvider =
    StateNotifierProvider<LedgerSortNotifier, List<TransactionSortCriterion>>((
      ref,
    ) {
      return LedgerSortNotifier(ref.watch(appDatabaseProvider));
    });

final filteredTransactionsProvider =
    Provider<AsyncValue<List<TransactionDetail>>>((ref) {
  final allAsync = ref.watch(transactionDetailsProvider);
  final filter = ref.watch(ledgerFilterProvider);
  final sortCriteria = ref.watch(ledgerSortProvider);
  return allAsync.whenData(
    (rows) => IncomeExpenseReportCalculator.applySort(
      IncomeExpenseReportCalculator.applyFilter(rows, filter),
      sortCriteria,
    ),
  );
});

/// Precomputed KPI totals, available months, and filtered rows for [LedgerTab]
/// so UI interactions (selection, scrolling) never re-scan thousands of rows.
class LedgerViewData {
  const LedgerViewData({
    required this.totalCount,
    required this.filteredRows,
    required this.totalIncome,
    required this.totalExpenses,
    required this.availableMonths,
  });

  final int totalCount;
  final List<TransactionDetail> filteredRows;
  final double totalIncome;
  final double totalExpenses;
  final List<String> availableMonths;

  double get netCashFlow => totalIncome + totalExpenses;
}

final ledgerViewDataProvider = Provider<AsyncValue<LedgerViewData>>((ref) {
  final allAsync = ref.watch(transactionDetailsProvider);
  final filter = ref.watch(ledgerFilterProvider);
  final sortCriteria = ref.watch(ledgerSortProvider);
  return allAsync.whenData((allRows) {
    final months = <String>{for (final r in allRows) r.yearMonth}.toList()
      ..sort((a, b) => b.compareTo(a));
    final filtered = IncomeExpenseReportCalculator.applySort(
      IncomeExpenseReportCalculator.applyFilter(allRows, filter),
      sortCriteria,
    );
    var income = 0.0;
    var expenses = 0.0;
    for (final d in filtered) {
      if (d.transaction.amount >= 0) {
        income += d.transaction.amount;
      } else {
        expenses += d.transaction.amount;
      }
    }
    return LedgerViewData(
      totalCount: allRows.length,
      filteredRows: filtered,
      totalIncome: income,
      totalExpenses: expenses,
      availableMonths: List<String>.unmodifiable(months),
    );
  });
});

final reportTagFilterProvider = StateProvider<TransactionFilter>((ref) {
  return const TransactionFilter();
});

/// Active preset for the Month / Account Summary reports (`null` when the user
/// manually sets a custom Month Start/End range that differs from both presets,
/// `TD-46`).
final monthSummaryPresetProvider = StateProvider<ReportPeriodPreset?>((ref) {
  return ReportPeriodPreset.currentFinancialYear;
});

/// Active inclusive `(startYearMonth, endYearMonth)` range for Month Summary
/// (defaults to the Current Australian Financial Year).
final monthSummaryRangeProvider =
    StateProvider<({String startYearMonth, String endYearMonth})>((ref) {
  final now = ref.watch(clockProvider)();
  return computeMonthRangeForPreset(
    ReportPeriodPreset.currentFinancialYear,
    now,
  );
});

/// Sorted list of selectable `YYYYMM` options for Month Summary start/end
/// dropdowns, combining all ledger months with every month in the current AU FY
/// and current calendar year.
final availableReportMonthsProvider = Provider<List<String>>((ref) {
  final now = ref.watch(clockProvider)();
  final rows = ref.watch(transactionDetailsProvider).valueOrNull ?? const [];
  final range = ref.watch(monthSummaryRangeProvider);

  final months = <String>{
    range.startYearMonth,
    range.endYearMonth,
    for (final r in rows) r.yearMonth,
  };

  // Add all 12 months of the current calendar year.
  for (var m = 1; m <= 12; m++) {
    months.add('${now.year.toString().padLeft(4, '0')}${m.toString().padLeft(2, '0')}');
  }

  // Add all 12 months of the current Australian financial year (Jul -> Jun).
  final fyStartYear = now.month >= 7 ? now.year : now.year - 1;
  for (var m = 7; m <= 12; m++) {
    months.add('${fyStartYear.toString().padLeft(4, '0')}${m.toString().padLeft(2, '0')}');
  }
  for (var m = 1; m <= 6; m++) {
    months.add('${(fyStartYear + 1).toString().padLeft(4, '0')}${m.toString().padLeft(2, '0')}');
  }

  final sorted = months.toList()..sort();
  return List<String>.unmodifiable(sorted);
});

final monthSummaryReportProvider = Provider<AsyncValue<PivotTableReport>>((
  ref,
) {
  final allAsync = ref.watch(transactionDetailsProvider);
  final tagFilter = ref.watch(reportTagFilterProvider);
  final range = ref.watch(monthSummaryRangeProvider);
  final combined = tagFilter.copyWith(
    startYearMonth: range.startYearMonth,
    endYearMonth: range.endYearMonth,
  );
  return allAsync.whenData(
    (rows) => IncomeExpenseReportCalculator.buildMonthSummary(
      rows,
      filter: combined,
    ),
  );
});

/// Sorted descending Australian Financial Year end years available in the
/// ledger for the Financial Year Summary (falls back to the current AU FY when
/// the ledger is empty).
final availableFySummaryYearsProvider = Provider<List<int>>((ref) {
  final rows = ref.watch(transactionDetailsProvider).valueOrNull ?? const [];
  final years = <int>{for (final r in rows) r.taxYearEnd}.toList()
    ..sort((a, b) => b.compareTo(a));
  if (years.isNotEmpty) {
    return List<int>.unmodifiable(years);
  }
  final now = ref.watch(clockProvider)();
  final currentFy = now.month >= 7 ? now.year + 1 : now.year;
  return List<int>.unmodifiable([currentFy]);
});

/// Explicit user selection of Australian Financial Years for the Financial Year
/// Summary. `null` uses the default latest 6 available years.
final fySummarySelectedYearsOverrideProvider = StateProvider<Set<int>?>((ref) {
  return null;
});

/// Effective selected financial years for the Financial Year Summary.
/// Defaults to the latest 6 available years until explicitly customised.
final effectiveFySummaryYearsProvider = Provider<Set<int>>((ref) {
  final available = ref.watch(availableFySummaryYearsProvider);
  final override = ref.watch(fySummarySelectedYearsOverrideProvider);
  if (override == null) {
    return defaultSelectedFinancialYears(available);
  }
  final valid = override.where(available.contains).toSet();
  if (valid.isEmpty) {
    return defaultSelectedFinancialYears(available);
  }
  return Set<int>.unmodifiable(valid);
});

final fySummaryReportProvider = Provider<AsyncValue<PivotTableReport>>((ref) {
  final allAsync = ref.watch(transactionDetailsProvider);
  final tagFilter = ref.watch(reportTagFilterProvider);
  final selectedYears = ref.watch(effectiveFySummaryYearsProvider);
  final combined = tagFilter.copyWith(taxYearEnds: selectedYears);
  return allAsync.whenData(
    (rows) => IncomeExpenseReportCalculator.buildFinancialYearSummary(
      rows,
      filter: combined,
    ),
  );
});

final accountSummaryReportProvider = Provider<AsyncValue<PivotTableReport>>((
  ref,
) {
  final allAsync = ref.watch(transactionDetailsProvider);
  final tagFilter = ref.watch(reportTagFilterProvider);
  final range = ref.watch(monthSummaryRangeProvider);
  final combined = tagFilter.copyWith(
    startYearMonth: range.startYearMonth,
    endYearMonth: range.endYearMonth,
  );
  return allAsync.whenData(
    (rows) => IncomeExpenseReportCalculator.buildAccountSummary(
      rows,
      filter: combined,
    ),
  );
});

/// Available Australian Financial Year end years present in the ledger (plus
/// the current AU FY so the selector always has a sensible default).
final availableTaxYearsProvider = Provider<List<int>>((ref) {
  final now = ref.watch(clockProvider)();
  final currentFy = now.month >= 7 ? now.year + 1 : now.year;
  final rows = ref.watch(transactionDetailsProvider).valueOrNull ?? const [];
  final years = <int>{currentFy, for (final r in rows) r.taxYearEnd}.toList()
    ..sort((a, b) => b.compareTo(a));
  return years;
});

final selectedTaxYearProvider = StateProvider<int>((ref) {
  final now = ref.watch(clockProvider)();
  return now.month >= 7 ? now.year + 1 : now.year;
});

/// Active multi-field sort specification for the Australian Tax Report.
final taxReportSortProvider = StateProvider<List<TransactionSortCriterion>>((
  ref,
) {
  return defaultTaxReportSort;
});

final taxYearReportProvider = Provider<AsyncValue<TaxYearReport>>((ref) {
  final allAsync = ref.watch(transactionDetailsProvider);
  final taxYearEnd = ref.watch(selectedTaxYearProvider);
  final sortCriteria = ref.watch(taxReportSortProvider);
  return allAsync.whenData(
    (rows) => IncomeExpenseReportCalculator.buildTaxReport(
      rows,
      taxYearEnd: taxYearEnd,
      sortCriteria: sortCriteria,
    ),
  );
});

/// Current Australian Financial Year cash-flow snapshot for Dashboard & Money
/// Hub KPI cards (`TD-41`, `TD-43`).
class CurrentFyCashFlowSummary {
  const CurrentFyCashFlowSummary({
    required this.taxYearEnd,
    required this.totalTransactionCount,
    required this.fyTransactionCount,
    required this.totalIncome,
    required this.totalExpenses,
  });

  final int taxYearEnd;
  final int totalTransactionCount;
  final int fyTransactionCount;
  final double totalIncome;
  final double totalExpenses;

  double get netCashFlow => totalIncome + totalExpenses;
}

final currentFyCashFlowSummaryProvider =
    Provider<AsyncValue<CurrentFyCashFlowSummary>>((ref) {
      final allAsync = ref.watch(transactionDetailsProvider);
      final now = ref.watch(clockProvider)();
      final currentFy = now.month >= 7 ? now.year + 1 : now.year;
      return allAsync.whenData((rows) {
        var fyCount = 0;
        var income = 0.0;
        var expenses = 0.0;
        for (final d in rows) {
          if (d.taxYearEnd == currentFy) {
            fyCount++;
            if (d.transaction.amount >= 0) {
              income += d.transaction.amount;
            } else {
              expenses += d.transaction.amount;
            }
          }
        }
        return CurrentFyCashFlowSummary(
          taxYearEnd: currentFy,
          totalTransactionCount: rows.length,
          fyTransactionCount: fyCount,
          totalIncome: income,
          totalExpenses: expenses,
        );
      });
    });

/// Review filter modes for staged bank statement rows (`ImportReviewTab`).
enum StagedReviewFilter { allFinal, unmapped, dropped }

/// Precomputed counts and filtered rows for `_StagedPeriodReviewSection` so
/// zero filtering runs inside `Widget.build()` (`TD-37`).
class StagedReviewViewData {
  const StagedReviewViewData({
    required this.finalCount,
    required this.unmappedCount,
    required this.droppedCount,
    required this.filteredRows,
  });

  final int finalCount;
  final int unmappedCount;
  final int droppedCount;
  final List<StagedTransactionRow> filteredRows;
}

final stagedReviewQueryProvider = StateProvider<String>((ref) => '');

final stagedReviewFilterProvider = StateProvider<StagedReviewFilter>(
  (ref) => StagedReviewFilter.allFinal,
);

final stagedReviewViewDataProvider =
    Provider.family<AsyncValue<StagedReviewViewData>, int>((ref, periodId) {
      final stagedAsync = ref.watch(stagedTransactionsProvider(periodId));
      final filter = ref.watch(stagedReviewFilterProvider);
      final query = ref.watch(stagedReviewQueryProvider).trim().toLowerCase();
      final suppliers = ref.watch(suppliersProvider).valueOrNull ?? const [];
      final services = ref.watch(servicesProvider).valueOrNull ?? const [];
      final suppById = {for (final s in suppliers) s.id: s.name};
      final svcById = {for (final s in services) s.id: s.name};

      return stagedAsync.whenData((rows) {
        var finalCount = 0;
        var unmappedCount = 0;
        var droppedCount = 0;
        final filtered = <StagedTransactionRow>[];

        for (final r in rows) {
          if (r.isDropped) {
            droppedCount++;
          } else {
            finalCount++;
            if (r.isUnmapped) unmappedCount++;
          }
          final matchStatus = switch (filter) {
            StagedReviewFilter.allFinal => !r.isDropped,
            StagedReviewFilter.unmapped => !r.isDropped && r.isUnmapped,
            StagedReviewFilter.dropped => r.isDropped,
          };
          if (!matchStatus) continue;
          if (query.isNotEmpty) {
            final hay = [
              r.rawAccountNumber,
              r.transactionDetails,
              r.merchantName ?? '',
              r.description ?? '',
              suppById[r.supplierId] ?? '',
              svcById[r.serviceId] ?? '',
            ].join(' ').toLowerCase();
            if (!hay.contains(query)) continue;
          }
          filtered.add(r);
        }

        return StagedReviewViewData(
          finalCount: finalCount,
          unmappedCount: unmappedCount,
          droppedCount: droppedCount,
          filteredRows: List<StagedTransactionRow>.unmodifiable(filtered),
        );
      });
    });
