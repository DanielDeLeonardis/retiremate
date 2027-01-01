import 'package:drift/drift.dart';

import '../app_database.dart';
import 'backup_codec.dart';

/// Backup codec for Electricity Usage & Expense Tracker tables
/// (`electricity_bills`, `electricity_bill_periods`).
class ElectricityBackupCodec implements DomainBackupCodec {
  const ElectricityBackupCodec();

  @override
  Future<void> exportTables(AppDatabase db, Map<String, Object?> target) async {
    final elecBills = await db.select(db.electricityBills).get();
    final elecPeriods = await db.select(db.electricityBillPeriods).get();

    target['electricity_bills'] = [
      for (final b in elecBills)
        {
          'id': b.id,
          'startDate': b.startDate.toUtc().toIso8601String(),
          'endDate': b.endDate.toUtc().toIso8601String(),
          'retailer': b.retailer,
          'planName': b.planName,
          'peakAmount': b.peakAmount,
          'offPeakAmount': b.offPeakAmount,
          'shoulderAmount': b.shoulderAmount,
          'dailySupplyAmount': b.dailySupplyAmount,
          'solarExportAmount': b.solarExportAmount,
          'billReliefAmount': b.billReliefAmount,
          'creditNonBillableAmount': b.creditNonBillableAmount,
          'reversedChargeAmount': b.reversedChargeAmount,
          'peakKwh': b.peakKwh,
          'offPeakKwh': b.offPeakKwh,
          'shoulderKwh': b.shoulderKwh,
          'solarExportKwh': b.solarExportKwh,
          'notes': b.notes,
          'createdAt': b.createdAt.toUtc().toIso8601String(),
          'updatedAt': b.updatedAt.toUtc().toIso8601String(),
        },
    ];
    target['electricity_bill_periods'] = [
      for (final p in elecPeriods)
        {
          'id': p.id,
          'billId': p.billId,
          'segmentIndex': p.segmentIndex,
          'startDate': p.startDate.toUtc().toIso8601String(),
          'endDate': p.endDate.toUtc().toIso8601String(),
          'taxYearEnd': p.taxYearEnd,
          'days': p.days,
          'peakAmount': p.peakAmount,
          'offPeakAmount': p.offPeakAmount,
          'shoulderAmount': p.shoulderAmount,
          'dailySupplyAmount': p.dailySupplyAmount,
          'solarExportAmount': p.solarExportAmount,
          'billReliefAmount': p.billReliefAmount,
          'creditNonBillableAmount': p.creditNonBillableAmount,
          'reversedChargeAmount': p.reversedChargeAmount,
          'peakKwh': p.peakKwh,
          'offPeakKwh': p.offPeakKwh,
          'shoulderKwh': p.shoulderKwh,
          'solarExportKwh': p.solarExportKwh,
        },
    ];
  }

  @override
  void validateTables(Map<String, Object?> tables) {
    BackupJsonHelpers.optionalList(tables, 'electricity_bills');
    BackupJsonHelpers.optionalList(tables, 'electricity_bill_periods');
  }

  @override
  Future<void> clearTables(AppDatabase db) async {
    await db.delete(db.electricityBillPeriods).go();
    await db.delete(db.electricityBills).go();
  }

