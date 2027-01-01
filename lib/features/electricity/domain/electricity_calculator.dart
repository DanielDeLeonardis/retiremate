import '../../../core/database/app_database.dart';
import '../../../core/formatting/au_formatters.dart';

/// Input model for creating or updating an electricity bill (`FR-ELC-01`).
///
/// Sign convention matching `Expenses.xlsx` (`Electricity` worksheet) and
/// `FR-ELC-01`:
/// - Charges (`peakAmount`, `offPeakAmount`, `shoulderAmount`,
///   `dailySupplyAmount`) are positive (`>= 0`).
/// - Offsets & credits (`solarExportAmount`, `billReliefAmount`,
///   `creditNonBillableAmount`, `reversedChargeAmount`) are negative (`<= 0`).
class ElectricityBillInput {
  const ElectricityBillInput({
    required this.startDate,
    required this.endDate,
    this.retailer,
    this.planName,
    this.peakAmount = 0.0,
    this.offPeakAmount = 0.0,
    this.shoulderAmount = 0.0,
    this.dailySupplyAmount = 0.0,
    this.solarExportAmount = 0.0,
    this.billReliefAmount = 0.0,
    this.creditNonBillableAmount = 0.0,
    this.reversedChargeAmount = 0.0,
    this.peakKwh,
    this.offPeakKwh,
    this.shoulderKwh,
    this.solarExportKwh,
    this.notes,
  });

  final DateTime startDate;
  final DateTime endDate;
  final String? retailer;
  final String? planName;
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
  final String? notes;

  /// Inclusive calendar day count (`End Date - Start Date + 1`), immune to
  /// Australian daylight-saving transitions.
  int get days => ElectricityCalculator.inclusiveDays(startDate, endDate);

