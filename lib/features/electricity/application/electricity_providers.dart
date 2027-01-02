import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/app_database.dart';
import '../../../core/database/database_providers.dart';
import '../../../core/formatting/au_formatters.dart';
import '../../../core/time/clock_provider.dart';
import '../data/electricity_dao.dart';
import '../domain/electricity_calculator.dart';
import '../domain/electricity_reports.dart';
import '../domain/legacy_electricity_importer.dart';

/// Provides the Drift [ElectricityDao] bound to [appDatabaseProvider].
final electricityDaoProvider = Provider<ElectricityDao>((ref) {
  return ref.watch(appDatabaseProvider).electricityDao;
});

/// Importer for legacy `Expenses.xlsx` (`Electricity` tab) and CSV files.
final legacyElectricityImporterProvider = Provider<LegacyElectricityImporter>((
  ref,
) {
  return LegacyElectricityImporter(
    ref.watch(electricityDaoProvider),
    nowProvider: ref.watch(clockProvider),
  );
});

/// Reactive stream of parent electricity bills paired with their normalised FY
/// segments.
final electricityBillsWithPeriodsProvider =
    StreamProvider<List<ElectricityBillWithPeriods>>((ref) {
  return ref.watch(electricityDaoProvider).watchBillsWithPeriods();
});

/// Reactive stream of all normalised per-FY electricity bill segments.
final electricityAllPeriodsProvider =
    StreamProvider<List<ElectricityBillPeriodRow>>((ref) {
  return ref.watch(electricityDaoProvider).watchAllPeriods();
});

/// Optional Australian Financial Year filter for the Bills & Charts tabs.
final electricitySelectedFyFilterProvider = StateProvider<int?>((ref) => null);

/// Sort order for the Electricity Bills tabular grid (`TD-61`).
enum ElectricityBillSort {
  dateDesc,
  dateAsc,
  paidDesc,
  paidAsc,
  avgDayDesc,
  chargesDesc,
}

/// Active sort order for the Electricity Bills grid (`TD-61`).
final electricityBillSortProvider =
    StateProvider<ElectricityBillSort>((ref) => ElectricityBillSort.dateDesc);

/// Search query filtering Electricity bills by retailer, plan name, or notes
/// (`TD-61`).
final electricitySearchQueryProvider = StateProvider<String>((ref) => '');

/// Available Australian Financial Years (descending) present in recorded bills.
final electricityAvailableFysProvider = Provider<List<int>>((ref) {
  final periods =
      ref.watch(electricityAllPeriodsProvider).valueOrNull ?? const [];
  final years = <int>{for (final p in periods) p.taxYearEnd}.toList()
    ..sort((a, b) => b.compareTo(a));
  return List<int>.unmodifiable(years);
});

/// Flattened display row for the Electricity Bills tabular grid: either a
/// parent bill row or an indented per-FY pro-rata child segment row when a bill
/// spans 30 June.
class ElectricityBillGridRow {
  const ElectricityBillGridRow.parent(this.parent)
      : segment = null;

  const ElectricityBillGridRow.segment({
    required this.parent,
    required ElectricityBillPeriodRow this.segment,
  });

  final ElectricityBillWithPeriods parent;
  final ElectricityBillPeriodRow? segment;

  bool get isSegment => segment != null;

  DateTime get startDate => segment?.startDate ?? parent.bill.startDate;
  DateTime get endDate => segment?.endDate ?? parent.bill.endDate;
  int? get taxYearEnd => segment != null
      ? segment!.taxYearEnd
      : (parent.isSplitAcrossFy
          ? null
          : (parent.periods.isNotEmpty ? parent.periods.first.taxYearEnd : null));

  ElectricityMetrics get metrics => segment != null
      ? ElectricityMetrics.fromPeriodRow(segment!)
      : parent.metrics;
}

/// Precomputed bills view data for the Bills tab (filtered by optional FY) so
/// widgets perform zero aggregations during `Widget.build()`.
class ElectricityBillsViewData {
  const ElectricityBillsViewData({
    required this.bills,
    required this.gridRows,
    required this.totalBillsCount,
    required this.totalDays,
    required this.totalCharges,
    required this.totalSolarExport,
    required this.totalPaid,
    required this.avgCostPerDay,
    required this.hasShoulderCharges,
    required this.hasBillRelief,
    required this.hasNonBillableCredit,
    required this.hasReversedCharge,
    required this.hasRetailerOrPlan,
    required this.hasUsageKwh,
  });

