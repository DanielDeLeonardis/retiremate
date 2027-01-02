import 'package:drift/drift.dart';

import 'core_tables.dart';

/// Normalised superannuation account master records (`FR-SUP-01`).
@DataClassName('SuperAccountRow')
class SuperAccounts extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get memberId => integer()
      .nullable()
      .references(Members, #id, onDelete: KeyAction.setNull)();
  TextColumn get fundName => text()();
  TextColumn get accountName => text()();
  TextColumn get accountNumber => text().nullable()();

  /// Account phase: `accumulation`, `ttr`, or `pension`.
  TextColumn get phase => text().withDefault(const Constant('accumulation'))();

  /// Optional tax-free component balance (AUD) feeding Death Tax modelling.
  RealColumn get taxFreeComponent => real().nullable()();

  /// Optional taxable component balance (AUD) feeding Death Tax modelling.
  RealColumn get taxableComponent => real().nullable()();

  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
  TextColumn get notes => text().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
}

/// Historical investment category / option allocation rows per account &
/// effective date (`FR-SUP-01`). Rows sharing `(accountId, effectiveDate)`
/// represent a strategy snapshot whose `allocationPct` sums to `100.0%`.
@DataClassName('SuperInvestmentAllocationRow')
class SuperInvestmentAllocations extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get accountId => integer().references(
        SuperAccounts,
        #id,
        onDelete: KeyAction.cascade,
      )();
  DateTimeColumn get effectiveDate => dateTime()();
  TextColumn get categoryName => text()();
  RealColumn get allocationPct => real()();
  TextColumn get notes => text().nullable()();
}

/// Binding / non-binding / reversionary death benefit nominations linked to a
/// superannuation account (`FR-SUP-01`).
@DataClassName('SuperDeathNominationRow')
class SuperDeathNominations extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get accountId => integer().references(
        SuperAccounts,
        #id,
        onDelete: KeyAction.cascade,
      )();

  /// `bindingLapsing`, `bindingNonLapsing`, `nonBinding`,
  /// `reversionaryPension`, or `none`.
  TextColumn get nominationType => text()();
  DateTimeColumn get effectiveDate => dateTime().nullable()();
  DateTimeColumn get expiryDate => dateTime().nullable()();
  BoolColumn get isCurrent => boolean().withDefault(const Constant(true))();
  TextColumn get notes => text().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
}

/// Individual beneficiaries nominated under a [SuperDeathNominations] record
/// (`FR-SUP-01`). Active beneficiary `allocationPct` values sum to `100.0%`.
@DataClassName('SuperNominationBeneficiaryRow')
class SuperNominationBeneficiaries extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get nominationId => integer().references(
        SuperDeathNominations,
        #id,
        onDelete: KeyAction.cascade,
      )();
  TextColumn get beneficiaryName => text()();

  /// `spouse`, `child`, `financialDependant`, `interdependency`, or
  /// `legalPersonalRepresentative`.
  TextColumn get relationship => text()();
  BoolColumn get isTaxDependant =>
      boolean().withDefault(const Constant(true))();
  RealColumn get allocationPct => real()();
}

/// Periodic superannuation statement inputs mapped from
/// `Superannuation Statement Summary.xlsx` (`Detail` worksheet) plus optional
/// Australian contribution-type breakdown fields (`FR-SUP-02`).
///
/// Sign convention:
/// - `openingBalance`, `paymentsIn`, `withdrawalBenefit`, `deathBenefit`,
///   `tpdBenefit`, `deathInsuredAmount`, `tpdInsuredAmount`,
///   `incomeProtectionBenefit`, `salaryAmount` are positive (`>= 0`).
/// - `paymentsOut`, `insurancePremiums`, `fixedCosts` are negative outflows
///   (`<= 0`).
/// - `netTax` and `investmentEarnings` are signed (`+` refund/gain, `-` tax/loss).
@DataClassName('SuperStatementRow')
class SuperStatements extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get accountId => integer().references(
        SuperAccounts,
        #id,
        onDelete: KeyAction.cascade,
      )();
  DateTimeColumn get statementDate => dateTime()();
  RealColumn get salaryAmount => real().nullable()();
  RealColumn get openingBalance => real().withDefault(const Constant(0.0))();
  RealColumn get paymentsIn => real().withDefault(const Constant(0.0))();
  RealColumn get employerSgIn => real().nullable()();
  RealColumn get salarySacrificeIn => real().nullable()();
  RealColumn get personalConcessionalIn => real().nullable()();
  RealColumn get personalNonConcessionalIn => real().nullable()();
  RealColumn get downsizerIn => real().nullable()();
  RealColumn get govCoContributionIn => real().nullable()();
  RealColumn get paymentsOut => real().withDefault(const Constant(0.0))();
  RealColumn get insurancePremiums => real().withDefault(const Constant(0.0))();
  RealColumn get fixedCosts => real().withDefault(const Constant(0.0))();
  RealColumn get netTax => real().withDefault(const Constant(0.0))();
  RealColumn get investmentEarnings =>
      real().withDefault(const Constant(0.0))();
  RealColumn get withdrawalBenefit => real().nullable()();
  RealColumn get deathBenefit => real().nullable()();
  RealColumn get tpdBenefit => real().nullable()();
  RealColumn get deathInsuredAmount => real().nullable()();
  RealColumn get tpdInsuredAmount => real().nullable()();
  RealColumn get incomeProtectionBenefit => real().nullable()();
  TextColumn get incomeProtectionNotes => text().nullable()();
  TextColumn get notes => text().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
}
