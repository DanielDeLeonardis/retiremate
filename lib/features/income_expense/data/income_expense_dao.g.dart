// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'income_expense_dao.dart';

// ignore_for_file: type=lint
mixin _$IncomeExpenseDaoMixin on DatabaseAccessor<AppDatabase> {
  $AccountsTable get accounts => attachedDatabase.accounts;
  $SuppliersTable get suppliers => attachedDatabase.suppliers;
  $ProvidersTable get providers => attachedDatabase.providers;
  $ServicesTable get services => attachedDatabase.services;
  $ProcessingPeriodsTable get processingPeriods =>
      attachedDatabase.processingPeriods;
  $DropTransactionRulesTable get dropTransactionRules =>
      attachedDatabase.dropTransactionRules;
  $TransactionMappingRulesTable get transactionMappingRules =>
      attachedDatabase.transactionMappingRules;
  $TransactionSplitRulesTable get transactionSplitRules =>
      attachedDatabase.transactionSplitRules;
  $TransactionSplitLinesTable get transactionSplitLines =>
      attachedDatabase.transactionSplitLines;
  $StagedRawTransactionsTable get stagedRawTransactions =>
      attachedDatabase.stagedRawTransactions;
  $StagedTransactionsTable get stagedTransactions =>
      attachedDatabase.stagedTransactions;
  $TransactionsTable get transactions => attachedDatabase.transactions;
  IncomeExpenseDaoManager get managers => IncomeExpenseDaoManager(this);
}

class IncomeExpenseDaoManager {
  final _$IncomeExpenseDaoMixin _db;
  IncomeExpenseDaoManager(this._db);
  $$AccountsTableTableManager get accounts =>
      $$AccountsTableTableManager(_db.attachedDatabase, _db.accounts);
  $$SuppliersTableTableManager get suppliers =>
      $$SuppliersTableTableManager(_db.attachedDatabase, _db.suppliers);
  $$ProvidersTableTableManager get providers =>
      $$ProvidersTableTableManager(_db.attachedDatabase, _db.providers);
  $$ServicesTableTableManager get services =>
      $$ServicesTableTableManager(_db.attachedDatabase, _db.services);
  $$ProcessingPeriodsTableTableManager get processingPeriods =>
      $$ProcessingPeriodsTableTableManager(
        _db.attachedDatabase,
        _db.processingPeriods,
      );
  $$DropTransactionRulesTableTableManager get dropTransactionRules =>
      $$DropTransactionRulesTableTableManager(
        _db.attachedDatabase,
        _db.dropTransactionRules,
      );
  $$TransactionMappingRulesTableTableManager get transactionMappingRules =>
      $$TransactionMappingRulesTableTableManager(
        _db.attachedDatabase,
        _db.transactionMappingRules,
      );
  $$TransactionSplitRulesTableTableManager get transactionSplitRules =>
      $$TransactionSplitRulesTableTableManager(
        _db.attachedDatabase,
        _db.transactionSplitRules,
      );
  $$TransactionSplitLinesTableTableManager get transactionSplitLines =>
      $$TransactionSplitLinesTableTableManager(
        _db.attachedDatabase,
        _db.transactionSplitLines,
      );
  $$StagedRawTransactionsTableTableManager get stagedRawTransactions =>
      $$StagedRawTransactionsTableTableManager(
        _db.attachedDatabase,
        _db.stagedRawTransactions,
      );
  $$StagedTransactionsTableTableManager get stagedTransactions =>
      $$StagedTransactionsTableTableManager(
        _db.attachedDatabase,
        _db.stagedTransactions,
      );
  $$TransactionsTableTableManager get transactions =>
      $$TransactionsTableTableManager(_db.attachedDatabase, _db.transactions);
}
