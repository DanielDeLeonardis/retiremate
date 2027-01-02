// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'superannuation_dao.dart';

// ignore_for_file: type=lint
mixin _$SuperannuationDaoMixin on DatabaseAccessor<AppDatabase> {
  $HouseholdProfilesTable get householdProfiles =>
      attachedDatabase.householdProfiles;
  $MembersTable get members => attachedDatabase.members;
  $SuperAccountsTable get superAccounts => attachedDatabase.superAccounts;
  $SuperInvestmentAllocationsTable get superInvestmentAllocations =>
      attachedDatabase.superInvestmentAllocations;
  $SuperDeathNominationsTable get superDeathNominations =>
      attachedDatabase.superDeathNominations;
  $SuperNominationBeneficiariesTable get superNominationBeneficiaries =>
      attachedDatabase.superNominationBeneficiaries;
  $SuperStatementsTable get superStatements => attachedDatabase.superStatements;
  SuperannuationDaoManager get managers => SuperannuationDaoManager(this);
}

class SuperannuationDaoManager {
  final _$SuperannuationDaoMixin _db;
  SuperannuationDaoManager(this._db);
  $$HouseholdProfilesTableTableManager get householdProfiles =>
      $$HouseholdProfilesTableTableManager(
        _db.attachedDatabase,
        _db.householdProfiles,
      );
  $$MembersTableTableManager get members =>
      $$MembersTableTableManager(_db.attachedDatabase, _db.members);
  $$SuperAccountsTableTableManager get superAccounts =>
      $$SuperAccountsTableTableManager(_db.attachedDatabase, _db.superAccounts);
  $$SuperInvestmentAllocationsTableTableManager
  get superInvestmentAllocations =>
      $$SuperInvestmentAllocationsTableTableManager(
        _db.attachedDatabase,
        _db.superInvestmentAllocations,
      );
  $$SuperDeathNominationsTableTableManager get superDeathNominations =>
      $$SuperDeathNominationsTableTableManager(
        _db.attachedDatabase,
        _db.superDeathNominations,
      );
  $$SuperNominationBeneficiariesTableTableManager
  get superNominationBeneficiaries =>
      $$SuperNominationBeneficiariesTableTableManager(
        _db.attachedDatabase,
        _db.superNominationBeneficiaries,
      );
  $$SuperStatementsTableTableManager get superStatements =>
      $$SuperStatementsTableTableManager(
        _db.attachedDatabase,
        _db.superStatements,
      );
}
