import 'package:drift/drift.dart';

/// Supported account categories for Income & Expense tracking.
enum FinancialAccountType { bank, offset, creditCard, loan, savings, other }

/// Matching mode for [DropTransactionRules].
enum RuleMatchMode { exact, contains, regex }

/// Processing period lifecycle states.
enum ProcessingPeriodStatus { staging, inReview, finalised }

/// Normalised bank/credit/loan accounts (`FR-REV-01`).
@DataClassName('AccountRow')
class Accounts extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get accountNumber => text().withLength(min: 1, max: 60).unique()();
  TextColumn get accountName => text().withLength(min: 1, max: 120)();
  TextColumn get institution =>
      text().withLength(min: 1, max: 80).withDefault(const Constant('NAB'))();
  TextColumn get accountType => text()
      .withLength(min: 1, max: 30)
      .withDefault(const Constant('bank'))();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
  BoolColumn get isSystemUnknown =>
      boolean().withDefault(const Constant(false))();
}

/// Normalised merchant / supplier reference table (`FR-REV-01`).
@DataClassName('SupplierRow')
class Suppliers extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text().withLength(min: 1, max: 140).unique()();
  BoolColumn get isSystemUnknown =>
      boolean().withDefault(const Constant(false))();
}

/// Optional secondary provider reference table (`FR-REV-01`).
@DataClassName('ProviderRow')
class Providers extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text().withLength(min: 1, max: 140).unique()();
}

/// Shared services table (`FR-REV-01` & `FR-BUD-01`).
///
/// `isCash` (default `true`), `isInvestment`, `isTax`, and `isDiscretionary`
/// live strictly on [Services] (never duplicated on individual transaction
/// rows).
@DataClassName('ServiceRow')
class Services extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text().withLength(min: 1, max: 160).unique()();
  BoolColumn get isCash => boolean().withDefault(const Constant(true))();
  BoolColumn get isInvestment =>
      boolean().withDefault(const Constant(false))();
  BoolColumn get isTax => boolean().withDefault(const Constant(false))();
  BoolColumn get isDiscretionary =>
      boolean().withDefault(const Constant(false))();
  TextColumn get notes => text().nullable()();
  BoolColumn get isSystemUnknown =>
      boolean().withDefault(const Constant(false))();
}

/// Statement processing periods (`FR-REV-01` / `FR-REV-02`), replacing
/// `date_processed.csv`.
@DataClassName('ProcessingPeriodRow')
class ProcessingPeriods extends Table {
  IntColumn get id => integer().autoIncrement()();
  DateTimeColumn get startDate => dateTime()();
  DateTimeColumn get endDate => dateTime()();
  TextColumn get status => text()
      .withLength(min: 1, max: 20)
      .withDefault(const Constant('staging'))();
  DateTimeColumn get processedAt =>
      dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get finalisedAt => dateTime().nullable()();
  TextColumn get eomBalancesJson => text().nullable()();

  @override
  List<Set<Column<Object>>> get uniqueKeys => [
        {startDate, endDate},
      ];
}

/// Rules flagging internal transfers or non-financial notices for dropping
/// (`FR-REV-01`), replacing `drop_transaction_mapping.csv`.
@DataClassName('DropTransactionRuleRow')
class DropTransactionRules extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get transactionTypePattern => text().withLength(min: 1, max: 160)();
  TextColumn get categoryPattern =>
      text().withLength(min: 0, max: 160).withDefault(const Constant(''))();
  TextColumn get matchMode => text()
      .withLength(min: 1, max: 20)
      .withDefault(const Constant('exact'))();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
  TextColumn get notes => text().nullable()();
}

/// Partial-match transaction categorisation rules (`FR-REV-01`), replacing
/// `transaction_mapping.csv`.
@DataClassName('TransactionMappingRuleRow')
class TransactionMappingRules extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get legacyMapId => integer().nullable()();
  IntColumn get priority => integer().withDefault(const Constant(100))();
  IntColumn get accountId => integer().nullable().references(
        Accounts,
        #id,
        onDelete: KeyAction.setNull,
      )();
  TextColumn get accountNumberPattern => text().nullable()();
  TextColumn get transactionDetailsPattern => text().nullable()();
  TextColumn get merchantNamePattern => text().nullable()();
  BoolColumn get manualReviewFlag =>
      boolean().withDefault(const Constant(false))();
  IntColumn get supplierId => integer().references(
        Suppliers,
        #id,
        onDelete: KeyAction.restrict,
      )();
  IntColumn get providerId => integer().nullable().references(
        Providers,
        #id,
        onDelete: KeyAction.setNull,
      )();
  IntColumn get serviceId => integer().references(
        Services,
        #id,
        onDelete: KeyAction.restrict,
      )();
  TextColumn get defaultDescription => text().nullable()();
  BoolColumn get splitFlag => boolean().withDefault(const Constant(false))();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
}

/// Parent split rule matching `(mappingRuleId, matchAmount)` in canonical
/// sign convention (`Income +`, `Expenses -`), replacing
/// `transaction_split_mapping.csv`.
@DataClassName('TransactionSplitRuleRow')
class TransactionSplitRules extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get mappingRuleId => integer().references(
        TransactionMappingRules,
        #id,
        onDelete: KeyAction.cascade,
      )();
  RealColumn get matchAmount => real()();
  RealColumn get tolerance => real().withDefault(const Constant(0.01))();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
}

