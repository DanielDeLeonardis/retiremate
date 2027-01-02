import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';
import '../domain/superannuation_models.dart';

part 'superannuation_dao.g.dart';

/// A death benefit nomination bundled with its ordered beneficiaries.
class SuperNominationWithBeneficiaries {
  const SuperNominationWithBeneficiaries({
    required this.nomination,
    required this.beneficiaries,
  });

  final SuperDeathNominationRow nomination;
  final List<SuperNominationBeneficiaryRow> beneficiaries;
}

/// Investment strategy snapshot for a single effective date (1+ category rows
/// summing to 100%).
class SuperInvestmentStrategySnapshot {
  const SuperInvestmentStrategySnapshot({
    required this.effectiveDate,
    required this.allocations,
  });

  final DateTime effectiveDate;
  final List<SuperInvestmentAllocationRow> allocations;
}

/// Complete aggregate view of a superannuation account with its linked member,
/// investment strategy history, nomination history, and chronological
/// statements.
class SuperAccountBundle {
  const SuperAccountBundle({
    required this.account,
    this.member,
    required this.strategies,
    required this.nominations,
    required this.statements,
  });

  final SuperAccountRow account;
  final MemberRow? member;

  /// Ordered newest effective date first.
  final List<SuperInvestmentStrategySnapshot> strategies;

  /// Ordered current/newest first.
  final List<SuperNominationWithBeneficiaries> nominations;

  /// Ordered chronologically ascending by [SuperStatementRow.statementDate].
  final List<SuperStatementRow> statements;

  SuperInvestmentStrategySnapshot? get currentStrategy =>
      strategies.isEmpty ? null : strategies.first;

  SuperNominationWithBeneficiaries? get currentNomination {
    for (final n in nominations) {
      if (n.nomination.isCurrent) return n;
    }
    return nominations.isEmpty ? null : nominations.first;
  }

  SuperStatementRow? get latestStatement =>
      statements.isEmpty ? null : statements.last;
}