  @override
  Future<void> restoreTables(
    AppDatabase db,
    Map<String, Object?> tables,
  ) async {
    for (final row in BackupJsonHelpers.optionalList(
      tables,
      'electricity_bills',
    )) {
      await db.into(db.electricityBills).insert(
            ElectricityBillsCompanion.insert(
              id: Value(BackupJsonHelpers.requireInt(row, 'id')),
              startDate: DateTime.parse(
                BackupJsonHelpers.requireString(row, 'startDate'),
              ),
              endDate: DateTime.parse(
                BackupJsonHelpers.requireString(row, 'endDate'),
              ),
              retailer: Value(BackupJsonHelpers.optionalString(row, 'retailer')),
              planName: Value(BackupJsonHelpers.optionalString(row, 'planName')),
              peakAmount: Value(
                BackupJsonHelpers.optionalDouble(row, 'peakAmount') ?? 0.0,
              ),
              offPeakAmount: Value(
                BackupJsonHelpers.optionalDouble(row, 'offPeakAmount') ?? 0.0,
              ),
              shoulderAmount: Value(
                BackupJsonHelpers.optionalDouble(row, 'shoulderAmount') ?? 0.0,
              ),
              dailySupplyAmount: Value(
                BackupJsonHelpers.optionalDouble(row, 'dailySupplyAmount') ??
                    0.0,
              ),
              solarExportAmount: Value(
                BackupJsonHelpers.optionalDouble(row, 'solarExportAmount') ??
                    0.0,
              ),
              billReliefAmount: Value(
                BackupJsonHelpers.optionalDouble(row, 'billReliefAmount') ??
                    0.0,
              ),
              creditNonBillableAmount: Value(
                BackupJsonHelpers.optionalDouble(
                      row,
                      'creditNonBillableAmount',
                    ) ??
                    0.0,
              ),
              reversedChargeAmount: Value(
                BackupJsonHelpers.optionalDouble(row, 'reversedChargeAmount') ??
                    0.0,
              ),
              peakKwh: Value(BackupJsonHelpers.optionalDouble(row, 'peakKwh')),
              offPeakKwh: Value(
                BackupJsonHelpers.optionalDouble(row, 'offPeakKwh'),
              ),
              shoulderKwh: Value(
                BackupJsonHelpers.optionalDouble(row, 'shoulderKwh'),
              ),
              solarExportKwh: Value(
                BackupJsonHelpers.optionalDouble(row, 'solarExportKwh'),
              ),
              notes: Value(BackupJsonHelpers.optionalString(row, 'notes')),
              createdAt: Value(
                DateTime.parse(
                  BackupJsonHelpers.requireString(row, 'createdAt'),
                ),
              ),
              updatedAt: Value(
                DateTime.parse(
                  BackupJsonHelpers.requireString(row, 'updatedAt'),
                ),
              ),
            ),
          );
    }

    for (final row in BackupJsonHelpers.optionalList(
      tables,
      'electricity_bill_periods',
    )) {
      await db.into(db.electricityBillPeriods).insert(
            ElectricityBillPeriodsCompanion.insert(
              id: Value(BackupJsonHelpers.requireInt(row, 'id')),
              billId: BackupJsonHelpers.requireInt(row, 'billId'),
              segmentIndex: Value(
                BackupJsonHelpers.optionalInt(row, 'segmentIndex') ?? 0,
              ),
              startDate: DateTime.parse(
                BackupJsonHelpers.requireString(row, 'startDate'),
              ),
              endDate: DateTime.parse(
                BackupJsonHelpers.requireString(row, 'endDate'),
              ),
              taxYearEnd: BackupJsonHelpers.requireInt(row, 'taxYearEnd'),
              days: BackupJsonHelpers.requireInt(row, 'days'),
              peakAmount: Value(
                BackupJsonHelpers.optionalDouble(row, 'peakAmount') ?? 0.0,
              ),
              offPeakAmount: Value(
                BackupJsonHelpers.optionalDouble(row, 'offPeakAmount') ?? 0.0,
              ),
              shoulderAmount: Value(
                BackupJsonHelpers.optionalDouble(row, 'shoulderAmount') ?? 0.0,
              ),
              dailySupplyAmount: Value(
                BackupJsonHelpers.optionalDouble(row, 'dailySupplyAmount') ??
                    0.0,
              ),
              solarExportAmount: Value(
                BackupJsonHelpers.optionalDouble(row, 'solarExportAmount') ??
                    0.0,
              ),
              billReliefAmount: Value(
                BackupJsonHelpers.optionalDouble(row, 'billReliefAmount') ??
                    0.0,
              ),
              creditNonBillableAmount: Value(
                BackupJsonHelpers.optionalDouble(
                      row,
                      'creditNonBillableAmount',
                    ) ??
                    0.0,
              ),
              reversedChargeAmount: Value(
                BackupJsonHelpers.optionalDouble(row, 'reversedChargeAmount') ??
                    0.0,
              ),
              peakKwh: Value(BackupJsonHelpers.optionalDouble(row, 'peakKwh')),
              offPeakKwh: Value(
                BackupJsonHelpers.optionalDouble(row, 'offPeakKwh'),
              ),
              shoulderKwh: Value(
                BackupJsonHelpers.optionalDouble(row, 'shoulderKwh'),
              ),
              solarExportKwh: Value(
                BackupJsonHelpers.optionalDouble(row, 'solarExportKwh'),
              ),
            ),
          );
    }
  }
}