/// Child split lines emitted when a [TransactionSplitRuleRow] matches.
@DataClassName('TransactionSplitLineRow')
class TransactionSplitLines extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get splitRuleId => integer().references(
        TransactionSplitRules,
        #id,
        onDelete: KeyAction.cascade,
      )();
  IntColumn get lineOrder => integer().withDefault(const Constant(0))();
  IntColumn get serviceId => integer().nullable().references(
        Services,
        #id,
        onDelete: KeyAction.setNull,
      )();
  IntColumn get supplierIdOverride => integer().nullable().references(
        Suppliers,
        #id,
        onDelete: KeyAction.setNull,
      )();
  TextColumn get descriptionOverride => text().nullable()();
  BoolColumn get manualReviewOverride => boolean().nullable()();
  RealColumn get splitAmount => real().nullable()();
}

/// Untouched raw statement rows stored per staging [ProcessingPeriodRow] so
/// the 9-stage pipeline can be re-run idempotently after rule edits.
@DataClassName('StagedRawTransactionRow')
class StagedRawTransactions extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get periodId => integer().references(
        ProcessingPeriods,
        #id,
        onDelete: KeyAction.cascade,
      )();
  IntColumn get rawRowIndex => integer()();
  DateTimeColumn get transactionDate => dateTime()();
  RealColumn get amount => real()();
  TextColumn get accountNumber => text().withLength(min: 1, max: 60)();
  TextColumn get transactionType => text()();
  TextColumn get transactionDetails => text()();
  RealColumn get balance => real().nullable()();
  TextColumn get category => text().nullable()();
  TextColumn get merchantName => text().nullable()();
  DateTimeColumn get processedOn => dateTime().nullable()();
}

/// Staged output of the 9-stage bank statement processing pipeline awaiting
/// user review and commit (`FR-REV-02` / `FR-REV-03`).
@DataClassName('StagedTransactionRow')
class StagedTransactions extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get periodId => integer().references(
        ProcessingPeriods,
        #id,
        onDelete: KeyAction.cascade,
      )();
  IntColumn get rawRowIndex => integer()();
  IntColumn get splitLineIndex => integer().withDefault(const Constant(0))();
  DateTimeColumn get datePaid => dateTime()();
  TextColumn get rawAccountNumber => text().withLength(min: 1, max: 60)();
  TextColumn get transactionType => text()();
  TextColumn get transactionDetails => text()();
  TextColumn get merchantName => text().nullable()();
  TextColumn get category => text().nullable()();
  RealColumn get rawAmount => real()();
  RealColumn get balance => real().nullable()();
  DateTimeColumn get processedOn => dateTime().nullable()();
  IntColumn get accountId => integer().nullable().references(
        Accounts,
        #id,
        onDelete: KeyAction.setNull,
      )();
  IntColumn get supplierId => integer().nullable().references(
        Suppliers,
        #id,
        onDelete: KeyAction.setNull,
      )();
  IntColumn get providerId => integer().nullable().references(
        Providers,
        #id,
        onDelete: KeyAction.setNull,
      )();
  IntColumn get serviceId => integer().nullable().references(
        Services,
        #id,
        onDelete: KeyAction.setNull,
      )();
  IntColumn get mappingRuleId => integer().nullable().references(
        TransactionMappingRules,
        #id,
        onDelete: KeyAction.setNull,
      )();
  TextColumn get description => text().nullable()();
  TextColumn get referenceNumber => text().nullable()();
  RealColumn get amount => real()();
  BoolColumn get isDropped => boolean().withDefault(const Constant(false))();
  BoolColumn get isUnmapped => boolean().withDefault(const Constant(false))();
  BoolColumn get needsManualReview =>
      boolean().withDefault(const Constant(false))();
  BoolColumn get isSplitChild => boolean().withDefault(const Constant(false))();
}

/// Finalised canonical transaction ledger (`FR-REV-04`).
///
/// Follows RetireMate's canonical sign convention: Income (+) / Expenses (-).
@DataClassName('TransactionRow')
class Transactions extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get periodId => integer().nullable().references(
        ProcessingPeriods,
        #id,
        onDelete: KeyAction.setNull,
      )();
  DateTimeColumn get datePaid => dateTime()();
  DateTimeColumn get dateIssued => dateTime().nullable()();
  DateTimeColumn get dateApplied => dateTime()();
  IntColumn get accountId => integer().references(
        Accounts,
        #id,
        onDelete: KeyAction.restrict,
      )();
  IntColumn get supplierId => integer().references(
        Suppliers,
        #id,
        onDelete: KeyAction.restrict,
      )();
  IntColumn get providerId => integer().nullable().references(
        Providers,
        #id,
        onDelete: KeyAction.setNull,
      )();
  IntColumn get serviceId => integer().references(
        Services,
        #id,
        onDelete: KeyAction.restrict,
      )();
  TextColumn get referenceNumber => text().nullable()();
  TextColumn get description => text().nullable()();
  RealColumn get amount => real()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
}