/// Drift Data Access Object for Superannuation Tracking (`FR-SUP-01` –
/// `FR-SUP-03`).
@DriftAccessor(
  tables: [
    Members,
    SuperAccounts,
    SuperInvestmentAllocations,
    SuperDeathNominations,
    SuperNominationBeneficiaries,
    SuperStatements,
  ],
)
class SuperannuationDao extends DatabaseAccessor<AppDatabase>
    with _$SuperannuationDaoMixin {
  SuperannuationDao(super.db);

  /// Watches all superannuation accounts ordered active-first, then by name.
  Stream<List<SuperAccountRow>> watchAccounts() {
    return (select(superAccounts)
          ..orderBy([
            (t) => OrderingTerm.desc(t.isActive),
            (t) => OrderingTerm.asc(t.fundName),
            (t) => OrderingTerm.asc(t.accountName),
          ]))
        .watch();
  }

  /// Watches all investment allocations across all accounts.
  Stream<List<SuperInvestmentAllocationRow>> watchAllAllocations() {
    return (select(superInvestmentAllocations)
          ..orderBy([
            (t) => OrderingTerm.desc(t.effectiveDate),
            (t) => OrderingTerm.desc(t.allocationPct),
            (t) => OrderingTerm.asc(t.id),
          ]))
        .watch();
  }

  /// Watches all death benefit nominations.
  Stream<List<SuperDeathNominationRow>> watchAllNominations() {
    return (select(superDeathNominations)
          ..orderBy([
            (t) => OrderingTerm.desc(t.isCurrent),
            (t) => OrderingTerm.desc(t.effectiveDate),
            (t) => OrderingTerm.desc(t.id),
          ]))
        .watch();
  }

  /// Watches all nomination beneficiaries.
  Stream<List<SuperNominationBeneficiaryRow>> watchAllBeneficiaries() {
    return (select(superNominationBeneficiaries)
          ..orderBy([
            (t) => OrderingTerm.desc(t.allocationPct),
            (t) => OrderingTerm.asc(t.id),
          ]))
        .watch();
  }

  /// Watches all superannuation statements ordered chronologically ascending.
  Stream<List<SuperStatementRow>> watchAllStatements() {
    return (select(superStatements)
          ..orderBy([
            (t) => OrderingTerm.asc(t.statementDate),
            (t) => OrderingTerm.asc(t.id),
          ]))
        .watch();
  }

  /// Fetches all statements for a single [accountId] ordered chronologically.
  Future<List<SuperStatementRow>> getStatementsForAccount(int accountId) {
    return (select(superStatements)
          ..where((t) => t.accountId.equals(accountId))
          ..orderBy([
            (t) => OrderingTerm.asc(t.statementDate),
            (t) => OrderingTerm.asc(t.id),
          ]))
        .get();
  }

  /// Fetches all accounts once.
  Future<List<SuperAccountRow>> getAllAccounts() {
    return (select(superAccounts)
          ..orderBy([
            (t) => OrderingTerm.desc(t.isActive),
            (t) => OrderingTerm.asc(t.fundName),
            (t) => OrderingTerm.asc(t.accountName),
          ]))
        .get();
  }

  /// Inserts or updates a superannuation account and returns its ID.
  Future<int> saveAccount(
    SuperAccountInput input, {
    int? id,
    DateTime? now,
  }) async {
    final ts = now ?? DateTime.now();
    String? clean(String? raw) =>
        (raw == null || raw.trim().isEmpty) ? null : raw.trim();

    if (id == null) {
      return into(superAccounts).insert(
        SuperAccountsCompanion.insert(
          memberId: Value(input.memberId),
          fundName: input.fundName.trim(),
          accountName: input.accountName.trim(),
          accountNumber: Value(clean(input.accountNumber)),
          phase: Value(input.phase.name),
          taxFreeComponent: Value(input.taxFreeComponent),
          taxableComponent: Value(input.taxableComponent),
          isActive: Value(input.isActive),
          notes: Value(clean(input.notes)),
          createdAt: Value(ts),
          updatedAt: Value(ts),
        ),
      );
    }

    await (update(superAccounts)..where((t) => t.id.equals(id))).write(
      SuperAccountsCompanion(
        memberId: Value(input.memberId),
        fundName: Value(input.fundName.trim()),
        accountName: Value(input.accountName.trim()),
        accountNumber: Value(clean(input.accountNumber)),
        phase: Value(input.phase.name),
        taxFreeComponent: Value(input.taxFreeComponent),
        taxableComponent: Value(input.taxableComponent),
        isActive: Value(input.isActive),
        notes: Value(clean(input.notes)),
        updatedAt: Value(ts),
      ),
    );
    return id;
  }

  /// Deletes a superannuation account (cascading to strategies, nominations,
  /// beneficiaries, and statements).
  Future<int> deleteAccount(int accountId) {
    return (delete(superAccounts)..where((t) => t.id.equals(accountId))).go();
  }

  /// Atomically replaces the investment allocation rows for
  /// `(accountId, effectiveDate)`.
  Future<void> saveInvestmentStrategy({
    required int accountId,
    required DateTime effectiveDate,
    required List<SuperInvestmentAllocationInput> allocations,
  }) async {
    final normalisedDate = DateTime(
      effectiveDate.year,
      effectiveDate.month,
      effectiveDate.day,
    );
    final totalPct =
        allocations.fold<double>(0.0, (sum, a) => sum + a.allocationPct);
    if (allocations.isEmpty || (totalPct - 100.0).abs() > 0.01) {
      throw ArgumentError(
        'Investment allocations must sum to 100% (got ${totalPct.toStringAsFixed(2)}%).',
      );
    }

    await transaction(() async {
      await (delete(superInvestmentAllocations)
            ..where(
              (t) =>
                  t.accountId.equals(accountId) &
                  t.effectiveDate.equals(normalisedDate),
            ))
          .go();
      for (final a in allocations) {
        final notes =
            (a.notes == null || a.notes!.trim().isEmpty) ? null : a.notes!.trim();
        await into(superInvestmentAllocations).insert(
          SuperInvestmentAllocationsCompanion.insert(
            accountId: accountId,
            effectiveDate: normalisedDate,
            categoryName: a.categoryName.trim(),
            allocationPct: a.allocationPct,
            notes: Value(notes),
          ),
        );
      }
    });
  }

  /// Deletes all allocation rows for a specific `(accountId, effectiveDate)`.
  Future<int> deleteInvestmentStrategy({
    required int accountId,
    required DateTime effectiveDate,
  }) {
    final normalisedDate = DateTime(
      effectiveDate.year,
      effectiveDate.month,
      effectiveDate.day,
    );
    return (delete(superInvestmentAllocations)
          ..where(
            (t) =>
                t.accountId.equals(accountId) &
                t.effectiveDate.equals(normalisedDate),
          ))
        .go();
  }

  /// Atomically saves (inserts or updates) a death benefit nomination and its
  /// beneficiaries, marking any other nominations on the same account as
  /// non-current.
  Future<int> saveNomination(
    SuperNominationInput input, {
    int? id,
    DateTime? now,
  }) async {
    final ts = now ?? DateTime.now();
    if (input.nominationType.requiresBeneficiaries) {
      final totalPct = input.beneficiaries
          .fold<double>(0.0, (sum, b) => sum + b.allocationPct);
      if (input.beneficiaries.isEmpty || (totalPct - 100.0).abs() > 0.01) {
        throw ArgumentError(
          'Nomination beneficiary allocations must sum to 100% (got ${totalPct.toStringAsFixed(2)}%).',
        );
      }
    }

    String? clean(String? raw) =>
        (raw == null || raw.trim().isEmpty) ? null : raw.trim();

    return transaction(() async {
      await (update(superDeathNominations)
            ..where((t) => t.accountId.equals(input.accountId)))
          .write(const SuperDeathNominationsCompanion(isCurrent: Value(false)));

      final int nominationId;
      if (id == null) {
        nominationId = await into(superDeathNominations).insert(
          SuperDeathNominationsCompanion.insert(
            accountId: input.accountId,
            nominationType: input.nominationType.name,
            effectiveDate: Value(input.effectiveDate),
            expiryDate: Value(input.expiryDate),
            isCurrent: const Value(true),
            notes: Value(clean(input.notes)),
            createdAt: Value(ts),
            updatedAt: Value(ts),
          ),
        );
      } else {
        nominationId = id;
        await (update(superDeathNominations)
              ..where((t) => t.id.equals(id)))
            .write(
          SuperDeathNominationsCompanion(
            nominationType: Value(input.nominationType.name),
            effectiveDate: Value(input.effectiveDate),
            expiryDate: Value(input.expiryDate),
            isCurrent: const Value(true),
            notes: Value(clean(input.notes)),
            updatedAt: Value(ts),
          ),
        );
        await (delete(superNominationBeneficiaries)
              ..where((t) => t.nominationId.equals(id)))
            .go();
      }

      if (input.nominationType.requiresBeneficiaries) {
        for (final b in input.beneficiaries) {
          await into(superNominationBeneficiaries).insert(
            SuperNominationBeneficiariesCompanion.insert(
              nominationId: nominationId,
              beneficiaryName: b.beneficiaryName.trim(),
              relationship: b.relationship.name,
              isTaxDependant: Value(b.isTaxDependant),
              allocationPct: b.allocationPct,
            ),
          );
        }
      }

      return nominationId;
    });
  }

  /// Deletes a death benefit nomination (cascading to its beneficiaries).
  Future<int> deleteNomination(int nominationId) {
    return (delete(superDeathNominations)
          ..where((t) => t.id.equals(nominationId)))
        .go();
  }

  /// Inserts or updates a periodic superannuation statement.
  Future<int> saveStatement(
    SuperStatementInput input, {
    int? id,
    DateTime? now,
  }) async {
    final ts = now ?? DateTime.now();
    String? clean(String? raw) =>
        (raw == null || raw.trim().isEmpty) ? null : raw.trim();
    final date = DateTime(
      input.statementDate.year,
      input.statementDate.month,
      input.statementDate.day,
    );

    if (id == null) {
      return into(superStatements).insert(
        SuperStatementsCompanion.insert(
          accountId: input.accountId,
          statementDate: date,
          salaryAmount: Value(input.salaryAmount),
          openingBalance: Value(input.openingBalance),
          paymentsIn: Value(input.paymentsIn),
          employerSgIn: Value(input.employerSgIn),
          salarySacrificeIn: Value(input.salarySacrificeIn),
          personalConcessionalIn: Value(input.personalConcessionalIn),
          personalNonConcessionalIn: Value(input.personalNonConcessionalIn),
          downsizerIn: Value(input.downsizerIn),
          govCoContributionIn: Value(input.govCoContributionIn),
          paymentsOut: Value(input.paymentsOut),
          insurancePremiums: Value(input.insurancePremiums),
          fixedCosts: Value(input.fixedCosts),
          netTax: Value(input.netTax),
          investmentEarnings: Value(input.investmentEarnings),
          withdrawalBenefit: Value(input.withdrawalBenefit),
          deathBenefit: Value(input.deathBenefit),
          tpdBenefit: Value(input.tpdBenefit),
          deathInsuredAmount: Value(input.deathInsuredAmount),
          tpdInsuredAmount: Value(input.tpdInsuredAmount),
          incomeProtectionBenefit: Value(input.incomeProtectionBenefit),
          incomeProtectionNotes: Value(clean(input.incomeProtectionNotes)),
          notes: Value(clean(input.notes)),
          createdAt: Value(ts),
          updatedAt: Value(ts),
        ),
      );
    }

    await (update(superStatements)..where((t) => t.id.equals(id))).write(
      SuperStatementsCompanion(
        accountId: Value(input.accountId),
        statementDate: Value(date),
        salaryAmount: Value(input.salaryAmount),
        openingBalance: Value(input.openingBalance),
        paymentsIn: Value(input.paymentsIn),
        employerSgIn: Value(input.employerSgIn),
        salarySacrificeIn: Value(input.salarySacrificeIn),
        personalConcessionalIn: Value(input.personalConcessionalIn),
        personalNonConcessionalIn: Value(input.personalNonConcessionalIn),
        downsizerIn: Value(input.downsizerIn),
        govCoContributionIn: Value(input.govCoContributionIn),
        paymentsOut: Value(input.paymentsOut),
        insurancePremiums: Value(input.insurancePremiums),
        fixedCosts: Value(input.fixedCosts),
        netTax: Value(input.netTax),
        investmentEarnings: Value(input.investmentEarnings),
        withdrawalBenefit: Value(input.withdrawalBenefit),
        deathBenefit: Value(input.deathBenefit),
        tpdBenefit: Value(input.tpdBenefit),
        deathInsuredAmount: Value(input.deathInsuredAmount),
        tpdInsuredAmount: Value(input.tpdInsuredAmount),
        incomeProtectionBenefit: Value(input.incomeProtectionBenefit),
        incomeProtectionNotes: Value(clean(input.incomeProtectionNotes)),
        notes: Value(clean(input.notes)),
        updatedAt: Value(ts),
      ),
    );
    return id;
  }

  /// Deletes a superannuation statement row.
  Future<int> deleteStatement(int statementId) {
    return (delete(superStatements)..where((t) => t.id.equals(statementId)))
        .go();
  }
}
