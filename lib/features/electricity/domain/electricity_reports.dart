import '../../../core/database/app_database.dart';
import '../../../core/formatting/au_formatters.dart';
import '../../../core/interfaces/report_exporter.dart';
import 'electricity_calculator.dart';

/// Aggregated Australian Financial Year row matching all columns of the legacy
/// `Electricity Summary` worksheet plus optional Shoulder / kWh totals and all
/// 4 daily averages (`FR-ELC-02`).
class ElectricityFySummaryRow {
  const ElectricityFySummaryRow({
    required this.taxYearEnd,
    required this.totalDays,
    required this.peakAmount,
    required this.offPeakAmount,
    required this.shoulderAmount,
    required this.dailySupplyAmount,
    required this.solarExportAmount,
    required this.billReliefAmount,
    required this.creditNonBillableAmount,
    required this.reversedChargeAmount,
    this.peakKwh,
    this.offPeakKwh,
    this.shoulderKwh,
    this.solarExportKwh,
  });

  /// `0` indicates the Grand Total row.
  final int taxYearEnd;
  final int totalDays;
  final double peakAmount;
  final double offPeakAmount;
  final double shoulderAmount;
  final double dailySupplyAmount;
  final double solarExportAmount;
  final double billReliefAmount;
  final double creditNonBillableAmount;
  final double reversedChargeAmount;
  final double? peakKwh;
  final double? offPeakKwh;
  final double? shoulderKwh;
  final double? solarExportKwh;

  bool get isGrandTotal => taxYearEnd == 0;

  ElectricityMetrics get metrics => ElectricityMetrics(
        days: totalDays,
        peakAmount: peakAmount,
        offPeakAmount: offPeakAmount,
        shoulderAmount: shoulderAmount,
        dailySupplyAmount: dailySupplyAmount,
        solarExportAmount: solarExportAmount,
        billReliefAmount: billReliefAmount,
        creditNonBillableAmount: creditNonBillableAmount,
        reversedChargeAmount: reversedChargeAmount,
        peakKwh: peakKwh,
        offPeakKwh: offPeakKwh,
        shoulderKwh: shoulderKwh,
        solarExportKwh: solarExportKwh,
      );
}

/// Complete FY-grouped Electricity Summary report with grand total and export
/// builder (`FR-ELC-02`).
class ElectricitySummaryReport {
  const ElectricitySummaryReport({
    required this.rows,
    required this.grandTotal,
    required this.hasShoulderCharges,
    required this.hasUsageKwh,
    this.hasBillRelief = false,
    this.hasNonBillableCredit = false,
    this.hasReversedCharge = false,
  });

  final List<ElectricityFySummaryRow> rows;
  final ElectricityFySummaryRow grandTotal;
  final bool hasShoulderCharges;
  final bool hasUsageKwh;
  final bool hasBillRelief;
  final bool hasNonBillableCredit;
  final bool hasReversedCharge;

  bool get isEmpty => rows.isEmpty;

  /// Builds a portable [ReportExportRequest] for CSV, PDF, or Excel export.
  ReportExportRequest toExportRequest({
    required String title,
    String? subtitle,
    required List<String> headers,
    required String Function(int taxYearEnd) fyLabelBuilder,
    required String grandTotalLabel,
  }) {
    List<Object?> buildRow(ElectricityFySummaryRow r) {
      final m = r.metrics;
      return [
        r.isGrandTotal ? grandTotalLabel : fyLabelBuilder(r.taxYearEnd),
        r.totalDays,
        ElectricityCalculator.roundCents(r.peakAmount),
        ElectricityCalculator.roundCents(r.offPeakAmount),
        if (hasShoulderCharges)
          ElectricityCalculator.roundCents(r.shoulderAmount),
        ElectricityCalculator.roundCents(r.dailySupplyAmount),
        ElectricityCalculator.roundCents(m.totalCharges),
        ElectricityCalculator.roundCents(r.solarExportAmount),
        ElectricityCalculator.roundCents(r.billReliefAmount),
        ElectricityCalculator.roundCents(r.creditNonBillableAmount),
        ElectricityCalculator.roundCents(r.reversedChargeAmount),
        ElectricityCalculator.roundCents(m.totalPaid),
        ElectricityCalculator.roundCents(m.avgCostPerDay),
        ElectricityCalculator.roundCents(m.avgTotalChargePerDay),
        ElectricityCalculator.roundCents(m.avgChargeAfterSolarExportPerDay),
        ElectricityCalculator.roundCents(m.avgSolarExportPerDay),
      ];
    }

    return ReportExportRequest(
      title: title,
      subtitle: subtitle,
      headers: headers,
      rows: [
        for (final r in rows) buildRow(r),
        if (rows.isNotEmpty) buildRow(grandTotal),
      ],
    );
  }
}

/// Chronological billing-period data point driving seasonal daily cost and
/// solar-offset trend charts (`FR-ELC-02`).
class ElectricityTrendPoint {
  const ElectricityTrendPoint({
    required this.periodId,
    required this.startDate,
    required this.endDate,
    required this.taxYearEnd,
    required this.days,
    required this.avgTotalChargePerDay,
    required this.avgChargeAfterSolarPerDay,
    required this.avgCostPerDay,
    required this.avgSolarExportPerDay,
    required this.totalPaid,
    required this.totalCharges,
    required this.solarExportAmount,
  });

  final int periodId;
  final DateTime startDate;
  final DateTime endDate;
  final int taxYearEnd;
  final int days;
  final double avgTotalChargePerDay;
  final double avgChargeAfterSolarPerDay;
  final double avgCostPerDay;
  final double avgSolarExportPerDay;
  final double totalPaid;
  final double totalCharges;
  final double solarExportAmount;

