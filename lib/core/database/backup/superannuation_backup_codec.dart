import 'package:drift/drift.dart';

import '../app_database.dart';
import 'backup_codec.dart';

/// Backup codec for Superannuation Tracker tables (`super_accounts`,
/// `super_investment_allocations`, `super_death_nominations`,
/// `super_nomination_beneficiaries`, `super_statements`).
class SuperannuationBackupCodec implements DomainBackupCodec {
  const SuperannuationBackupCodec();

  @override
  Future<void> exportTables(AppDatabase db, Map<String, Object?> target) async {
    final accounts = await db.select(db.superAccounts).get();
    final allocations = await db.select(db.superInvestmentAllocations).get();
    final nominations = await db.select(db.superDeathNominations).get();
    final beneficiaries =
        await db.select(db.superNominationBeneficiaries).get();
    final statements = await db.select(db.superStatements).get();

    target['super_accounts'] = [
      for (final a in accounts)
        {
          'id': a.id,
          'memberId': a.memberId,
          'fundName': a.fundName,
          'accountName': a.accountName,
          'accountNumber': a.accountNumber,
          'phase': a.phase,
          'taxFreeComponent': a.taxFreeComponent,
          'taxableComponent': a.taxableComponent,
          'isActive': a.isActive,
          'notes': a.notes,
          'createdAt': a.createdAt.toUtc().toIso8601String(),
          'updatedAt': a.updatedAt.toUtc().toIso8601String(),
        },
    ];
    target['super_investment_allocations'] = [
      for (final r in allocations)
        {
          'id': r.id,
          'accountId': r.accountId,
          'effectiveDate': r.effectiveDate.toUtc().toIso8601String(),
          'categoryName': r.categoryName,
          'allocationPct': r.allocationPct,
          'notes': r.notes,
        },
    ];
    target['super_death_nominations'] = [
      for (final n in nominations)
        {
          'id': n.id,
          'accountId': n.accountId,
          'nominationType': n.nominationType,
          'effectiveDate': n.effectiveDate?.toUtc().toIso8601String(),
          'expiryDate': n.expiryDate?.toUtc().toIso8601String(),
          'isCurrent': n.isCurrent,
          'notes': n.notes,
          'createdAt': n.createdAt.toUtc().toIso8601String(),
          'updatedAt': n.updatedAt.toUtc().toIso8601String(),
        },
    ];
    target['super_nomination_beneficiaries'] = [
      for (final b in beneficiaries)
        {
          'id': b.id,
          'nominationId': b.nominationId,
          'beneficiaryName': b.beneficiaryName,
          'relationship': b.relationship,
          'isTaxDependant': b.isTaxDependant,
          'allocationPct': b.allocationPct,
        },
    ];
    target['super_statements'] = [
      for (final s in statements)
        {
          'id': s.id,
          'accountId': s.accountId,
          'statementDate': s.statementDate.toUtc().toIso8601String(),
          'salaryAmount': s.salaryAmount,
          'openingBalance': s.openingBalance,
          'paymentsIn': s.paymentsIn,
          'employerSgIn': s.employerSgIn,
          'salarySacrificeIn': s.salarySacrificeIn,
          'personalConcessionalIn': s.personalConcessionalIn,
          'personalNonConcessionalIn': s.personalNonConcessionalIn,
          'downsizerIn': s.downsizerIn,
          'govCoContributionIn': s.govCoContributionIn,
          'paymentsOut': s.paymentsOut,
          'insurancePremiums': s.insurancePremiums,
          'fixedCosts': s.fixedCosts,
          'netTax': s.netTax,
          'investmentEarnings': s.investmentEarnings,
          'withdrawalBenefit': s.withdrawalBenefit,
          'deathBenefit': s.deathBenefit,
          'tpdBenefit': s.tpdBenefit,
          'deathInsuredAmount': s.deathInsuredAmount,
          'tpdInsuredAmount': s.tpdInsuredAmount,
          'incomeProtectionBenefit': s.incomeProtectionBenefit,
          'incomeProtectionNotes': s.incomeProtectionNotes,
          'notes': s.notes,
          'createdAt': s.createdAt.toUtc().toIso8601String(),
          'updatedAt': s.updatedAt.toUtc().toIso8601String(),
        },
    ];
  }

