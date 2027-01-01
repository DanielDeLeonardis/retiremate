import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';

part 'income_expense_dao.g.dart';

/// Exception thrown when attempting to delete a reference entity (Service,
/// Account, Supplier, or Provider) that still has transactions linked to it.
class ReferenceInUseException implements Exception {
  const ReferenceInUseException(this.message);

  final String message;

  @override
  String toString() => 'ReferenceInUseException: $message';
}

/// Summary returned after merging one or more reference records into a target.
class MergeReferenceResult {
  const MergeReferenceResult({
    required this.mergedSourceCount,
    required this.updatedTransactionsCount,
  });

  final int mergedSourceCount;
  final int updatedTransactionsCount;
}

/// Reserved names for seeded `"Unknown"` fallback reference records (`FR-REV-05`).
abstract final class UnknownReferenceNames {
  static const String accountNumber = 'UNKNOWN';
  static const String accountName = 'Unknown';
  static const String supplierName = 'Unknown';
  static const String serviceName = 'Unknown';
}

/// Denormalised view joining a [TransactionRow] with its 3NF reference rows.
class TransactionDetail {
  const TransactionDetail({
    required this.transaction,
    required this.account,
    required this.supplier,
    required this.service,
    this.provider,
  });

  final TransactionRow transaction;
  final AccountRow account;
  final SupplierRow supplier;
  final ServiceRow service;
  final ProviderRow? provider;

  DateTime get dateApplied => transaction.dateApplied;

  /// `YYYYMM` string derived from [dateApplied].
  String get yearMonth {
    final d = transaction.dateApplied;
    return '${d.year.toString().padLeft(4, '0')}'
        '${d.month.toString().padLeft(2, '0')}';
  }

  /// Australian Financial Year ending calendar year (`1 Jul YYYY-1 – 30 Jun YYYY`).
  int get taxYearEnd =>
      dateApplied.month >= 7 ? dateApplied.year + 1 : dateApplied.year;

  /// Label formatted per Australian convention (`30 June YYYY`).
  String get taxYearLabel => '30 June $taxYearEnd';
}

/// Joined view of a [TransactionSplitRuleRow] and its ordered child lines.
class SplitRuleWithLines {
  const SplitRuleWithLines({
    required this.rule,
    required this.lines,
  });

  final TransactionSplitRuleRow rule;
  final List<TransactionSplitLineRow> lines;
}

