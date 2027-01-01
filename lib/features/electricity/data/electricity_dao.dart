import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';
import '../domain/electricity_calculator.dart';

part 'electricity_dao.g.dart';

/// Joined parent electricity bill alongside its normalised per-FY segments.
class ElectricityBillWithPeriods {
  const ElectricityBillWithPeriods({
    required this.bill,
    required this.periods,
  });

  final ElectricityBillRow bill;
  final List<ElectricityBillPeriodRow> periods;

  bool get isSplitAcrossFy => periods.length > 1;

  int get totalDays => periods.fold(0, (sum, p) => sum + p.days);

  ElectricityMetrics get metrics => ElectricityMetrics(
        days: totalDays,
        peakAmount: bill.peakAmount,
        offPeakAmount: bill.offPeakAmount,
        shoulderAmount: bill.shoulderAmount,
        dailySupplyAmount: bill.dailySupplyAmount,
        solarExportAmount: bill.solarExportAmount,
        billReliefAmount: bill.billReliefAmount,
        creditNonBillableAmount: bill.creditNonBillableAmount,
        reversedChargeAmount: bill.reversedChargeAmount,
        peakKwh: bill.peakKwh,
        offPeakKwh: bill.offPeakKwh,
        shoulderKwh: bill.shoulderKwh,
        solarExportKwh: bill.solarExportKwh,
      );
}

