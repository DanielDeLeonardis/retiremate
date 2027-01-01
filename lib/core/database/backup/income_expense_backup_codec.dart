import 'package:drift/drift.dart';

import '../app_database.dart';
import 'backup_codec.dart';

/// Backup codec for Income & Expense Tracker tables (reference data, rules,
/// staging periods, and ledger transactions).
class IncomeExpenseBackupCodec implements DomainBackupCodec {
  const IncomeExpenseBackupCodec();

  @override
  Future<void> exportTables(AppDatabase db, Map<String, Object?> target) async {
    final accounts = await db.select(db.accounts).get();
    final suppliers = await db.select(db.suppliers).get();
    final providers = await db.select(db.providers).get();
    final services = await db.select(db.services).get();
    final periods = await db.select(db.processingPeriods).get();
    final dropRules = await db.select(db.dropTransactionRules).get();
    final mappingRules = await db.select(db.transactionMappingRules).get();
    final splitRules = await db.select(db.transactionSplitRules).get();
    final splitLines = await db.select(db.transactionSplitLines).get();
    final stagedRaw = await db.select(db.stagedRawTransactions).get();
    final staged = await db.select(db.stagedTransactions).get();
    final txns = await db.select(db.transactions).get();

    target['accounts'] = [
      for (final a in accounts)
        {
          'id': a.id,
          'accountNumber': a.accountNumber,
          'accountName': a.accountName,
          'institution': a.institution,
          'accountType': a.accountType,
          'isActive': a.isActive,
          'isSystemUnknown': a.isSystemUnknown,
        },
    ];
    target['suppliers'] = [
      for (final s in suppliers)
        {
          'id': s.id,
          'name': s.name,
          'isSystemUnknown': s.isSystemUnknown,
        },
    ];
    target['providers'] = [
      for (final p in providers) {'id': p.id, 'name': p.name},
    ];
    target['services'] = [
      for (final s in services)
        {
          'id': s.id,
          'name': s.name,
          'isCash': s.isCash,
          'isInvestment': s.isInvestment,
          'isTax': s.isTax,
          'isDiscretionary': s.isDiscretionary,
          'notes': s.notes,
          'isSystemUnknown': s.isSystemUnknown,
        },
    ];
    target['processing_periods'] = [
      for (final p in periods)
        {
          'id': p.id,
          'startDate': p.startDate.toUtc().toIso8601String(),
          'endDate': p.endDate.toUtc().toIso8601String(),
          'status': p.status,
          'processedAt': p.processedAt.toUtc().toIso8601String(),
          'finalisedAt': p.finalisedAt?.toUtc().toIso8601String(),
          'eomBalancesJson': p.eomBalancesJson,
        },
    ];
    target['drop_transaction_rules'] = [
      for (final r in dropRules)
        {
          'id': r.id,
          'transactionTypePattern': r.transactionTypePattern,
          'categoryPattern': r.categoryPattern,
          'matchMode': r.matchMode,
          'isActive': r.isActive,
          'notes': r.notes,
        },
    ];
    target['transaction_mapping_rules'] = [
      for (final r in mappingRules)
        {
          'id': r.id,
          'legacyMapId': r.legacyMapId,
          'priority': r.priority,
          'accountId': r.accountId,
          'accountNumberPattern': r.accountNumberPattern,
          'transactionDetailsPattern': r.transactionDetailsPattern,
          'merchantNamePattern': r.merchantNamePattern,
          'manualReviewFlag': r.manualReviewFlag,
          'supplierId': r.supplierId,
          'providerId': r.providerId,
          'serviceId': r.serviceId,
          'defaultDescription': r.defaultDescription,
          'splitFlag': r.splitFlag,
          'isActive': r.isActive,
        },
    ];
    target['transaction_split_rules'] = [
      for (final r in splitRules)
        {
          'id': r.id,
          'mappingRuleId': r.mappingRuleId,
          'matchAmount': r.matchAmount,
          'tolerance': r.tolerance,
          'isActive': r.isActive,
        },
    ];
    target['transaction_split_lines'] = [
      for (final l in splitLines)
        {
          'id': l.id,
          'splitRuleId': l.splitRuleId,
          'lineOrder': l.lineOrder,
          'serviceId': l.serviceId,
          'supplierIdOverride': l.supplierIdOverride,
          'descriptionOverride': l.descriptionOverride,
          'manualReviewOverride': l.manualReviewOverride,
          'splitAmount': l.splitAmount,
        },
    ];
    target['staged_raw_transactions'] = [
      for (final r in stagedRaw)
        {
          'id': r.id,
          'periodId': r.periodId,
          'rawRowIndex': r.rawRowIndex,
          'transactionDate': r.transactionDate.toUtc().toIso8601String(),
          'amount': r.amount,
          'accountNumber': r.accountNumber,
          'transactionType': r.transactionType,
          'transactionDetails': r.transactionDetails,
          'balance': r.balance,
          'category': r.category,
          'merchantName': r.merchantName,
          'processedOn': r.processedOn?.toUtc().toIso8601String(),
        },
    ];
    target['staged_transactions'] = [
      for (final s in staged)
        {
          'id': s.id,
          'periodId': s.periodId,
          'rawRowIndex': s.rawRowIndex,
          'splitLineIndex': s.splitLineIndex,
          'datePaid': s.datePaid.toUtc().toIso8601String(),
          'rawAccountNumber': s.rawAccountNumber,
          'transactionType': s.transactionType,
          'transactionDetails': s.transactionDetails,
          'merchantName': s.merchantName,
          'category': s.category,
          'rawAmount': s.rawAmount,
          'balance': s.balance,
          'processedOn': s.processedOn?.toUtc().toIso8601String(),
          'accountId': s.accountId,
          'supplierId': s.supplierId,
          'providerId': s.providerId,
          'serviceId': s.serviceId,
          'mappingRuleId': s.mappingRuleId,
          'description': s.description,
          'referenceNumber': s.referenceNumber,
          'amount': s.amount,
          'isDropped': s.isDropped,
          'isUnmapped': s.isUnmapped,
          'needsManualReview': s.needsManualReview,
          'isSplitChild': s.isSplitChild,
        },
    ];
    target['transactions'] = [
      for (final t in txns)
        {
          'id': t.id,
          'periodId': t.periodId,
          'datePaid': t.datePaid.toUtc().toIso8601String(),
          'dateIssued': t.dateIssued?.toUtc().toIso8601String(),
          'dateApplied': t.dateApplied.toUtc().toIso8601String(),
          'accountId': t.accountId,
          'supplierId': t.supplierId,
          'providerId': t.providerId,
          'serviceId': t.serviceId,
          'referenceNumber': t.referenceNumber,
          'description': t.description,
          'amount': t.amount,
          'createdAt': t.createdAt.toUtc().toIso8601String(),
          'updatedAt': t.updatedAt.toUtc().toIso8601String(),
        },
    ];
  }