  final List<ElectricityBillWithPeriods> bills;
  final List<ElectricityBillGridRow> gridRows;
  final int totalBillsCount;
  final int totalDays;
  final double totalCharges;
  final double totalSolarExport;
  final double totalPaid;
  final double avgCostPerDay;
  final bool hasShoulderCharges;
  final bool hasBillRelief;
  final bool hasNonBillableCredit;
  final bool hasReversedCharge;
  final bool hasRetailerOrPlan;
  final bool hasUsageKwh;
}

final electricityBillsViewDataProvider =
    Provider<AsyncValue<ElectricityBillsViewData>>((ref) {
  final billsAsync = ref.watch(electricityBillsWithPeriodsProvider);
  final fyFilter = ref.watch(electricitySelectedFyFilterProvider);
  final sortOrder = ref.watch(electricityBillSortProvider);
  final query = ref.watch(electricitySearchQueryProvider).trim().toLowerCase();

  return billsAsync.whenData((allBills) {
    final filteredBills = [
      for (final b in allBills)
        if ((fyFilter == null ||
                b.periods.any((p) => p.taxYearEnd == fyFilter)) &&
            (query.isEmpty ||
                (b.bill.retailer?.toLowerCase().contains(query) ?? false) ||
                (b.bill.planName?.toLowerCase().contains(query) ?? false) ||
                (b.bill.notes?.toLowerCase().contains(query) ?? false)))
          b,
    ];

    filteredBills.sort((a, b) {
      return switch (sortOrder) {
        ElectricityBillSort.dateDesc =>
          b.bill.startDate.compareTo(a.bill.startDate),
        ElectricityBillSort.dateAsc =>
          a.bill.startDate.compareTo(b.bill.startDate),
        ElectricityBillSort.paidDesc =>
          b.metrics.totalPaid.compareTo(a.metrics.totalPaid),
        ElectricityBillSort.paidAsc =>
          a.metrics.totalPaid.compareTo(b.metrics.totalPaid),
        ElectricityBillSort.avgDayDesc =>
          b.metrics.avgCostPerDay.compareTo(a.metrics.avgCostPerDay),
        ElectricityBillSort.chargesDesc =>
          b.metrics.totalCharges.compareTo(a.metrics.totalCharges),
      };
    });

    var days = 0;
    var charges = 0.0;
    var solar = 0.0;
    var paid = 0.0;
    var anyShoulder = false;
    var anyRelief = false;
    var anyNonBillable = false;
    var anyReversed = false;
    var anyPlan = false;
    var anyKwh = false;
    final gridRows = <ElectricityBillGridRow>[];

    for (final b in filteredBills) {
      if (b.bill.shoulderAmount.abs() > 0.0001) anyShoulder = true;
      if (b.bill.billReliefAmount.abs() > 0.0001) anyRelief = true;
      if (b.bill.creditNonBillableAmount.abs() > 0.0001) anyNonBillable = true;
      if (b.bill.reversedChargeAmount.abs() > 0.0001) anyReversed = true;
      if (b.bill.retailer != null || b.bill.planName != null) anyPlan = true;
      if (b.metrics.hasUsageKwh) anyKwh = true;

      gridRows.add(ElectricityBillGridRow.parent(b));

      final matchingPeriods = fyFilter == null
          ? b.periods
          : [for (final p in b.periods) if (p.taxYearEnd == fyFilter) p];
      if (b.isSplitAcrossFy) {
        for (final p in matchingPeriods) {
          gridRows.add(ElectricityBillGridRow.segment(parent: b, segment: p));
        }
      }
      for (final p in matchingPeriods) {
        final m = ElectricityMetrics.fromPeriodRow(p);
        days += p.days;
        charges += m.totalCharges;
        solar += p.solarExportAmount;
        paid += m.totalPaid;
      }
    }

    return ElectricityBillsViewData(
      bills: List<ElectricityBillWithPeriods>.unmodifiable(filteredBills),
      gridRows: List<ElectricityBillGridRow>.unmodifiable(gridRows),
      totalBillsCount: filteredBills.length,
      totalDays: days,
      totalCharges: ElectricityCalculator.roundCents(charges),
      totalSolarExport: ElectricityCalculator.roundCents(solar),
      totalPaid: ElectricityCalculator.roundCents(paid),
      avgCostPerDay: days > 0 ? paid / days : 0.0,
      hasShoulderCharges: anyShoulder,
      hasBillRelief: anyRelief,
      hasNonBillableCredit: anyNonBillable,
      hasReversedCharge: anyReversed,
      hasRetailerOrPlan: anyPlan,
      hasUsageKwh: anyKwh,
    );
  });
});