/// Drift Data Access Object for Electricity Usage & Expense tracking
/// (`FR-ELC-01`, `FR-ELC-02`).
@DriftAccessor(tables: [ElectricityBills, ElectricityBillPeriods])
class ElectricityDao extends DatabaseAccessor<AppDatabase>
    with _$ElectricityDaoMixin {
  ElectricityDao(super.db);

  /// Watches all parent electricity bills ordered most recent first.
  Stream<List<ElectricityBillRow>> watchBills() {
    return (select(electricityBills)
          ..orderBy([
            (t) => OrderingTerm.desc(t.startDate),
            (t) => OrderingTerm.desc(t.id),
          ]))
        .watch();
  }

  /// Watches all normalised FY segments ordered chronologically.
  Stream<List<ElectricityBillPeriodRow>> watchAllPeriods() {
    return (select(electricityBillPeriods)
          ..orderBy([
            (t) => OrderingTerm.asc(t.startDate),
            (t) => OrderingTerm.asc(t.segmentIndex),
            (t) => OrderingTerm.asc(t.id),
          ]))
        .watch();
  }

  /// Fetches all normalised FY segments once, ordered chronologically.
  Future<List<ElectricityBillPeriodRow>> getAllPeriods() {
    return (select(electricityBillPeriods)
          ..orderBy([
            (t) => OrderingTerm.asc(t.startDate),
            (t) => OrderingTerm.asc(t.segmentIndex),
            (t) => OrderingTerm.asc(t.id),
          ]))
        .get();
  }

  /// Watches every bill paired with its child FY segments.
  Stream<List<ElectricityBillWithPeriods>> watchBillsWithPeriods() {
    final query = select(electricityBills).join([
      leftOuterJoin(
        electricityBillPeriods,
        electricityBillPeriods.billId.equalsExp(electricityBills.id),
      ),
    ])
      ..orderBy([
        OrderingTerm.desc(electricityBills.startDate),
        OrderingTerm.desc(electricityBills.id),
        OrderingTerm.asc(electricityBillPeriods.segmentIndex),
      ]);

    return query.watch().map(_groupJoinedRows);
  }

  /// Fetches every bill paired with its child FY segments once.
  Future<List<ElectricityBillWithPeriods>> getAllBillsWithPeriods() async {
    final query = select(electricityBills).join([
      leftOuterJoin(
        electricityBillPeriods,
        electricityBillPeriods.billId.equalsExp(electricityBills.id),
      ),
    ])
      ..orderBy([
        OrderingTerm.desc(electricityBills.startDate),
        OrderingTerm.desc(electricityBills.id),
        OrderingTerm.asc(electricityBillPeriods.segmentIndex),
      ]);

    return _groupJoinedRows(await query.get());
  }

  List<ElectricityBillWithPeriods> _groupJoinedRows(List<TypedResult> rows) {
    final map = <int, (ElectricityBillRow, List<ElectricityBillPeriodRow>)>{};
    for (final row in rows) {
      final bill = row.readTable(electricityBills);
      final period = row.readTableOrNull(electricityBillPeriods);
      final entry = map.putIfAbsent(
        bill.id,
        () => (bill, <ElectricityBillPeriodRow>[]),
      );
      if (period != null) {
        entry.$2.add(period);
      }
    }
    return [
      for (final entry in map.values)
        ElectricityBillWithPeriods(
          bill: entry.$1,
          periods: List<ElectricityBillPeriodRow>.unmodifiable(entry.$2),
        ),
    ];
  }

  /// Saves (inserts or updates) a parent electricity bill and atomically
  /// generates/replaces its pro-rata Australian Financial Year segments.
  Future<int> saveBill(
    ElectricityBillInput input, {
    int? id,
    DateTime? now,
  }) async {
    final ts = now ?? DateTime.now();
    final segments = ElectricityCalculator.splitBillAcrossFinancialYears(input);
    String? clean(String? raw) =>
        (raw == null || raw.trim().isEmpty) ? null : raw.trim();

    return transaction(() async {
      final int billId;
      if (id == null) {
        billId = await into(electricityBills).insert(
          ElectricityBillsCompanion.insert(
            startDate: input.startDate,
            endDate: input.endDate,
            retailer: Value(clean(input.retailer)),
            planName: Value(clean(input.planName)),
            peakAmount: Value(input.peakAmount),
            offPeakAmount: Value(input.offPeakAmount),
            shoulderAmount: Value(input.shoulderAmount),
            dailySupplyAmount: Value(input.dailySupplyAmount),
            solarExportAmount: Value(input.solarExportAmount),
            billReliefAmount: Value(input.billReliefAmount),
            creditNonBillableAmount: Value(input.creditNonBillableAmount),
            reversedChargeAmount: Value(input.reversedChargeAmount),
            peakKwh: Value(input.peakKwh),
            offPeakKwh: Value(input.offPeakKwh),
            shoulderKwh: Value(input.shoulderKwh),
            solarExportKwh: Value(input.solarExportKwh),
            notes: Value(clean(input.notes)),
            createdAt: Value(ts),
            updatedAt: Value(ts),
          ),
        );
      } else {
        billId = id;
        await (update(electricityBills)..where((t) => t.id.equals(id))).write(
          ElectricityBillsCompanion(
            startDate: Value(input.startDate),
            endDate: Value(input.endDate),
            retailer: Value(clean(input.retailer)),
            planName: Value(clean(input.planName)),
            peakAmount: Value(input.peakAmount),
            offPeakAmount: Value(input.offPeakAmount),
            shoulderAmount: Value(input.shoulderAmount),
            dailySupplyAmount: Value(input.dailySupplyAmount),
            solarExportAmount: Value(input.solarExportAmount),
            billReliefAmount: Value(input.billReliefAmount),
            creditNonBillableAmount: Value(input.creditNonBillableAmount),
            reversedChargeAmount: Value(input.reversedChargeAmount),
            peakKwh: Value(input.peakKwh),
            offPeakKwh: Value(input.offPeakKwh),
            shoulderKwh: Value(input.shoulderKwh),
            solarExportKwh: Value(input.solarExportKwh),
            notes: Value(clean(input.notes)),
            updatedAt: Value(ts),
          ),
        );
        await (delete(electricityBillPeriods)
              ..where((t) => t.billId.equals(billId)))
            .go();
      }

      for (var i = 0; i < segments.length; i++) {
        final s = segments[i];
        await into(electricityBillPeriods).insert(
          ElectricityBillPeriodsCompanion.insert(
            billId: billId,
            segmentIndex: Value(i),
            startDate: s.startDate,
            endDate: s.endDate,
            taxYearEnd: s.taxYearEnd,
            days: s.days,
            peakAmount: Value(s.peakAmount),
            offPeakAmount: Value(s.offPeakAmount),
            shoulderAmount: Value(s.shoulderAmount),
            dailySupplyAmount: Value(s.dailySupplyAmount),
            solarExportAmount: Value(s.solarExportAmount),
            billReliefAmount: Value(s.billReliefAmount),
            creditNonBillableAmount: Value(s.creditNonBillableAmount),
            reversedChargeAmount: Value(s.reversedChargeAmount),
            peakKwh: Value(s.peakKwh),
            offPeakKwh: Value(s.offPeakKwh),
            shoulderKwh: Value(s.shoulderKwh),
            solarExportKwh: Value(s.solarExportKwh),
          ),
        );
      }

      return billId;
    });
  }

  /// Deletes a parent bill (cascading to all its child FY segments).
  Future<int> deleteBill(int billId) {
    return (delete(electricityBills)..where((t) => t.id.equals(billId))).go();
  }
}