  @override
  void validateTables(Map<String, Object?> tables) {
    for (final key in const [
      'accounts',
      'suppliers',
      'providers',
      'services',
      'processing_periods',
      'drop_transaction_rules',
      'transaction_mapping_rules',
      'transaction_split_rules',
      'transaction_split_lines',
      'staged_raw_transactions',
      'staged_transactions',
      'transactions',
    ]) {
      BackupJsonHelpers.optionalList(tables, key);
    }
  }

  @override
  Future<void> clearTables(AppDatabase db) async {
    await db.delete(db.transactions).go();
    await db.delete(db.stagedTransactions).go();
    await db.delete(db.stagedRawTransactions).go();
    await db.delete(db.transactionSplitLines).go();
    await db.delete(db.transactionSplitRules).go();
    await db.delete(db.transactionMappingRules).go();
    await db.delete(db.dropTransactionRules).go();
    await db.delete(db.processingPeriods).go();
    await db.delete(db.services).go();
    await db.delete(db.providers).go();
    await db.delete(db.suppliers).go();
    await db.delete(db.accounts).go();
  }

  @override
  Future<void> restoreTables(
    AppDatabase db,
    Map<String, Object?> tables,
  ) async {
    for (final row in BackupJsonHelpers.optionalList(tables, 'accounts')) {
      await db.into(db.accounts).insert(
            AccountsCompanion.insert(
              id: Value(BackupJsonHelpers.requireInt(row, 'id')),
              accountNumber:
                  BackupJsonHelpers.requireString(row, 'accountNumber'),
              accountName: BackupJsonHelpers.requireString(row, 'accountName'),
              institution: Value(
                BackupJsonHelpers.optionalString(row, 'institution') ?? 'NAB',
              ),
              accountType: Value(
                BackupJsonHelpers.optionalString(row, 'accountType') ?? 'bank',
              ),
              isActive: Value(
                BackupJsonHelpers.optionalBool(row, 'isActive') ?? true,
              ),
              isSystemUnknown: Value(
                BackupJsonHelpers.optionalBool(row, 'isSystemUnknown') ?? false,
              ),
            ),
          );
    }

    for (final row in BackupJsonHelpers.optionalList(tables, 'suppliers')) {
      await db.into(db.suppliers).insert(
            SuppliersCompanion.insert(
              id: Value(BackupJsonHelpers.requireInt(row, 'id')),
              name: BackupJsonHelpers.requireString(row, 'name'),
              isSystemUnknown: Value(
                BackupJsonHelpers.optionalBool(row, 'isSystemUnknown') ?? false,
              ),
            ),
          );
    }

    for (final row in BackupJsonHelpers.optionalList(tables, 'providers')) {
      await db.into(db.providers).insert(
            ProvidersCompanion.insert(
              id: Value(BackupJsonHelpers.requireInt(row, 'id')),
              name: BackupJsonHelpers.requireString(row, 'name'),
            ),
          );
    }

    for (final row in BackupJsonHelpers.optionalList(tables, 'services')) {
      await db.into(db.services).insert(
            ServicesCompanion.insert(
              id: Value(BackupJsonHelpers.requireInt(row, 'id')),
              name: BackupJsonHelpers.requireString(row, 'name'),
              isCash: Value(
                BackupJsonHelpers.optionalBool(row, 'isCash') ?? true,
              ),
              isInvestment: Value(
                BackupJsonHelpers.optionalBool(row, 'isInvestment') ?? false,
              ),
              isTax: Value(
                BackupJsonHelpers.optionalBool(row, 'isTax') ?? false,
              ),
              isDiscretionary: Value(
                BackupJsonHelpers.optionalBool(row, 'isDiscretionary') ?? false,
              ),
              notes: Value(BackupJsonHelpers.optionalString(row, 'notes')),
              isSystemUnknown: Value(
                BackupJsonHelpers.optionalBool(row, 'isSystemUnknown') ?? false,
              ),
            ),
          );
    }

    for (final row in BackupJsonHelpers.optionalList(
      tables,
      'processing_periods',
    )) {
      final finalisedRaw = BackupJsonHelpers.optionalString(row, 'finalisedAt');
      await db.into(db.processingPeriods).insert(
            ProcessingPeriodsCompanion.insert(
              id: Value(BackupJsonHelpers.requireInt(row, 'id')),
              startDate: DateTime.parse(
                BackupJsonHelpers.requireString(row, 'startDate'),
              ),
              endDate: DateTime.parse(
                BackupJsonHelpers.requireString(row, 'endDate'),
              ),
              status: Value(
                BackupJsonHelpers.optionalString(row, 'status') ?? 'staging',
              ),
              processedAt: Value(
                DateTime.parse(
                  BackupJsonHelpers.requireString(row, 'processedAt'),
                ),
              ),
              finalisedAt: Value(
                finalisedRaw != null ? DateTime.parse(finalisedRaw) : null,
              ),
              eomBalancesJson: Value(
                BackupJsonHelpers.optionalString(row, 'eomBalancesJson'),
              ),
            ),
          );
    }

    for (final row in BackupJsonHelpers.optionalList(
      tables,
      'drop_transaction_rules',
    )) {
      await db.into(db.dropTransactionRules).insert(
            DropTransactionRulesCompanion.insert(
              id: Value(BackupJsonHelpers.requireInt(row, 'id')),
              transactionTypePattern: BackupJsonHelpers.requireString(
                row,
                'transactionTypePattern',
              ),
              categoryPattern: Value(
                BackupJsonHelpers.optionalString(row, 'categoryPattern') ?? '',
              ),
              matchMode: Value(
                BackupJsonHelpers.optionalString(row, 'matchMode') ?? 'exact',
              ),
              isActive: Value(
                BackupJsonHelpers.optionalBool(row, 'isActive') ?? true,
              ),
              notes: Value(BackupJsonHelpers.optionalString(row, 'notes')),
            ),
          );
    }

    for (final row in BackupJsonHelpers.optionalList(
      tables,
      'transaction_mapping_rules',
    )) {
      await db.into(db.transactionMappingRules).insert(
            TransactionMappingRulesCompanion.insert(
              id: Value(BackupJsonHelpers.requireInt(row, 'id')),
              legacyMapId: Value(
                BackupJsonHelpers.optionalInt(row, 'legacyMapId'),
              ),
              priority: Value(
                BackupJsonHelpers.optionalInt(row, 'priority') ?? 100,
              ),
              accountId: Value(BackupJsonHelpers.optionalInt(row, 'accountId')),
              accountNumberPattern: Value(
                BackupJsonHelpers.optionalString(row, 'accountNumberPattern'),
              ),
              transactionDetailsPattern: Value(
                BackupJsonHelpers.optionalString(
                  row,
                  'transactionDetailsPattern',
                ),
              ),
              merchantNamePattern: Value(
                BackupJsonHelpers.optionalString(row, 'merchantNamePattern'),
              ),
              manualReviewFlag: Value(
                BackupJsonHelpers.optionalBool(row, 'manualReviewFlag') ??
                    false,
              ),
              supplierId: BackupJsonHelpers.requireInt(row, 'supplierId'),
              providerId: Value(
                BackupJsonHelpers.optionalInt(row, 'providerId'),
              ),
              serviceId: BackupJsonHelpers.requireInt(row, 'serviceId'),
              defaultDescription: Value(
                BackupJsonHelpers.optionalString(row, 'defaultDescription'),
              ),
              splitFlag: Value(
                BackupJsonHelpers.optionalBool(row, 'splitFlag') ?? false,
              ),
              isActive: Value(
                BackupJsonHelpers.optionalBool(row, 'isActive') ?? true,
              ),
            ),
          );
    }

    for (final row in BackupJsonHelpers.optionalList(
      tables,
      'transaction_split_rules',
    )) {
      await db.into(db.transactionSplitRules).insert(
            TransactionSplitRulesCompanion.insert(
              id: Value(BackupJsonHelpers.requireInt(row, 'id')),
              mappingRuleId: BackupJsonHelpers.requireInt(row, 'mappingRuleId'),
              matchAmount: BackupJsonHelpers.requireDouble(row, 'matchAmount'),
              tolerance: Value(
                BackupJsonHelpers.optionalDouble(row, 'tolerance') ?? 0.01,
              ),
              isActive: Value(
                BackupJsonHelpers.optionalBool(row, 'isActive') ?? true,
              ),
            ),
          );
    }

    for (final row in BackupJsonHelpers.optionalList(
      tables,
      'transaction_split_lines',
    )) {
      await db.into(db.transactionSplitLines).insert(
            TransactionSplitLinesCompanion.insert(
              id: Value(BackupJsonHelpers.requireInt(row, 'id')),
              splitRuleId: BackupJsonHelpers.requireInt(row, 'splitRuleId'),
              lineOrder: Value(
                BackupJsonHelpers.optionalInt(row, 'lineOrder') ?? 0,
              ),
              serviceId: Value(BackupJsonHelpers.optionalInt(row, 'serviceId')),
              supplierIdOverride: Value(
                BackupJsonHelpers.optionalInt(row, 'supplierIdOverride'),
              ),
              descriptionOverride: Value(
                BackupJsonHelpers.optionalString(row, 'descriptionOverride'),
              ),
              manualReviewOverride: Value(
                BackupJsonHelpers.optionalBool(row, 'manualReviewOverride'),
              ),
              splitAmount: Value(
                BackupJsonHelpers.optionalDouble(row, 'splitAmount'),
              ),
            ),
          );
    }

    for (final row in BackupJsonHelpers.optionalList(
      tables,
      'staged_raw_transactions',
    )) {
      final processedRaw = BackupJsonHelpers.optionalString(row, 'processedOn');
      await db.into(db.stagedRawTransactions).insert(
            StagedRawTransactionsCompanion.insert(
              id: Value(BackupJsonHelpers.requireInt(row, 'id')),
              periodId: BackupJsonHelpers.requireInt(row, 'periodId'),
              rawRowIndex: BackupJsonHelpers.requireInt(row, 'rawRowIndex'),
              transactionDate: DateTime.parse(
                BackupJsonHelpers.requireString(row, 'transactionDate'),
              ),
              amount: BackupJsonHelpers.requireDouble(row, 'amount'),
              accountNumber:
                  BackupJsonHelpers.requireString(row, 'accountNumber'),
              transactionType:
                  BackupJsonHelpers.requireString(row, 'transactionType'),
              transactionDetails:
                  BackupJsonHelpers.requireString(row, 'transactionDetails'),
              balance: Value(BackupJsonHelpers.optionalDouble(row, 'balance')),
              category: Value(
                BackupJsonHelpers.optionalString(row, 'category'),
              ),
              merchantName: Value(
                BackupJsonHelpers.optionalString(row, 'merchantName'),
              ),
              processedOn: Value(
                processedRaw != null ? DateTime.parse(processedRaw) : null,
              ),
            ),
          );
    }

    for (final row in BackupJsonHelpers.optionalList(
      tables,
      'staged_transactions',
    )) {
      final processedRaw = BackupJsonHelpers.optionalString(row, 'processedOn');
      await db.into(db.stagedTransactions).insert(
            StagedTransactionsCompanion.insert(
              id: Value(BackupJsonHelpers.requireInt(row, 'id')),
              periodId: BackupJsonHelpers.requireInt(row, 'periodId'),
              rawRowIndex: BackupJsonHelpers.requireInt(row, 'rawRowIndex'),
              splitLineIndex: Value(
                BackupJsonHelpers.optionalInt(row, 'splitLineIndex') ?? 0,
              ),
              datePaid: DateTime.parse(
                BackupJsonHelpers.requireString(row, 'datePaid'),
              ),
              rawAccountNumber:
                  BackupJsonHelpers.requireString(row, 'rawAccountNumber'),
              transactionType:
                  BackupJsonHelpers.requireString(row, 'transactionType'),
              transactionDetails:
                  BackupJsonHelpers.requireString(row, 'transactionDetails'),
              merchantName: Value(
                BackupJsonHelpers.optionalString(row, 'merchantName'),
              ),
              category: Value(
                BackupJsonHelpers.optionalString(row, 'category'),
              ),
              rawAmount: BackupJsonHelpers.requireDouble(row, 'rawAmount'),
              balance: Value(BackupJsonHelpers.optionalDouble(row, 'balance')),
              processedOn: Value(
                processedRaw != null ? DateTime.parse(processedRaw) : null,
              ),
              accountId: Value(BackupJsonHelpers.optionalInt(row, 'accountId')),
              supplierId: Value(
                BackupJsonHelpers.optionalInt(row, 'supplierId'),
              ),
              providerId: Value(
                BackupJsonHelpers.optionalInt(row, 'providerId'),
              ),
              serviceId: Value(BackupJsonHelpers.optionalInt(row, 'serviceId')),
              mappingRuleId: Value(
                BackupJsonHelpers.optionalInt(row, 'mappingRuleId'),
              ),
              description: Value(
                BackupJsonHelpers.optionalString(row, 'description'),
              ),
              referenceNumber: Value(
                BackupJsonHelpers.optionalString(row, 'referenceNumber'),
              ),
              amount: BackupJsonHelpers.requireDouble(row, 'amount'),
              isDropped: Value(
                BackupJsonHelpers.optionalBool(row, 'isDropped') ?? false,
              ),
              isUnmapped: Value(
                BackupJsonHelpers.optionalBool(row, 'isUnmapped') ?? false,
              ),
              needsManualReview: Value(
                BackupJsonHelpers.optionalBool(row, 'needsManualReview') ??
                    false,
              ),
              isSplitChild: Value(
                BackupJsonHelpers.optionalBool(row, 'isSplitChild') ?? false,
              ),
            ),
          );
    }

    for (final row in BackupJsonHelpers.optionalList(tables, 'transactions')) {
      final issuedRaw = BackupJsonHelpers.optionalString(row, 'dateIssued');
      await db.into(db.transactions).insert(
            TransactionsCompanion.insert(
              id: Value(BackupJsonHelpers.requireInt(row, 'id')),
              periodId: Value(BackupJsonHelpers.optionalInt(row, 'periodId')),
              datePaid: DateTime.parse(
                BackupJsonHelpers.requireString(row, 'datePaid'),
              ),
              dateIssued: Value(
                issuedRaw != null ? DateTime.parse(issuedRaw) : null,
              ),
              dateApplied: DateTime.parse(
                BackupJsonHelpers.requireString(row, 'dateApplied'),
              ),
              accountId: BackupJsonHelpers.requireInt(row, 'accountId'),
              supplierId: BackupJsonHelpers.requireInt(row, 'supplierId'),
              providerId: Value(
                BackupJsonHelpers.optionalInt(row, 'providerId'),
              ),
              serviceId: BackupJsonHelpers.requireInt(row, 'serviceId'),
              referenceNumber: Value(
                BackupJsonHelpers.optionalString(row, 'referenceNumber'),
              ),
              description: Value(
                BackupJsonHelpers.optionalString(row, 'description'),
              ),
              amount: BackupJsonHelpers.requireDouble(row, 'amount'),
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
