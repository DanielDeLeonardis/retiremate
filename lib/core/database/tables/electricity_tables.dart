import 'package:drift/drift.dart';

/// Parent electricity bill records capturing billing dates, monetary charges,
/// solar feed-in & government bill relief credits, and optional kWh usage /
/// retailer metadata (`FR-ELC-01`).
@DataClassName('ElectricityBillRow')
class ElectricityBills extends Table {
  IntColumn get id => integer().autoIncrement()();
  DateTimeColumn get startDate => dateTime()();
  DateTimeColumn get endDate => dateTime()();
  TextColumn get retailer => text().nullable()();
  TextColumn get planName => text().nullable()();
  RealColumn get peakAmount => real().withDefault(const Constant(0.0))();
  RealColumn get offPeakAmount => real().withDefault(const Constant(0.0))();
  RealColumn get shoulderAmount => real().withDefault(const Constant(0.0))();
  RealColumn get dailySupplyAmount => real().withDefault(const Constant(0.0))();
  RealColumn get solarExportAmount => real().withDefault(const Constant(0.0))();
  RealColumn get billReliefAmount => real().withDefault(const Constant(0.0))();
  RealColumn get creditNonBillableAmount =>
      real().withDefault(const Constant(0.0))();
  RealColumn get reversedChargeAmount =>
      real().withDefault(const Constant(0.0))();
  RealColumn get peakKwh => real().nullable()();
  RealColumn get offPeakKwh => real().nullable()();
  RealColumn get shoulderKwh => real().nullable()();
  RealColumn get solarExportKwh => real().nullable()();
  TextColumn get notes => text().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
}

/// Normalised per-financial-year electricity bill segments (`FR-ELC-01`).
///
/// A single-FY bill has 1 segment matching its parent bill; a bill spanning
/// 30 June / 1 July automatically produces 2+ pro-rata segments whose monetary
/// totals reconcile to exact `$0.00` variance with the parent bill.
@DataClassName('ElectricityBillPeriodRow')
class ElectricityBillPeriods extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get billId => integer().references(
        ElectricityBills,
        #id,
        onDelete: KeyAction.cascade,
      )();
  IntColumn get segmentIndex => integer().withDefault(const Constant(0))();
  DateTimeColumn get startDate => dateTime()();
  DateTimeColumn get endDate => dateTime()();
  IntColumn get taxYearEnd => integer()();
  IntColumn get days => integer()();
  RealColumn get peakAmount => real().withDefault(const Constant(0.0))();
  RealColumn get offPeakAmount => real().withDefault(const Constant(0.0))();
  RealColumn get shoulderAmount => real().withDefault(const Constant(0.0))();
  RealColumn get dailySupplyAmount => real().withDefault(const Constant(0.0))();
  RealColumn get solarExportAmount => real().withDefault(const Constant(0.0))();
  RealColumn get billReliefAmount => real().withDefault(const Constant(0.0))();
  RealColumn get creditNonBillableAmount =>
      real().withDefault(const Constant(0.0))();
  RealColumn get reversedChargeAmount =>
      real().withDefault(const Constant(0.0))();
  RealColumn get peakKwh => real().nullable()();
  RealColumn get offPeakKwh => real().nullable()();
  RealColumn get shoulderKwh => real().nullable()();
  RealColumn get solarExportKwh => real().nullable()();
}
