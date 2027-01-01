// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'electricity_dao.dart';

// ignore_for_file: type=lint
mixin _$ElectricityDaoMixin on DatabaseAccessor<AppDatabase> {
  $ElectricityBillsTable get electricityBills =>
      attachedDatabase.electricityBills;
  $ElectricityBillPeriodsTable get electricityBillPeriods =>
      attachedDatabase.electricityBillPeriods;
  ElectricityDaoManager get managers => ElectricityDaoManager(this);
}

class ElectricityDaoManager {
  final _$ElectricityDaoMixin _db;
  ElectricityDaoManager(this._db);
  $$ElectricityBillsTableTableManager get electricityBills =>
      $$ElectricityBillsTableTableManager(
        _db.attachedDatabase,
        _db.electricityBills,
      );
  $$ElectricityBillPeriodsTableTableManager get electricityBillPeriods =>
      $$ElectricityBillPeriodsTableTableManager(
        _db.attachedDatabase,
        _db.electricityBillPeriods,
      );
}