/// Memoised FY-grouped Electricity Summary report (`FR-ELC-02`).
final electricitySummaryReportProvider =
    Provider<AsyncValue<ElectricitySummaryReport>>((ref) {
  return ref
      .watch(electricityAllPeriodsProvider)
      .whenData(ElectricityReportCalculator.buildSummaryReport);
});

/// Memoised chronological trend points for the Trends & Charts tab.
final electricityTrendPointsProvider =
    Provider<AsyncValue<List<ElectricityTrendPoint>>>((ref) {
  final periodsAsync = ref.watch(electricityAllPeriodsProvider);
  final fyFilter = ref.watch(electricitySelectedFyFilterProvider);
  return periodsAsync.whenData(
    (periods) => ElectricityReportCalculator.buildTrendPoints(
      periods,
      filterTaxYearEnd: fyFilter,
    ),
  );
});

/// Live KPI summary consumed by Money Hub (`Electricity Usage & Expense
/// Tracker` active module card).
class ElectricityHubSummary {
  const ElectricityHubSummary({
    required this.billCount,
    required this.totalNetPaid,
    required this.avgCostPerDay,
    this.totalSolarExport = 0.0,
  });

  final int billCount;
  final double totalNetPaid;
  final double avgCostPerDay;
  final double totalSolarExport;
}

final electricityHubSummaryProvider =
    Provider<AsyncValue<ElectricityHubSummary>>((ref) {
  final billsAsync = ref.watch(electricityBillsWithPeriodsProvider);
  return billsAsync.whenData((bills) {
    var days = 0;
    var netPaid = 0.0;
    var solarExport = 0.0;
    for (final b in bills) {
      days += b.totalDays;
      netPaid += b.metrics.totalPaid;
      solarExport += b.bill.solarExportAmount;
    }
    return ElectricityHubSummary(
      billCount: bills.length,
      totalNetPaid: ElectricityCalculator.roundCents(netPaid),
      avgCostPerDay: days > 0 ? netPaid / days : 0.0,
      totalSolarExport: ElectricityCalculator.roundCents(solarExport),
    );
  });
});

/// Live current Australian Financial Year summary for the Dashboard Electricity
/// overview card (`FR-ELC-01`, `FR-ELC-02`). Uses normalised per-FY pro-rata
/// segments so bills spanning 30 June contribute only their current-FY share.
class CurrentFyElectricitySummary {
  const CurrentFyElectricitySummary({
    required this.taxYearEnd,
    required this.billCount,
    required this.totalDays,
    required this.totalNetPaid,
    required this.avgCostPerDay,
    required this.totalSolarExport,
    this.latestBillEndDate,
  });

  final int taxYearEnd;
  final int billCount;
  final int totalDays;
  final double totalNetPaid;
  final double avgCostPerDay;
  final double totalSolarExport;
  final DateTime? latestBillEndDate;
}

final currentFyElectricitySummaryProvider =
    Provider<AsyncValue<CurrentFyElectricitySummary>>((ref) {
  final billsAsync = ref.watch(electricityBillsWithPeriodsProvider);
  final now = ref.watch(clockProvider)();
  final taxYearEnd = AuFormatters.australianFinancialYearEnd(now).year;
  return billsAsync.whenData((bills) {
    var billCount = 0;
    var days = 0;
    var netPaid = 0.0;
    var solarExport = 0.0;
    DateTime? fyLatestEnd;
    DateTime? overallLatestEnd;

    for (final b in bills) {
      if (overallLatestEnd == null ||
          b.bill.endDate.isAfter(overallLatestEnd)) {
        overallLatestEnd = b.bill.endDate;
      }
      final fyPeriods = [
        for (final p in b.periods)
          if (p.taxYearEnd == taxYearEnd) p,
      ];
      if (fyPeriods.isEmpty) continue;
      billCount++;
      if (fyLatestEnd == null || b.bill.endDate.isAfter(fyLatestEnd)) {
        fyLatestEnd = b.bill.endDate;
      }
      for (final p in fyPeriods) {
        final m = ElectricityMetrics.fromPeriodRow(p);
        days += p.days;
        netPaid += m.totalPaid;
        solarExport += p.solarExportAmount;
      }
    }

    return CurrentFyElectricitySummary(
      taxYearEnd: taxYearEnd,
      billCount: billCount,
      totalDays: days,
      totalNetPaid: ElectricityCalculator.roundCents(netPaid),
      avgCostPerDay: days > 0 ? netPaid / days : 0.0,
      totalSolarExport: ElectricityCalculator.roundCents(solarExport),
      latestBillEndDate: fyLatestEnd ?? overallLatestEnd,
    );
  });
});