/// Drift DAO encapsulating all 3NF CRUD, staging, bulk reassignment, and
/// period-copy operations for the Income & Expense Tracker.
@DriftAccessor(
  tables: [
    Accounts,
    Suppliers,
    Providers,
    Services,
    ProcessingPeriods,
    DropTransactionRules,
    TransactionMappingRules,
    TransactionSplitRules,
    TransactionSplitLines,
    StagedRawTransactions,
    StagedTransactions,
    Transactions,
  ],
)
class IncomeExpenseDao extends DatabaseAccessor<AppDatabase>
    with _$IncomeExpenseDaoMixin {
  IncomeExpenseDao(super.db);

  // ---------------------------------------------------------------------------
  // System "Unknown" Reference Seeding
  // ---------------------------------------------------------------------------

  /// Idempotently seeds fallback `"Unknown"` records in `accounts`,
  /// `suppliers`, and `services`, returning their surrogate IDs.
  Future<({int accountId, int supplierId, int serviceId})>
      ensureUnknownReferences() async {
    final account = await getOrCreateAccount(
      accountNumber: UnknownReferenceNames.accountNumber,
      accountName: UnknownReferenceNames.accountName,
      institution: 'Unknown',
      accountType: FinancialAccountType.other,
      isSystemUnknown: true,
    );
    final supplier = await getOrCreateSupplier(
      UnknownReferenceNames.supplierName,
      isSystemUnknown: true,
    );
    final service = await getOrCreateService(
      name: UnknownReferenceNames.serviceName,
      isSystemUnknown: true,
    );
    return (
      accountId: account.id,
      supplierId: supplier.id,
      serviceId: service.id,
    );
  }

  // ---------------------------------------------------------------------------
  // Accounts CRUD
  // ---------------------------------------------------------------------------

  Stream<List<AccountRow>> watchAccounts() {
    return (select(accounts)
          ..orderBy([
            (t) => OrderingTerm.asc(t.isSystemUnknown),
            (t) => OrderingTerm.asc(t.accountName),
          ]))
        .watch();
  }

  Future<List<AccountRow>> getAllAccounts() {
    return (select(accounts)
          ..orderBy([
            (t) => OrderingTerm.asc(t.isSystemUnknown),
            (t) => OrderingTerm.asc(t.accountName),
          ]))
        .get();
  }

  Future<AccountRow> getOrCreateAccount({
    required String accountNumber,
    required String accountName,
    String institution = 'NAB',
    FinancialAccountType accountType = FinancialAccountType.bank,
    bool isSystemUnknown = false,
  }) async {
    final trimmedNum = accountNumber.trim();
    final trimmedName = accountName.trim();
    final existing = await (select(accounts)
          ..where((t) => t.accountNumber.equals(trimmedNum)))
        .getSingleOrNull();
    if (existing != null) {
      return existing;
    }
    final id = await into(accounts).insert(
      AccountsCompanion.insert(
        accountNumber: trimmedNum,
        accountName: trimmedName.isEmpty ? trimmedNum : trimmedName,
        institution: Value(institution.trim()),
        accountType: Value(accountType.name),
        isSystemUnknown: Value(isSystemUnknown),
      ),
    );
    return (select(accounts)..where((t) => t.id.equals(id))).getSingle();
  }

  Future<int> saveAccount({
    int? id,
    required String accountNumber,
    required String accountName,
    String institution = 'NAB',
    FinancialAccountType accountType = FinancialAccountType.bank,
    bool isActive = true,
  }) async {
    if (id == null) {
      return into(accounts).insert(
        AccountsCompanion.insert(
          accountNumber: accountNumber.trim(),
          accountName: accountName.trim(),
          institution: Value(institution.trim()),
          accountType: Value(accountType.name),
          isActive: Value(isActive),
        ),
      );
    }
    await (update(accounts)..where((t) => t.id.equals(id))).write(
      AccountsCompanion(
        accountNumber: Value(accountNumber.trim()),
        accountName: Value(accountName.trim()),
        institution: Value(institution.trim()),
        accountType: Value(accountType.name),
        isActive: Value(isActive),
      ),
    );
    return id;
  }

  Future<int> setAccountActive(int id, {required bool isActive}) {
    return (update(accounts)..where((t) => t.id.equals(id))).write(
      AccountsCompanion(isActive: Value(isActive)),
    );
  }

  Future<int> deleteAccount(int id) async {
    final linked = await (select(transactions)
          ..where((t) => t.accountId.equals(id)))
        .get();
    if (linked.isNotEmpty) {
      throw ReferenceInUseException(
        'Cannot delete account $id while ${linked.length} transactions exist.',
      );
    }
    return (delete(accounts)..where((t) => t.id.equals(id))).go();
  }

  /// Atomically merges one or more [sourceIds] into [targetId], reassigning
  /// all finalised transactions, staged transactions, and mapping rules before
  /// deleting the merged source accounts.
  Future<MergeReferenceResult> mergeAccounts({
    required List<int> sourceIds,
    required int targetId,
    DateTime? now,
  }) async {
    final cleanSources = {
      for (final id in sourceIds)
        if (id != targetId) id,
    }.toList();
    if (cleanSources.isEmpty) {
      return const MergeReferenceResult(
        mergedSourceCount: 0,
        updatedTransactionsCount: 0,
      );
    }
    final ts = now ?? DateTime.now();
    return transaction(() async {
      final target = await (select(accounts)
            ..where((t) => t.id.equals(targetId)))
          .getSingleOrNull();
      if (target == null) {
        throw ArgumentError('Target account $targetId not found.');
      }
      final deletableSources = await (select(accounts)
            ..where(
              (t) =>
                  t.id.isIn(cleanSources) & t.isSystemUnknown.equals(false),
            ))
          .get();
      final idsToMerge = [for (final s in deletableSources) s.id];
      if (idsToMerge.isEmpty) {
        return const MergeReferenceResult(
          mergedSourceCount: 0,
          updatedTransactionsCount: 0,
        );
      }

      final updatedTxns = await (update(transactions)
            ..where((t) => t.accountId.isIn(idsToMerge)))
          .write(
        TransactionsCompanion(
          accountId: Value(targetId),
          updatedAt: Value(ts),
        ),
      );
      await (update(stagedTransactions)
            ..where((t) => t.accountId.isIn(idsToMerge)))
          .write(StagedTransactionsCompanion(accountId: Value(targetId)));
      await (update(transactionMappingRules)
            ..where((t) => t.accountId.isIn(idsToMerge)))
          .write(TransactionMappingRulesCompanion(accountId: Value(targetId)));

      final deleted =
          await (delete(accounts)..where((t) => t.id.isIn(idsToMerge))).go();
      return MergeReferenceResult(
        mergedSourceCount: deleted,
        updatedTransactionsCount: updatedTxns,
      );
    });
  }

  // ---------------------------------------------------------------------------
  // Suppliers CRUD
  // ---------------------------------------------------------------------------

  Stream<List<SupplierRow>> watchSuppliers() {
    return (select(suppliers)
          ..orderBy([
            (t) => OrderingTerm.asc(t.isSystemUnknown),
            (t) => OrderingTerm.asc(t.name),
          ]))
        .watch();
  }

  Future<List<SupplierRow>> getAllSuppliers() {
    return (select(suppliers)
          ..orderBy([
            (t) => OrderingTerm.asc(t.isSystemUnknown),
            (t) => OrderingTerm.asc(t.name),
          ]))
        .get();
  }

  Future<SupplierRow> getOrCreateSupplier(
    String name, {
    bool isSystemUnknown = false,
  }) async {
    final trimmed = name.trim();
    final existing = await (select(suppliers)
          ..where((t) => t.name.lower().equals(trimmed.toLowerCase())))
        .getSingleOrNull();
    if (existing != null) {
      return existing;
    }
    final id = await into(suppliers).insert(
      SuppliersCompanion.insert(
        name: trimmed,
        isSystemUnknown: Value(isSystemUnknown),
      ),
    );
    return (select(suppliers)..where((t) => t.id.equals(id))).getSingle();
  }

  Future<int> saveSupplier({int? id, required String name}) async {
    if (id == null) {
      return into(suppliers).insert(SuppliersCompanion.insert(name: name.trim()));
    }
    await (update(suppliers)..where((t) => t.id.equals(id))).write(
      SuppliersCompanion(name: Value(name.trim())),
    );
    return id;
  }

  Future<int> deleteSupplier(int id) async {
    final linked = await (select(transactions)
          ..where((t) => t.supplierId.equals(id)))
        .get();
    if (linked.isNotEmpty) {
      throw ReferenceInUseException(
        'Cannot delete supplier $id while ${linked.length} transactions exist.',
      );
    }
    return (delete(suppliers)..where((t) => t.id.equals(id))).go();
  }

  /// Atomically merges one or more [sourceIds] into [targetId], reassigning
  /// all finalised transactions, staged transactions, mapping rules, and split
  /// line overrides before deleting the merged source suppliers.
  Future<MergeReferenceResult> mergeSuppliers({
    required List<int> sourceIds,
    required int targetId,
    DateTime? now,
  }) async {
    final cleanSources = {
      for (final id in sourceIds)
        if (id != targetId) id,
    }.toList();
    if (cleanSources.isEmpty) {
      return const MergeReferenceResult(
        mergedSourceCount: 0,
        updatedTransactionsCount: 0,
      );
    }
    final ts = now ?? DateTime.now();
    return transaction(() async {
      final target = await (select(suppliers)
            ..where((t) => t.id.equals(targetId)))
          .getSingleOrNull();
      if (target == null) {
        throw ArgumentError('Target supplier $targetId not found.');
      }
      final deletableSources = await (select(suppliers)
            ..where(
              (t) =>
                  t.id.isIn(cleanSources) & t.isSystemUnknown.equals(false),
            ))
          .get();
      final idsToMerge = [for (final s in deletableSources) s.id];
      if (idsToMerge.isEmpty) {
        return const MergeReferenceResult(
          mergedSourceCount: 0,
          updatedTransactionsCount: 0,
        );
      }

      final updatedTxns = await (update(transactions)
            ..where((t) => t.supplierId.isIn(idsToMerge)))
          .write(
        TransactionsCompanion(
          supplierId: Value(targetId),
          updatedAt: Value(ts),
        ),
      );
      await (update(stagedTransactions)
            ..where((t) => t.supplierId.isIn(idsToMerge)))
          .write(StagedTransactionsCompanion(supplierId: Value(targetId)));
      await (update(transactionMappingRules)
            ..where((t) => t.supplierId.isIn(idsToMerge)))
          .write(TransactionMappingRulesCompanion(supplierId: Value(targetId)));
      await (update(transactionSplitLines)
            ..where((t) => t.supplierIdOverride.isIn(idsToMerge)))
          .write(
        TransactionSplitLinesCompanion(supplierIdOverride: Value(targetId)),
      );

      final deleted =
          await (delete(suppliers)..where((t) => t.id.isIn(idsToMerge))).go();
      return MergeReferenceResult(
        mergedSourceCount: deleted,
        updatedTransactionsCount: updatedTxns,
      );
    });
  }

  // ---------------------------------------------------------------------------
  // Providers CRUD
  // ---------------------------------------------------------------------------

  Stream<List<ProviderRow>> watchProviders() {
    return (select(providers)..orderBy([(t) => OrderingTerm.asc(t.name)]))
        .watch();
  }

  Future<List<ProviderRow>> getAllProviders() {
    return (select(providers)..orderBy([(t) => OrderingTerm.asc(t.name)])).get();
  }

  Future<ProviderRow> getOrCreateProvider(String name) async {
    final trimmed = name.trim();
    final existing = await (select(providers)
          ..where((t) => t.name.lower().equals(trimmed.toLowerCase())))
        .getSingleOrNull();
    if (existing != null) {
      return existing;
    }
    final id = await into(providers).insert(
      ProvidersCompanion.insert(name: trimmed),
    );
    return (select(providers)..where((t) => t.id.equals(id))).getSingle();
  }

  Future<int> saveProvider({int? id, required String name}) async {
    if (id == null) {
      return into(providers).insert(ProvidersCompanion.insert(name: name.trim()));
    }
    await (update(providers)..where((t) => t.id.equals(id))).write(
      ProvidersCompanion(name: Value(name.trim())),
    );
    return id;
  }

  Future<int> deleteProvider(int id) async {
    final linked = await (select(transactions)
          ..where((t) => t.providerId.equals(id)))
        .get();
    if (linked.isNotEmpty) {
      throw ReferenceInUseException(
        'Cannot delete provider $id while ${linked.length} transactions exist.',
      );
    }
    return (delete(providers)..where((t) => t.id.equals(id))).go();
  }

  /// Atomically merges one or more [sourceIds] into [targetId], reassigning
  /// all finalised transactions, staged transactions, and mapping rules before
  /// deleting the merged source providers.
  Future<MergeReferenceResult> mergeProviders({
    required List<int> sourceIds,
    required int targetId,
    DateTime? now,
  }) async {
    final cleanSources = {
      for (final id in sourceIds)
        if (id != targetId) id,
    }.toList();
    if (cleanSources.isEmpty) {
      return const MergeReferenceResult(
        mergedSourceCount: 0,
        updatedTransactionsCount: 0,
      );
    }
    final ts = now ?? DateTime.now();
    return transaction(() async {
      final target = await (select(providers)
            ..where((t) => t.id.equals(targetId)))
          .getSingleOrNull();
      if (target == null) {
        throw ArgumentError('Target provider $targetId not found.');
      }
      final existingSources = await (select(providers)
            ..where((t) => t.id.isIn(cleanSources)))
          .get();
      final idsToMerge = [for (final s in existingSources) s.id];
      if (idsToMerge.isEmpty) {
        return const MergeReferenceResult(
          mergedSourceCount: 0,
          updatedTransactionsCount: 0,
        );
      }

      final updatedTxns = await (update(transactions)
            ..where((t) => t.providerId.isIn(idsToMerge)))
          .write(
        TransactionsCompanion(
          providerId: Value(targetId),
          updatedAt: Value(ts),
        ),
      );
      await (update(stagedTransactions)
            ..where((t) => t.providerId.isIn(idsToMerge)))
          .write(StagedTransactionsCompanion(providerId: Value(targetId)));
      await (update(transactionMappingRules)
            ..where((t) => t.providerId.isIn(idsToMerge)))
          .write(TransactionMappingRulesCompanion(providerId: Value(targetId)));

      final deleted =
          await (delete(providers)..where((t) => t.id.isIn(idsToMerge))).go();
      return MergeReferenceResult(
        mergedSourceCount: deleted,
        updatedTransactionsCount: updatedTxns,
      );
    });
  }

  // ---------------------------------------------------------------------------
  // Services CRUD (Shared with Budget Tracker)
  // ---------------------------------------------------------------------------

  Stream<List<ServiceRow>> watchServices() {
    return (select(services)
          ..orderBy([
            (t) => OrderingTerm.asc(t.isSystemUnknown),
            (t) => OrderingTerm.asc(t.name),
          ]))
        .watch();
  }

  Future<List<ServiceRow>> getAllServices() {
    return (select(services)
          ..orderBy([
            (t) => OrderingTerm.asc(t.isSystemUnknown),
            (t) => OrderingTerm.asc(t.name),
          ]))
        .get();
  }

  Future<ServiceRow> getOrCreateService({
    required String name,
    bool isCash = true,
    bool isInvestment = false,
    bool isTax = false,
    bool isDiscretionary = false,
    String? notes,
    bool isSystemUnknown = false,
  }) async {
    final trimmed = name.trim();
    final existing = await (select(services)
          ..where((t) => t.name.lower().equals(trimmed.toLowerCase())))
        .getSingleOrNull();
    if (existing != null) {
      return existing;
    }
    final id = await into(services).insert(
      ServicesCompanion.insert(
        name: trimmed,
        isCash: Value(isCash),
        isInvestment: Value(isInvestment),
        isTax: Value(isTax),
        isDiscretionary: Value(isDiscretionary),
        notes: Value(notes),
        isSystemUnknown: Value(isSystemUnknown),
      ),
    );
    return (select(services)..where((t) => t.id.equals(id))).getSingle();
  }

  Future<int> saveService({
    int? id,
    required String name,
    bool isCash = true,
    required bool isInvestment,
    required bool isTax,
    required bool isDiscretionary,
    String? notes,
  }) async {
    if (id == null) {
      return into(services).insert(
        ServicesCompanion.insert(
          name: name.trim(),
          isCash: Value(isCash),
          isInvestment: Value(isInvestment),
          isTax: Value(isTax),
          isDiscretionary: Value(isDiscretionary),
          notes: Value(notes?.trim().isEmpty ?? true ? null : notes!.trim()),
        ),
      );
    }
    await (update(services)..where((t) => t.id.equals(id))).write(
      ServicesCompanion(
        name: Value(name.trim()),
        isCash: Value(isCash),
        isInvestment: Value(isInvestment),
        isTax: Value(isTax),
        isDiscretionary: Value(isDiscretionary),
        notes: Value(notes?.trim().isEmpty ?? true ? null : notes!.trim()),
      ),
    );
    return id;
  }

  Future<int> deleteService(int id) async {
    final linked = await (select(transactions)
          ..where((t) => t.serviceId.equals(id)))
        .get();
    if (linked.isNotEmpty) {
      throw ReferenceInUseException(
        'Cannot delete service $id while ${linked.length} transactions exist.',
      );
    }
    return (delete(services)..where((t) => t.id.equals(id))).go();
  }

  /// Atomically merges one or more [sourceIds] into [targetId], reassigning
  /// all finalised transactions, staged transactions, mapping rules, and split
  /// lines before deleting the merged source services.
  Future<MergeReferenceResult> mergeServices({
    required List<int> sourceIds,
    required int targetId,
    DateTime? now,
  }) async {
    final cleanSources = {
      for (final id in sourceIds)
        if (id != targetId) id,
    }.toList();
    if (cleanSources.isEmpty) {
      return const MergeReferenceResult(
        mergedSourceCount: 0,
        updatedTransactionsCount: 0,
      );
    }
    final ts = now ?? DateTime.now();
    return transaction(() async {
      final target = await (select(services)
            ..where((t) => t.id.equals(targetId)))
          .getSingleOrNull();
      if (target == null) {
        throw ArgumentError('Target service $targetId not found.');
      }
      final deletableSources = await (select(services)
            ..where(
              (t) =>
                  t.id.isIn(cleanSources) & t.isSystemUnknown.equals(false),
            ))
          .get();
      final idsToMerge = [for (final s in deletableSources) s.id];
      if (idsToMerge.isEmpty) {
        return const MergeReferenceResult(
          mergedSourceCount: 0,
          updatedTransactionsCount: 0,
        );
      }

      final updatedTxns = await (update(transactions)
            ..where((t) => t.serviceId.isIn(idsToMerge)))
          .write(
        TransactionsCompanion(
          serviceId: Value(targetId),
          updatedAt: Value(ts),
        ),
      );
      await (update(stagedTransactions)
            ..where((t) => t.serviceId.isIn(idsToMerge)))
          .write(StagedTransactionsCompanion(serviceId: Value(targetId)));
      await (update(transactionMappingRules)
            ..where((t) => t.serviceId.isIn(idsToMerge)))
          .write(TransactionMappingRulesCompanion(serviceId: Value(targetId)));
      await (update(transactionSplitLines)
            ..where((t) => t.serviceId.isIn(idsToMerge)))
          .write(TransactionSplitLinesCompanion(serviceId: Value(targetId)));

      final deleted =
          await (delete(services)..where((t) => t.id.isIn(idsToMerge))).go();
      return MergeReferenceResult(
        mergedSourceCount: deleted,
        updatedTransactionsCount: updatedTxns,
      );
    });
  }

  // ---------------------------------------------------------------------------
  // Drop, Mapping & Split Rules CRUD
  // ---------------------------------------------------------------------------

  Stream<List<DropTransactionRuleRow>> watchDropRules() {
    return (select(dropTransactionRules)
          ..orderBy([
            (t) => OrderingTerm.asc(t.transactionTypePattern),
            (t) => OrderingTerm.asc(t.categoryPattern),
          ]))
        .watch();
  }

  Future<List<DropTransactionRuleRow>> getAllDropRules() {
    return (select(dropTransactionRules)
          ..orderBy([(t) => OrderingTerm.asc(t.id)]))
        .get();
  }

  Future<int> saveDropRule({
    int? id,
    required String transactionTypePattern,
    String categoryPattern = '',
    RuleMatchMode matchMode = RuleMatchMode.exact,
    bool isActive = true,
    String? notes,
  }) async {
    if (id == null) {
      return into(dropTransactionRules).insert(
        DropTransactionRulesCompanion.insert(
          transactionTypePattern: transactionTypePattern.trim(),
          categoryPattern: Value(categoryPattern.trim()),
          matchMode: Value(matchMode.name),
          isActive: Value(isActive),
          notes: Value(notes),
        ),
      );
    }
    await (update(dropTransactionRules)..where((t) => t.id.equals(id))).write(
      DropTransactionRulesCompanion(
        transactionTypePattern: Value(transactionTypePattern.trim()),
        categoryPattern: Value(categoryPattern.trim()),
        matchMode: Value(matchMode.name),
        isActive: Value(isActive),
        notes: Value(notes),
      ),
    );
    return id;
  }

  Future<int> deleteDropRule(int id) {
    return (delete(dropTransactionRules)..where((t) => t.id.equals(id))).go();
  }

  Stream<List<TransactionMappingRuleRow>> watchMappingRules() {
    return (select(transactionMappingRules)
          ..orderBy([
            (t) => OrderingTerm.asc(t.priority),
            (t) => OrderingTerm.asc(t.id),
          ]))
        .watch();
  }

  Future<List<TransactionMappingRuleRow>> getAllMappingRules() {
    return (select(transactionMappingRules)
          ..orderBy([
            (t) => OrderingTerm.asc(t.priority),
            (t) => OrderingTerm.asc(t.id),
          ]))
        .get();
  }

  Future<int> saveMappingRule({
    int? id,
    int? legacyMapId,
    int priority = 100,
    int? accountId,
    String? accountNumberPattern,
    String? transactionDetailsPattern,
    String? merchantNamePattern,
    bool manualReviewFlag = false,
    required int supplierId,
    int? providerId,
    required int serviceId,
    String? defaultDescription,
    bool splitFlag = false,
    bool isActive = true,
  }) async {
    String? clean(String? raw) =>
        (raw == null || raw.trim().isEmpty) ? null : raw.trim();

    if (id == null) {
      return into(transactionMappingRules).insert(
        TransactionMappingRulesCompanion.insert(
          legacyMapId: Value(legacyMapId),
          priority: Value(priority),
          accountId: Value(accountId),
          accountNumberPattern: Value(clean(accountNumberPattern)),
          transactionDetailsPattern: Value(clean(transactionDetailsPattern)),
          merchantNamePattern: Value(clean(merchantNamePattern)),
          manualReviewFlag: Value(manualReviewFlag),
          supplierId: supplierId,
          providerId: Value(providerId),
          serviceId: serviceId,
          defaultDescription: Value(clean(defaultDescription)),
          splitFlag: Value(splitFlag),
          isActive: Value(isActive),
        ),
      );
    }
    await (update(transactionMappingRules)..where((t) => t.id.equals(id)))
        .write(
      TransactionMappingRulesCompanion(
        legacyMapId: Value(legacyMapId),
        priority: Value(priority),
        accountId: Value(accountId),
        accountNumberPattern: Value(clean(accountNumberPattern)),
        transactionDetailsPattern: Value(clean(transactionDetailsPattern)),
        merchantNamePattern: Value(clean(merchantNamePattern)),
        manualReviewFlag: Value(manualReviewFlag),
        supplierId: Value(supplierId),
        providerId: Value(providerId),
        serviceId: Value(serviceId),
        defaultDescription: Value(clean(defaultDescription)),
        splitFlag: Value(splitFlag),
        isActive: Value(isActive),
      ),
    );
    return id;
  }

  Future<int> deleteMappingRule(int id) {
    return (delete(transactionMappingRules)..where((t) => t.id.equals(id)))
        .go();
  }

  Stream<List<SplitRuleWithLines>> watchSplitRulesWithLines() {
    final rulesStream = (select(transactionSplitRules)
          ..orderBy([(t) => OrderingTerm.asc(t.id)]))
        .watch();
    return rulesStream.asyncMap((rules) async {
      final result = <SplitRuleWithLines>[];
      for (final rule in rules) {
        final lines = await (select(transactionSplitLines)
              ..where((t) => t.splitRuleId.equals(rule.id))
              ..orderBy([(t) => OrderingTerm.asc(t.lineOrder)]))
            .get();
        result.add(SplitRuleWithLines(rule: rule, lines: lines));
      }
      return result;
    });
  }

  Future<List<SplitRuleWithLines>> getAllSplitRulesWithLines() async {
    final rules = await (select(transactionSplitRules)
          ..orderBy([(t) => OrderingTerm.asc(t.id)]))
        .get();
    final result = <SplitRuleWithLines>[];
    for (final rule in rules) {
      final lines = await (select(transactionSplitLines)
            ..where((t) => t.splitRuleId.equals(rule.id))
            ..orderBy([(t) => OrderingTerm.asc(t.lineOrder)]))
          .get();
      result.add(SplitRuleWithLines(rule: rule, lines: lines));
    }
    return result;
  }

  Future<int> saveSplitRuleWithLines({
    int? id,
    required int mappingRuleId,
    required double matchAmount,
    double tolerance = 0.01,
    bool isActive = true,
    required List<
        ({
          int? serviceId,
          int? supplierIdOverride,
          String? descriptionOverride,
          bool? manualReviewOverride,
          double? splitAmount,
        })> lines,
  }) {
    return transaction(() async {
      final int ruleId;
      if (id == null) {
        ruleId = await into(transactionSplitRules).insert(
          TransactionSplitRulesCompanion.insert(
            mappingRuleId: mappingRuleId,
            matchAmount: matchAmount,
            tolerance: Value(tolerance),
            isActive: Value(isActive),
          ),
        );
      } else {
        ruleId = id;
        await (update(transactionSplitRules)..where((t) => t.id.equals(id)))
            .write(
          TransactionSplitRulesCompanion(
            mappingRuleId: Value(mappingRuleId),
            matchAmount: Value(matchAmount),
            tolerance: Value(tolerance),
            isActive: Value(isActive),
          ),
        );
        await (delete(transactionSplitLines)
              ..where((t) => t.splitRuleId.equals(id)))
            .go();
      }
      for (var i = 0; i < lines.length; i++) {
        final line = lines[i];
        await into(transactionSplitLines).insert(
          TransactionSplitLinesCompanion.insert(
            splitRuleId: ruleId,
            lineOrder: Value(i),
            serviceId: Value(line.serviceId),
            supplierIdOverride: Value(line.supplierIdOverride),
            descriptionOverride: Value(line.descriptionOverride),
            manualReviewOverride: Value(line.manualReviewOverride),
            splitAmount: Value(line.splitAmount),
          ),
        );
      }
      // Ensure parent mapping rule has splitFlag enabled.
      await (update(transactionMappingRules)
            ..where((t) => t.id.equals(mappingRuleId)))
          .write(const TransactionMappingRulesCompanion(splitFlag: Value(true)));
      return ruleId;
    });
  }

  Future<int> deleteSplitRule(int id) {
    return (delete(transactionSplitRules)..where((t) => t.id.equals(id))).go();
  }

  // ---------------------------------------------------------------------------
  // Processing Periods & Staging Operations
  // ---------------------------------------------------------------------------

  Stream<List<ProcessingPeriodRow>> watchProcessingPeriods() {
    return (select(processingPeriods)
          ..orderBy([
            (t) => OrderingTerm.desc(t.endDate),
            (t) => OrderingTerm.desc(t.id),
          ]))
        .watch();
  }

  Future<List<ProcessingPeriodRow>> getAllProcessingPeriods() {
    return (select(processingPeriods)
          ..orderBy([
            (t) => OrderingTerm.desc(t.endDate),
            (t) => OrderingTerm.desc(t.id),
          ]))
        .get();
  }

  Future<ProcessingPeriodRow?> getLatestFinalisedPeriod() {
    return (select(processingPeriods)
          ..where((t) => t.status.equals(ProcessingPeriodStatus.finalised.name))
          ..orderBy([(t) => OrderingTerm.desc(t.endDate)])
          ..limit(1))
        .getSingleOrNull();
  }

  Future<ProcessingPeriodRow> upsertProcessingPeriod({
    required DateTime startDate,
    required DateTime endDate,
    ProcessingPeriodStatus status = ProcessingPeriodStatus.staging,
    DateTime? processedAt,
    DateTime? finalisedAt,
    String? eomBalancesJson,
  }) async {
    final normStart = DateTime(startDate.year, startDate.month, startDate.day);
    final normEnd = DateTime(endDate.year, endDate.month, endDate.day);
    final existing = await (select(processingPeriods)
          ..where(
            (t) => t.startDate.equals(normStart) & t.endDate.equals(normEnd),
          ))
        .getSingleOrNull();
    if (existing != null) {
      await (update(processingPeriods)..where((t) => t.id.equals(existing.id)))
          .write(
        ProcessingPeriodsCompanion(
          status: Value(status.name),
          processedAt: Value(processedAt ?? DateTime.now()),
          finalisedAt: Value(finalisedAt ?? existing.finalisedAt),
          eomBalancesJson: Value(eomBalancesJson ?? existing.eomBalancesJson),
        ),
      );
      return (select(processingPeriods)..where((t) => t.id.equals(existing.id)))
          .getSingle();
    }
    final id = await into(processingPeriods).insert(
      ProcessingPeriodsCompanion.insert(
        startDate: normStart,
        endDate: normEnd,
        status: Value(status.name),
        processedAt: Value(processedAt ?? DateTime.now()),
        finalisedAt: Value(finalisedAt),
        eomBalancesJson: Value(eomBalancesJson),
      ),
    );
    return (select(processingPeriods)..where((t) => t.id.equals(id)))
        .getSingle();
  }

  /// Deletes an uncommitted (`staging` or `inReview`) processing period and its
  /// cascading raw/staged rows (`TD-30`). Refuses to delete `finalised`
  /// periods so historical commit provenance stays intact.
  Future<int> deleteProcessingPeriod(int id) async {
    final existing = await (select(processingPeriods)
          ..where((t) => t.id.equals(id)))
        .getSingleOrNull();
    if (existing == null) return 0;
    if (existing.status == ProcessingPeriodStatus.finalised.name) {
      throw StateError(
        'Cannot delete finalised processing period $id.',
      );
    }
    return (delete(processingPeriods)..where((t) => t.id.equals(id))).go();
  }

  Future<void> replaceStagedRawTransactions(
    int periodId,
    List<StagedRawTransactionsCompanion> rows,
  ) {
    return transaction(() async {
      await (delete(stagedRawTransactions)
            ..where((t) => t.periodId.equals(periodId)))
          .go();
      if (rows.isNotEmpty) {
        await batch((b) => b.insertAll(stagedRawTransactions, rows));
      }
    });
  }

  Future<List<StagedRawTransactionRow>> getStagedRawTransactions(int periodId) {
    return (select(stagedRawTransactions)
          ..where((t) => t.periodId.equals(periodId))
          ..orderBy([(t) => OrderingTerm.asc(t.rawRowIndex)]))
        .get();
  }

  Future<void> replaceStagedTransactions(
    int periodId,
    List<StagedTransactionsCompanion> rows,
  ) {
    return transaction(() async {
      await (delete(stagedTransactions)
            ..where((t) => t.periodId.equals(periodId)))
          .go();
      if (rows.isNotEmpty) {
        await batch((b) => b.insertAll(stagedTransactions, rows));
      }
    });
  }

  Stream<List<StagedTransactionRow>> watchStagedTransactions(int periodId) {
    return (select(stagedTransactions)
          ..where((t) => t.periodId.equals(periodId))
          ..orderBy([
            (t) => OrderingTerm.asc(t.datePaid),
            (t) => OrderingTerm.asc(t.rawAccountNumber),
            (t) => OrderingTerm.asc(t.rawRowIndex),
            (t) => OrderingTerm.asc(t.splitLineIndex),
          ]))
        .watch();
  }

  Future<List<StagedTransactionRow>> getStagedTransactions(int periodId) {
    return (select(stagedTransactions)
          ..where((t) => t.periodId.equals(periodId))
          ..orderBy([
            (t) => OrderingTerm.asc(t.datePaid),
            (t) => OrderingTerm.asc(t.rawAccountNumber),
            (t) => OrderingTerm.asc(t.rawRowIndex),
            (t) => OrderingTerm.asc(t.splitLineIndex),
          ]))
        .get();
  }

  Future<void> updateStagedTransaction({
    required int id,
    int? accountId,
    int? supplierId,
    int? providerId,
    int? serviceId,
    String? description,
    String? referenceNumber,
    double? amount,
    bool? isDropped,
    bool? isUnmapped,
    bool? needsManualReview,
  }) async {
    await (update(stagedTransactions)..where((t) => t.id.equals(id))).write(
      StagedTransactionsCompanion(
        accountId: accountId != null ? Value(accountId) : const Value.absent(),
        supplierId:
            supplierId != null ? Value(supplierId) : const Value.absent(),
        providerId: Value(providerId),
        serviceId: serviceId != null ? Value(serviceId) : const Value.absent(),
        description: Value(description),
        referenceNumber: Value(referenceNumber),
        amount: amount != null ? Value(amount) : const Value.absent(),
        isDropped: isDropped != null ? Value(isDropped) : const Value.absent(),
        isUnmapped:
            isUnmapped != null ? Value(isUnmapped) : const Value.absent(),
        needsManualReview: needsManualReview != null
            ? Value(needsManualReview)
            : const Value.absent(),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Finalised Transactions Ledger CRUD, Bulk Move & Copy Period
  // ---------------------------------------------------------------------------

  Stream<List<TransactionDetail>> watchTransactionDetails() {
    final query = select(transactions).join([
      innerJoin(accounts, accounts.id.equalsExp(transactions.accountId)),
      innerJoin(suppliers, suppliers.id.equalsExp(transactions.supplierId)),
      innerJoin(services, services.id.equalsExp(transactions.serviceId)),
      leftOuterJoin(providers, providers.id.equalsExp(transactions.providerId)),
    ])
      ..orderBy([
        OrderingTerm.desc(transactions.dateApplied),
        OrderingTerm.desc(transactions.id),
      ]);

    return query.watch().map((rows) {
      return [
        for (final row in rows)
          TransactionDetail(
            transaction: row.readTable(transactions),
            account: row.readTable(accounts),
            supplier: row.readTable(suppliers),
            service: row.readTable(services),
            provider: row.readTableOrNull(providers),
          ),
      ];
    });
  }

  Future<List<TransactionDetail>> getAllTransactionDetails() async {
    final query = select(transactions).join([
      innerJoin(accounts, accounts.id.equalsExp(transactions.accountId)),
      innerJoin(suppliers, suppliers.id.equalsExp(transactions.supplierId)),
      innerJoin(services, services.id.equalsExp(transactions.serviceId)),
      leftOuterJoin(providers, providers.id.equalsExp(transactions.providerId)),
    ])
      ..orderBy([
        OrderingTerm.desc(transactions.dateApplied),
        OrderingTerm.desc(transactions.id),
      ]);

    final rows = await query.get();
    return [
      for (final row in rows)
        TransactionDetail(
          transaction: row.readTable(transactions),
          account: row.readTable(accounts),
          supplier: row.readTable(suppliers),
          service: row.readTable(services),
          provider: row.readTableOrNull(providers),
        ),
    ];
  }

  Future<int> saveTransaction({
    int? id,
    int? periodId,
    required DateTime datePaid,
    DateTime? dateIssued,
    required int accountId,
    required int supplierId,
    int? providerId,
    required int serviceId,
    String? referenceNumber,
    String? description,
    required double amount,
    DateTime? now,
  }) async {
    final timestamp = now ?? DateTime.now();
    final normPaid = DateTime(datePaid.year, datePaid.month, datePaid.day);
    final normIssued = dateIssued == null
        ? null
        : DateTime(dateIssued.year, dateIssued.month, dateIssued.day);
    final dateApplied = normIssued ?? normPaid;
    String? clean(String? s) =>
        (s == null || s.trim().isEmpty) ? null : s.trim();

    if (id == null) {
      return into(transactions).insert(
        TransactionsCompanion.insert(
          periodId: Value(periodId),
          datePaid: normPaid,
          dateIssued: Value(normIssued),
          dateApplied: dateApplied,
          accountId: accountId,
          supplierId: supplierId,
          providerId: Value(providerId),
          serviceId: serviceId,
          referenceNumber: Value(clean(referenceNumber)),
          description: Value(clean(description)),
          amount: amount,
          createdAt: Value(timestamp),
          updatedAt: Value(timestamp),
        ),
      );
    }

    await (update(transactions)..where((t) => t.id.equals(id))).write(
      TransactionsCompanion(
        datePaid: Value(normPaid),
        dateIssued: Value(normIssued),
        dateApplied: Value(dateApplied),
        accountId: Value(accountId),
        supplierId: Value(supplierId),
        providerId: Value(providerId),
        serviceId: Value(serviceId),
        referenceNumber: Value(clean(referenceNumber)),
        description: Value(clean(description)),
        amount: Value(amount),
        updatedAt: Value(timestamp),
      ),
    );
    return id;
  }

  Future<int> deleteTransaction(int id) {
    return (delete(transactions)..where((t) => t.id.equals(id))).go();
  }

  /// Bulk moves all selected [transactionIds] to [targetServiceId] (`FR-REV-04`).
  Future<int> bulkReassignService({
    required List<int> transactionIds,
    required int targetServiceId,
    DateTime? now,
  }) {
    if (transactionIds.isEmpty) {
      return Future.value(0);
    }
    return (update(transactions)..where((t) => t.id.isIn(transactionIds)))
        .write(
      TransactionsCompanion(
        serviceId: Value(targetServiceId),
        updatedAt: Value(now ?? DateTime.now()),
      ),
    );
  }

  /// Copies all transactions matching [sourceYearMonth] (`YYYYMM`) — or a
  /// specific subset [transactionIds] — into [targetYear]/[targetMonth],
  /// clamping day-of-month to the target month's length (`FR-REV-04`).
  Future<int> copyTransactionsToMonth({
    required int targetYear,
    required int targetMonth,
    List<int>? transactionIds,
    String? sourceYearMonth,
    DateTime? now,
  }) async {
    final all = await getAllTransactionDetails();
    final selected = all.where((d) {
      if (transactionIds != null) {
        return transactionIds.contains(d.transaction.id);
      }
      if (sourceYearMonth != null) {
        return d.yearMonth == sourceYearMonth;
      }
      return false;
    }).toList();

    if (selected.isEmpty) {
      return 0;
    }

    final maxDay = DateTime(targetYear, targetMonth + 1, 0).day;
    final timestamp = now ?? DateTime.now();

    DateTime shiftDate(DateTime original) {
      final day = original.day > maxDay ? maxDay : original.day;
      return DateTime(targetYear, targetMonth, day);
    }

    return transaction(() async {
      var copied = 0;
      for (final item in selected) {
        final t = item.transaction;
        final newPaid = shiftDate(t.datePaid);
        final newIssued = t.dateIssued == null ? null : shiftDate(t.dateIssued!);
        await into(transactions).insert(
          TransactionsCompanion.insert(
            datePaid: newPaid,
            dateIssued: Value(newIssued),
            dateApplied: newIssued ?? newPaid,
            accountId: t.accountId,
            supplierId: t.supplierId,
            providerId: Value(t.providerId),
            serviceId: t.serviceId,
            referenceNumber: Value(t.referenceNumber),
            description: Value(t.description),
            amount: t.amount,
            createdAt: Value(timestamp),
            updatedAt: Value(timestamp),
          ),
        );
        copied++;
      }
      return copied;
    });
  }
}