  ElectricityMetrics get metrics => ElectricityMetrics(
        days: days,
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

/// A single Australian Financial Year segment produced by
/// [ElectricityCalculator.splitBillAcrossFinancialYears].
class ElectricityPeriodSegment {
  const ElectricityPeriodSegment({
    required this.startDate,
    required this.endDate,
    required this.taxYearEnd,
    required this.days,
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

  final DateTime startDate;
  final DateTime endDate;
  final int taxYearEnd;
  final int days;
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

  ElectricityMetrics get metrics => ElectricityMetrics(
        days: days,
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

/// Derived electricity cost, credit, daily average, and optional kWh usage
/// metrics matching `FR-ELC-01` and `Expenses.xlsx` (`Electricity` tab).
class ElectricityMetrics {
  const ElectricityMetrics({
    required this.days,
    required this.peakAmount,
    required this.offPeakAmount,
    this.shoulderAmount = 0.0,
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

  factory ElectricityMetrics.fromPeriodRow(ElectricityBillPeriodRow row) {
    return ElectricityMetrics(
      days: row.days,
      peakAmount: row.peakAmount,
      offPeakAmount: row.offPeakAmount,
      shoulderAmount: row.shoulderAmount,
      dailySupplyAmount: row.dailySupplyAmount,
      solarExportAmount: row.solarExportAmount,
      billReliefAmount: row.billReliefAmount,
      creditNonBillableAmount: row.creditNonBillableAmount,
      reversedChargeAmount: row.reversedChargeAmount,
      peakKwh: row.peakKwh,
      offPeakKwh: row.offPeakKwh,
      shoulderKwh: row.shoulderKwh,
      solarExportKwh: row.solarExportKwh,
    );
  }

  final int days;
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

  /// `Peak + Off-Peak + Shoulder + Daily Supply`.
  double get totalCharges =>
      peakAmount + offPeakAmount + shoulderAmount + dailySupplyAmount;

  /// `Total Charges + Solar Export` (solar export is negative).
  double get totalChargeAfterSolarExport => totalCharges + solarExportAmount;

  /// `Total Charge After Solar Export + Bill Relief + Credit Non-Billable + Reversed Charge`.
  double get totalPaid =>
      totalChargeAfterSolarExport +
      billReliefAmount +
      creditNonBillableAmount +
      reversedChargeAmount;

  double get avgCostPerDay => days > 0 ? totalPaid / days : 0.0;

  double get avgTotalChargePerDay => days > 0 ? totalCharges / days : 0.0;

  double get avgChargeAfterSolarExportPerDay =>
      days > 0 ? totalChargeAfterSolarExport / days : 0.0;

  double get avgSolarExportPerDay => days > 0 ? solarExportAmount / days : 0.0;

  bool get hasUsageKwh =>
      peakKwh != null ||
      offPeakKwh != null ||
      shoulderKwh != null ||
      solarExportKwh != null;

  double get totalUsageKwh =>
      (peakKwh ?? 0.0) + (offPeakKwh ?? 0.0) + (shoulderKwh ?? 0.0);

  double get avgUsageKwhPerDay => days > 0 ? totalUsageKwh / days : 0.0;

  double get avgSolarExportKwhPerDay =>
      days > 0 ? (solarExportKwh ?? 0.0) / days : 0.0;
}

/// Deterministic electricity billing & cross-30 June pro-rata splitting engine
/// (`FR-ELC-01`).
abstract final class ElectricityCalculator {
  /// Returns inclusive calendar days (`End - Start + 1`) using UTC date
  /// arithmetic so Australian DST transitions never cause off-by-one counts.
  static int inclusiveDays(DateTime startDate, DateTime endDate) {
    final s = DateTime.utc(startDate.year, startDate.month, startDate.day);
    final e = DateTime.utc(endDate.year, endDate.month, endDate.day);
    if (e.isBefore(s)) {
      throw ArgumentError('End date must be on or after start date.');
    }
    return e.difference(s).inDays + 1;
  }

  /// Rounds [value] to exact Australian cents (`2` decimal places) avoiding
  /// `-0.0`.
  static double roundCents(double value) {
    final rounded = (value * 100.0).round() / 100.0;
    return rounded == 0 ? 0.0 : rounded;
  }

  /// Normalises a credit field so non-zero positive inputs become negative
  /// (`<= 0`), matching `FR-ELC-01`.
  static double normaliseCreditAmount(double value) {
    final rounded = roundCents(value);
    if (rounded > 0) return -rounded;
    return rounded == 0 ? 0.0 : rounded;
  }

  /// Returns `true` when inclusive date ranges `[startA..endA]` and
  /// `[startB..endB]` overlap by at least one calendar day (`TD-54`).
  static bool datesOverlap(
    DateTime startA,
    DateTime endA,
    DateTime startB,
    DateTime endB,
  ) {
    final sA = DateTime.utc(startA.year, startA.month, startA.day);
    final eA = DateTime.utc(endA.year, endA.month, endA.day);
    final sB = DateTime.utc(startB.year, startB.month, startB.day);
    final eB = DateTime.utc(endB.year, endB.month, endB.day);
    return !sA.isAfter(eB) && !sB.isAfter(eA);
  }

  /// Returns all [existingBills] whose inclusive date span overlaps
  /// `[startDate..endDate]`, optionally excluding [excludeBillId] when editing
  /// an existing record (`TD-54`).
  static List<ElectricityBillRow> findOverlappingBills({
    required DateTime startDate,
    required DateTime endDate,
    required Iterable<ElectricityBillRow> existingBills,
    int? excludeBillId,
  }) {
    return [
      for (final b in existingBills)
        if (b.id != excludeBillId &&
            datesOverlap(startDate, endDate, b.startDate, b.endDate))
          b,
    ];
  }

  /// Splits [input] across Australian Financial Year boundaries (`30 June` /
  /// `1 July`) proportional to `Segment Days / Total Supply Days`.
  ///
  /// Penny-remainder reconciliation places any rounding delta on the final
  /// segment so `sum(segments.field) == input.field` to exact `$0.00` variance.
  static List<ElectricityPeriodSegment> splitBillAcrossFinancialYears(
    ElectricityBillInput input,
  ) {
    final start = DateTime(
      input.startDate.year,
      input.startDate.month,
      input.startDate.day,
    );
    final end = DateTime(
      input.endDate.year,
      input.endDate.month,
      input.endDate.day,
    );
    final totalDays = inclusiveDays(start, end);

    // Partition [start..end] into contiguous single-FY date spans.
    final spans = <({DateTime start, DateTime end, int fyEnd, int days})>[];
    var cursor = start;
    while (!cursor.isAfter(end)) {
      final fyEndDate = AuFormatters.australianFinancialYearEnd(cursor);
      final spanEnd = end.isBefore(fyEndDate) ? end : fyEndDate;
      spans.add((
        start: cursor,
        end: spanEnd,
        fyEnd: fyEndDate.year,
        days: inclusiveDays(cursor, spanEnd),
      ));
      cursor = DateTime(spanEnd.year, spanEnd.month, spanEnd.day + 1);
    }

    if (spans.length == 1) {
      final s = spans.single;
      return [
        ElectricityPeriodSegment(
          startDate: s.start,
          endDate: s.end,
          taxYearEnd: s.fyEnd,
          days: s.days,
          peakAmount: roundCents(input.peakAmount),
          offPeakAmount: roundCents(input.offPeakAmount),
          shoulderAmount: roundCents(input.shoulderAmount),
          dailySupplyAmount: roundCents(input.dailySupplyAmount),
          solarExportAmount: roundCents(input.solarExportAmount),
          billReliefAmount: roundCents(input.billReliefAmount),
          creditNonBillableAmount: roundCents(input.creditNonBillableAmount),
          reversedChargeAmount: roundCents(input.reversedChargeAmount),
          peakKwh: input.peakKwh,
          offPeakKwh: input.offPeakKwh,
          shoulderKwh: input.shoulderKwh,
          solarExportKwh: input.solarExportKwh,
        ),
      ];
    }

    List<double> allocateMoney(double total) {
      final exactTotal = roundCents(total);
      final parts = <double>[];
      var running = 0.0;
      for (var i = 0; i < spans.length; i++) {
        if (i < spans.length - 1) {
          final share = roundCents(exactTotal * spans[i].days / totalDays);
          parts.add(share);
          running = roundCents(running + share);
        } else {
          parts.add(roundCents(exactTotal - running));
        }
      }
      return parts;
    }

    List<double?> allocateKwh(double? total) {
      if (total == null) {
        return List<double?>.filled(spans.length, null);
      }
      final parts = <double?>[];
      var running = 0.0;
      for (var i = 0; i < spans.length; i++) {
        if (i < spans.length - 1) {
          final share = ((total * spans[i].days / totalDays) * 100.0).round() /
              100.0;
          parts.add(share);
          running += share;
        } else {
          final rem = ((total - running) * 100.0).round() / 100.0;
          parts.add(rem == 0 ? 0.0 : rem);
        }
      }
      return parts;
    }

    final peakParts = allocateMoney(input.peakAmount);
    final offPeakParts = allocateMoney(input.offPeakAmount);
    final shoulderParts = allocateMoney(input.shoulderAmount);
    final supplyParts = allocateMoney(input.dailySupplyAmount);
    final solarParts = allocateMoney(input.solarExportAmount);
    final reliefParts = allocateMoney(input.billReliefAmount);
    final creditParts = allocateMoney(input.creditNonBillableAmount);
    final reversedParts = allocateMoney(input.reversedChargeAmount);

    final peakKwhParts = allocateKwh(input.peakKwh);
    final offPeakKwhParts = allocateKwh(input.offPeakKwh);
    final shoulderKwhParts = allocateKwh(input.shoulderKwh);
    final solarKwhParts = allocateKwh(input.solarExportKwh);

    return [
      for (var i = 0; i < spans.length; i++)
        ElectricityPeriodSegment(
          startDate: spans[i].start,
          endDate: spans[i].end,
          taxYearEnd: spans[i].fyEnd,
          days: spans[i].days,
          peakAmount: peakParts[i],
          offPeakAmount: offPeakParts[i],
          shoulderAmount: shoulderParts[i],
          dailySupplyAmount: supplyParts[i],
          solarExportAmount: solarParts[i],
          billReliefAmount: reliefParts[i],
          creditNonBillableAmount: creditParts[i],
          reversedChargeAmount: reversedParts[i],
          peakKwh: peakKwhParts[i],
          offPeakKwh: offPeakKwhParts[i],
          shoulderKwh: shoulderKwhParts[i],
          solarExportKwh: solarKwhParts[i],
        ),
    ];
  }
}