  String get shortPeriodLabel => AuFormatters.formatDate(startDate).substring(3);
}

/// Pure deterministic report & trend builder for Electricity tracking.
abstract final class ElectricityReportCalculator {
  /// Groups [periods] by Australian Financial Year (`taxYearEnd`) ascending
  /// and computes a matching Grand Total row.
  static ElectricitySummaryReport buildSummaryReport(
    List<ElectricityBillPeriodRow> periods,
  ) {
    final grouped = <int, List<ElectricityBillPeriodRow>>{};
    var anyShoulder = false;
    var anyKwh = false;
    var anyRelief = false;
    var anyNonBillable = false;
    var anyReversed = false;

    for (final p in periods) {
      grouped.putIfAbsent(p.taxYearEnd, () => []).add(p);
      if (p.shoulderAmount.abs() > 0.0001) anyShoulder = true;
      if (p.billReliefAmount.abs() > 0.0001) anyRelief = true;
      if (p.creditNonBillableAmount.abs() > 0.0001) anyNonBillable = true;
      if (p.reversedChargeAmount.abs() > 0.0001) anyReversed = true;
      if (p.peakKwh != null ||
          p.offPeakKwh != null ||
          p.shoulderKwh != null ||
          p.solarExportKwh != null) {
        anyKwh = true;
      }
    }

    final sortedYears = grouped.keys.toList()..sort();

    ElectricityFySummaryRow aggregate(
      int taxYearEnd,
      Iterable<ElectricityBillPeriodRow> items,
    ) {
      var days = 0;
      var peak = 0.0;
      var offPeak = 0.0;
      var shoulder = 0.0;
      var supply = 0.0;
      var solar = 0.0;
      var relief = 0.0;
      var credit = 0.0;
      var reversed = 0.0;
      double? peakKwh;
      double? offPeakKwh;
      double? shoulderKwh;
      double? solarKwh;

      for (final p in items) {
        days += p.days;
        peak += p.peakAmount;
        offPeak += p.offPeakAmount;
        shoulder += p.shoulderAmount;
        supply += p.dailySupplyAmount;
        solar += p.solarExportAmount;
        relief += p.billReliefAmount;
        credit += p.creditNonBillableAmount;
        reversed += p.reversedChargeAmount;
        if (p.peakKwh != null) peakKwh = (peakKwh ?? 0.0) + p.peakKwh!;
        if (p.offPeakKwh != null) {
          offPeakKwh = (offPeakKwh ?? 0.0) + p.offPeakKwh!;
        }
        if (p.shoulderKwh != null) {
          shoulderKwh = (shoulderKwh ?? 0.0) + p.shoulderKwh!;
        }
        if (p.solarExportKwh != null) {
          solarKwh = (solarKwh ?? 0.0) + p.solarExportKwh!;
        }
      }

      return ElectricityFySummaryRow(
        taxYearEnd: taxYearEnd,
        totalDays: days,
        peakAmount: ElectricityCalculator.roundCents(peak),
        offPeakAmount: ElectricityCalculator.roundCents(offPeak),
        shoulderAmount: ElectricityCalculator.roundCents(shoulder),
        dailySupplyAmount: ElectricityCalculator.roundCents(supply),
        solarExportAmount: ElectricityCalculator.roundCents(solar),
        billReliefAmount: ElectricityCalculator.roundCents(relief),
        creditNonBillableAmount: ElectricityCalculator.roundCents(credit),
        reversedChargeAmount: ElectricityCalculator.roundCents(reversed),
        peakKwh: peakKwh,
        offPeakKwh: offPeakKwh,
        shoulderKwh: shoulderKwh,
        solarExportKwh: solarKwh,
      );
    }

    final rows = [
      for (final fy in sortedYears) aggregate(fy, grouped[fy]!),
    ];
    final grandTotal = aggregate(0, periods);

    return ElectricitySummaryReport(
      rows: List<ElectricityFySummaryRow>.unmodifiable(rows),
      grandTotal: grandTotal,
      hasShoulderCharges: anyShoulder,
      hasUsageKwh: anyKwh,
      hasBillRelief: anyRelief,
      hasNonBillableCredit: anyNonBillable,
      hasReversedCharge: anyReversed,
    );
  }

  /// Builds chronological trend points for seasonal daily-average charts.
  static List<ElectricityTrendPoint> buildTrendPoints(
    List<ElectricityBillPeriodRow> periods, {
    int? filterTaxYearEnd,
  }) {
    final filtered = [
      for (final p in periods)
        if (filterTaxYearEnd == null || p.taxYearEnd == filterTaxYearEnd) p,
    ]..sort((a, b) {
        final cmp = a.startDate.compareTo(b.startDate);
        if (cmp != 0) return cmp;
        return a.segmentIndex.compareTo(b.segmentIndex);
      });

    return List<ElectricityTrendPoint>.unmodifiable([
      for (final p in filtered)
        () {
          final m = ElectricityMetrics.fromPeriodRow(p);
          return ElectricityTrendPoint(
            periodId: p.id,
            startDate: p.startDate,
            endDate: p.endDate,
            taxYearEnd: p.taxYearEnd,
            days: p.days,
            avgTotalChargePerDay: m.avgTotalChargePerDay,
            avgChargeAfterSolarPerDay: m.avgChargeAfterSolarExportPerDay,
            avgCostPerDay: m.avgCostPerDay,
            avgSolarExportPerDay: m.avgSolarExportPerDay,
            totalPaid: m.totalPaid,
            totalCharges: m.totalCharges,
            solarExportAmount: p.solarExportAmount,
          );
        }(),
    ]);
  }
}