  @override
  void validateTables(Map<String, Object?> tables) {
    for (final key in const [
      'super_accounts',
      'super_investment_allocations',
      'super_death_nominations',
      'super_nomination_beneficiaries',
      'super_statements',
    ]) {
      BackupJsonHelpers.optionalList(tables, key);
    }
  }

  @override
  Future<void> clearTables(AppDatabase db) async {
    await db.delete(db.superStatements).go();
    await db.delete(db.superNominationBeneficiaries).go();
    await db.delete(db.superDeathNominations).go();
    await db.delete(db.superInvestmentAllocations).go();
    await db.delete(db.superAccounts).go();
  }

  @override
  Future<void> restoreTables(
    AppDatabase db,
    Map<String, Object?> tables,
  ) async {
    for (final row in BackupJsonHelpers.optionalList(
      tables,
      'super_accounts',
    )) {
      await db.into(db.superAccounts).insert(
            SuperAccountsCompanion.insert(
              id: Value(BackupJsonHelpers.requireInt(row, 'id')),
              memberId: Value(BackupJsonHelpers.optionalInt(row, 'memberId')),
              fundName: BackupJsonHelpers.requireString(row, 'fundName'),
              accountName: BackupJsonHelpers.requireString(row, 'accountName'),
              accountNumber: Value(
                BackupJsonHelpers.optionalString(row, 'accountNumber'),
              ),
              phase: Value(
                BackupJsonHelpers.optionalString(row, 'phase') ??
                    'accumulation',
              ),
              taxFreeComponent: Value(
                BackupJsonHelpers.optionalDouble(row, 'taxFreeComponent'),
              ),
              taxableComponent: Value(
                BackupJsonHelpers.optionalDouble(row, 'taxableComponent'),
              ),
              isActive: Value(
                BackupJsonHelpers.optionalBool(row, 'isActive') ?? true,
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
      'super_investment_allocations',
    )) {
      await db.into(db.superInvestmentAllocations).insert(
            SuperInvestmentAllocationsCompanion.insert(
              id: Value(BackupJsonHelpers.requireInt(row, 'id')),
              accountId: BackupJsonHelpers.requireInt(row, 'accountId'),
              effectiveDate: DateTime.parse(
                BackupJsonHelpers.requireString(row, 'effectiveDate'),
              ),
              categoryName:
                  BackupJsonHelpers.requireString(row, 'categoryName'),
              allocationPct:
                  BackupJsonHelpers.requireDouble(row, 'allocationPct'),
              notes: Value(BackupJsonHelpers.optionalString(row, 'notes')),
            ),
          );
    }

    for (final row in BackupJsonHelpers.optionalList(
      tables,
      'super_death_nominations',
    )) {
      final effRaw = BackupJsonHelpers.optionalString(row, 'effectiveDate');
      final expRaw = BackupJsonHelpers.optionalString(row, 'expiryDate');
      await db.into(db.superDeathNominations).insert(
            SuperDeathNominationsCompanion.insert(
              id: Value(BackupJsonHelpers.requireInt(row, 'id')),
              accountId: BackupJsonHelpers.requireInt(row, 'accountId'),
              nominationType:
                  BackupJsonHelpers.requireString(row, 'nominationType'),
              effectiveDate: Value(effRaw != null ? DateTime.parse(effRaw) : null),
              expiryDate: Value(expRaw != null ? DateTime.parse(expRaw) : null),
              isCurrent: Value(
                BackupJsonHelpers.optionalBool(row, 'isCurrent') ?? true,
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
      'super_nomination_beneficiaries',
    )) {
      await db.into(db.superNominationBeneficiaries).insert(
            SuperNominationBeneficiariesCompanion.insert(
              id: Value(BackupJsonHelpers.requireInt(row, 'id')),
              nominationId: BackupJsonHelpers.requireInt(row, 'nominationId'),
              beneficiaryName:
                  BackupJsonHelpers.requireString(row, 'beneficiaryName'),
              relationship:
                  BackupJsonHelpers.requireString(row, 'relationship'),
              isTaxDependant: Value(
                BackupJsonHelpers.optionalBool(row, 'isTaxDependant') ?? true,
              ),
              allocationPct:
                  BackupJsonHelpers.requireDouble(row, 'allocationPct'),
            ),
          );
    }

    for (final row in BackupJsonHelpers.optionalList(
      tables,
      'super_statements',
    )) {
      await db.into(db.superStatements).insert(
            SuperStatementsCompanion.insert(
              id: Value(BackupJsonHelpers.requireInt(row, 'id')),
              accountId: BackupJsonHelpers.requireInt(row, 'accountId'),
              statementDate: DateTime.parse(
                BackupJsonHelpers.requireString(row, 'statementDate'),
              ),
              salaryAmount: Value(
                BackupJsonHelpers.optionalDouble(row, 'salaryAmount'),
              ),
              openingBalance: Value(
                BackupJsonHelpers.optionalDouble(row, 'openingBalance') ?? 0.0,
              ),
              paymentsIn: Value(
                BackupJsonHelpers.optionalDouble(row, 'paymentsIn') ?? 0.0,
              ),
              employerSgIn: Value(
                BackupJsonHelpers.optionalDouble(row, 'employerSgIn'),
              ),
              salarySacrificeIn: Value(
                BackupJsonHelpers.optionalDouble(row, 'salarySacrificeIn'),
              ),
              personalConcessionalIn: Value(
                BackupJsonHelpers.optionalDouble(row, 'personalConcessionalIn'),
              ),
              personalNonConcessionalIn: Value(
                BackupJsonHelpers.optionalDouble(
                  row,
                  'personalNonConcessionalIn',
                ),
              ),
              downsizerIn: Value(
                BackupJsonHelpers.optionalDouble(row, 'downsizerIn'),
              ),
              govCoContributionIn: Value(
                BackupJsonHelpers.optionalDouble(row, 'govCoContributionIn'),
              ),
              paymentsOut: Value(
                BackupJsonHelpers.optionalDouble(row, 'paymentsOut') ?? 0.0,
              ),
              insurancePremiums: Value(
                BackupJsonHelpers.optionalDouble(row, 'insurancePremiums') ??
                    0.0,
              ),
              fixedCosts: Value(
                BackupJsonHelpers.optionalDouble(row, 'fixedCosts') ?? 0.0,
              ),
              netTax: Value(
                BackupJsonHelpers.optionalDouble(row, 'netTax') ?? 0.0,
              ),
              investmentEarnings: Value(
                BackupJsonHelpers.optionalDouble(row, 'investmentEarnings') ??
                    0.0,
              ),
              withdrawalBenefit: Value(
                BackupJsonHelpers.optionalDouble(row, 'withdrawalBenefit'),
              ),
              deathBenefit: Value(
                BackupJsonHelpers.optionalDouble(row, 'deathBenefit'),
              ),
              tpdBenefit: Value(
                BackupJsonHelpers.optionalDouble(row, 'tpdBenefit'),
              ),
              deathInsuredAmount: Value(
                BackupJsonHelpers.optionalDouble(row, 'deathInsuredAmount'),
              ),
              tpdInsuredAmount: Value(
                BackupJsonHelpers.optionalDouble(row, 'tpdInsuredAmount'),
              ),
              incomeProtectionBenefit: Value(
                BackupJsonHelpers.optionalDouble(
                  row,
                  'incomeProtectionBenefit',
                ),
              ),
              incomeProtectionNotes: Value(
                BackupJsonHelpers.optionalString(row, 'incomeProtectionNotes'),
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
  }
}
