import 'dart:convert';

import 'package:drift/drift.dart';

import 'app_database.dart';

/// Exception thrown when a backup payload is malformed or incompatible.
class BackupFormatException implements Exception {
  const BackupFormatException(this.message);

  final String message;

  @override
  String toString() => 'BackupFormatException: $message';
}

/// Platform-independent JSON backup & restore service for [AppDatabase].
///
/// Works identically across Windows, Android, iOS, macOS, Linux, and Web
/// (Drift SQLite WASM) while preserving 3NF foreign-key integrity.
class DatabaseBackupService {
  const DatabaseBackupService(this._db);

  static const int currentBackupVersion = 5;

  final AppDatabase _db;

  /// Exports all persisted tables into a deterministic, pretty-printed JSON
  /// snapshot.
  Future<String> exportToJson({DateTime? exportedAt}) async {
    final households = await _db.select(_db.householdProfiles).get();
    final members = await _db.select(_db.members).get();
    final rateTables = await _db.select(_db.regulatoryRateTables).get();
    final rateValues = await _db.select(_db.regulatoryRateValues).get();
    final settings = await _db.select(_db.appSettings).get();
    final lifeTables = await _db.select(_db.absLifeTables).get();
    final assessments = await _db.select(_db.longevityAssessments).get();
    final factorInputs = await _db.select(_db.longevityFactorInputs).get();
    final accounts = await _db.select(_db.accounts).get();
    final suppliers = await _db.select(_db.suppliers).get();
    final providers = await _db.select(_db.providers).get();
    final services = await _db.select(_db.services).get();
    final periods = await _db.select(_db.processingPeriods).get();
    final dropRules = await _db.select(_db.dropTransactionRules).get();
    final mappingRules = await _db.select(_db.transactionMappingRules).get();
    final splitRules = await _db.select(_db.transactionSplitRules).get();
    final splitLines = await _db.select(_db.transactionSplitLines).get();
    final stagedRaw = await _db.select(_db.stagedRawTransactions).get();
    final staged = await _db.select(_db.stagedTransactions).get();
    final txns = await _db.select(_db.transactions).get();

    final payload = <String, Object?>{
      'backupVersion': currentBackupVersion,
      'schemaVersion': _db.schemaVersion,
      'exportedAt': (exportedAt ?? DateTime.now().toUtc()).toIso8601String(),
      'tables': <String, Object?>{
        'household_profiles': [
          for (final h in households)
            {
              'id': h.id,
              'name': h.name,
              'householdType': h.householdType,
              'stateTerritory': h.stateTerritory,
              'createdAt': h.createdAt.toUtc().toIso8601String(),
              'updatedAt': h.updatedAt.toUtc().toIso8601String(),
            },
        ],
        'members': [
          for (final m in members)
            {
              'id': m.id,
              'householdId': m.householdId,
              'name': m.name,
              'dateOfBirth': m.dateOfBirth.toUtc().toIso8601String(),
              'biologicalSex': m.biologicalSex,
              'createdAt': m.createdAt.toUtc().toIso8601String(),
              'updatedAt': m.updatedAt.toUtc().toIso8601String(),
            },
        ],
        'regulatory_rate_tables': [
          for (final r in rateTables)
            {
              'id': r.id,
              'code': r.code,
              'name': r.name,
              'authority': r.authority,
              'sourceUrl': r.sourceUrl,
              'effectiveFrom': r.effectiveFrom.toUtc().toIso8601String(),
              'effectiveTo': r.effectiveTo?.toUtc().toIso8601String(),
            },
        ],
        'regulatory_rate_values': [
          for (final v in rateValues)
            {
              'id': v.id,
              'rateTableId': v.rateTableId,
              'metricKey': v.metricKey,
              'metricValue': v.metricValue,
            },
        ],
        'app_settings': [
          for (final s in settings)
            {
              'id': s.id,
              'settingKey': s.settingKey,
              'settingValue': s.settingValue,
              'updatedAt': s.updatedAt.toUtc().toIso8601String(),
            },
        ],
        'abs_life_tables': [
          for (final l in lifeTables)
            {
              'id': l.id,
              'tableVersion': l.tableVersion,
              'biologicalSex': l.biologicalSex,
              'age': l.age,
              'lx': l.lx,
              'qx': l.qx,
              'ex': l.ex,
            },
        ],
        'longevity_assessments': [
          for (final a in assessments)
            {
              'id': a.id,
              'memberId': a.memberId,
              'label': a.label,
              'currentAge': a.currentAge,
              'biologicalSex': a.biologicalSex,
              'tableVersion': a.tableVersion,
              'baselineExpectancyYears': a.baselineExpectancyYears,
              'totalAdjustmentYears': a.totalAdjustmentYears,
              'adjustedExpectancyYears': a.adjustedExpectancyYears,
              'selectedPercentile': a.selectedPercentile,
              'planningHorizonAge': a.planningHorizonAge,
              'customHorizonAge': a.customHorizonAge,
              'assessedAt': a.assessedAt.toUtc().toIso8601String(),
            },
        ],
        'longevity_factor_inputs': [
          for (final f in factorInputs)
            {
              'id': f.id,
              'assessmentId': f.assessmentId,
              'factorKey': f.factorKey,
              'selectedOptionKey': f.selectedOptionKey,
              'yearDelta': f.yearDelta,
            },
        ],
        'accounts': [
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
        ],
        'suppliers': [
          for (final s in suppliers)
            {
              'id': s.id,
              'name': s.name,
              'isSystemUnknown': s.isSystemUnknown,
            },
        ],
        'providers': [
          for (final p in providers) {'id': p.id, 'name': p.name},
        ],
        'services': [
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
        ],
        'processing_periods': [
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
        ],
        'drop_transaction_rules': [
          for (final r in dropRules)
            {
              'id': r.id,
              'transactionTypePattern': r.transactionTypePattern,
              'categoryPattern': r.categoryPattern,
              'matchMode': r.matchMode,
              'isActive': r.isActive,
              'notes': r.notes,
            },
        ],
        'transaction_mapping_rules': [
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
        ],
        'transaction_split_rules': [
          for (final r in splitRules)
            {
              'id': r.id,
              'mappingRuleId': r.mappingRuleId,
              'matchAmount': r.matchAmount,
              'tolerance': r.tolerance,
              'isActive': r.isActive,
            },
        ],
        'transaction_split_lines': [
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
        ],
        'staged_raw_transactions': [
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
        ],
        'staged_transactions': [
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
        ],
        'transactions': [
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
        ],
      },
    };

    return const JsonEncoder.withIndent('  ').convert(payload);
  }

  /// Validates and restores a JSON snapshot (v1..v5) atomically inside a
  /// single SQLite transaction.
  Future<void> restoreFromJson(String rawJson) async {
    final Object? decoded;
    try {
      decoded = jsonDecode(rawJson);
    } on FormatException catch (e) {
      throw BackupFormatException('Invalid JSON syntax: ${e.message}');
    }

    if (decoded is! Map<String, Object?>) {
      throw const BackupFormatException('Backup root must be a JSON object.');
    }

    final version = decoded['backupVersion'];
    if (version is! int || version > currentBackupVersion || version < 1) {
      throw BackupFormatException(
        'Unsupported backupVersion "$version" (expected 1..$currentBackupVersion).',
      );
    }

    final tables = decoded['tables'];
    if (tables is! Map<String, Object?>) {
      throw const BackupFormatException('Missing "tables" object in backup.');
    }

    final households = _requireList(tables, 'household_profiles');
    final members = _requireList(tables, 'members');
    final rateTables = _requireList(tables, 'regulatory_rate_tables');
    final rateValues = _requireList(tables, 'regulatory_rate_values');
    final settings = _requireList(tables, 'app_settings');
    final lifeTables = _optionalList(tables, 'abs_life_tables');
    final assessments = _optionalList(tables, 'longevity_assessments');
    final factorInputs = _optionalList(tables, 'longevity_factor_inputs');
    final accounts = _optionalList(tables, 'accounts');
    final suppliers = _optionalList(tables, 'suppliers');
    final providers = _optionalList(tables, 'providers');
    final services = _optionalList(tables, 'services');
    final periods = _optionalList(tables, 'processing_periods');
    final dropRules = _optionalList(tables, 'drop_transaction_rules');
    final mappingRules = _optionalList(tables, 'transaction_mapping_rules');
    final splitRules = _optionalList(tables, 'transaction_split_rules');
    final splitLines = _optionalList(tables, 'transaction_split_lines');
    final stagedRaw = _optionalList(tables, 'staged_raw_transactions');
    final staged = _optionalList(tables, 'staged_transactions');
    final txns = _optionalList(tables, 'transactions');

    await _db.transaction(() async {
      // Delete children before parents to honour FK constraints.
      await _db.delete(_db.transactions).go();
      await _db.delete(_db.stagedTransactions).go();
      await _db.delete(_db.stagedRawTransactions).go();
      await _db.delete(_db.transactionSplitLines).go();
      await _db.delete(_db.transactionSplitRules).go();
      await _db.delete(_db.transactionMappingRules).go();
      await _db.delete(_db.dropTransactionRules).go();
      await _db.delete(_db.processingPeriods).go();
      await _db.delete(_db.services).go();
      await _db.delete(_db.providers).go();
      await _db.delete(_db.suppliers).go();
      await _db.delete(_db.accounts).go();
      await _db.delete(_db.longevityFactorInputs).go();
      await _db.delete(_db.longevityAssessments).go();
      await _db.delete(_db.absLifeTables).go();
      await _db.delete(_db.members).go();
      await _db.delete(_db.householdProfiles).go();
      await _db.delete(_db.regulatoryRateValues).go();
      await _db.delete(_db.regulatoryRateTables).go();
      await _db.delete(_db.appSettings).go();

      for (final row in households) {
        await _db.into(_db.householdProfiles).insert(
              HouseholdProfilesCompanion.insert(
                id: Value(_requireInt(row, 'id')),
                name: _requireString(row, 'name'),
                householdType: _requireString(row, 'householdType'),
                stateTerritory: _requireString(row, 'stateTerritory'),
                createdAt:
                    Value(DateTime.parse(_requireString(row, 'createdAt'))),
                updatedAt:
                    Value(DateTime.parse(_requireString(row, 'updatedAt'))),
              ),
            );
      }

      for (final row in members) {
        await _db.into(_db.members).insert(
              MembersCompanion.insert(
                id: Value(_requireInt(row, 'id')),
                householdId: _requireInt(row, 'householdId'),
                name: _requireString(row, 'name'),
                dateOfBirth: DateTime.parse(_requireString(row, 'dateOfBirth')),
                biologicalSex: _requireString(row, 'biologicalSex'),
                createdAt:
                    Value(DateTime.parse(_requireString(row, 'createdAt'))),
                updatedAt:
                    Value(DateTime.parse(_requireString(row, 'updatedAt'))),
              ),
            );
      }

      for (final row in rateTables) {
        final effectiveToRaw = row['effectiveTo'];
        await _db.into(_db.regulatoryRateTables).insert(
              RegulatoryRateTablesCompanion.insert(
                id: Value(_requireInt(row, 'id')),
                code: _requireString(row, 'code'),
                name: _requireString(row, 'name'),
                authority: _requireString(row, 'authority'),
                sourceUrl: _requireString(row, 'sourceUrl'),
                effectiveFrom:
                    DateTime.parse(_requireString(row, 'effectiveFrom')),
                effectiveTo: Value(
                  effectiveToRaw is String
                      ? DateTime.parse(effectiveToRaw)
                      : null,
                ),
              ),
            );
      }

      for (final row in rateValues) {
        await _db.into(_db.regulatoryRateValues).insert(
              RegulatoryRateValuesCompanion.insert(
                id: Value(_requireInt(row, 'id')),
                rateTableId: _requireInt(row, 'rateTableId'),
                metricKey: _requireString(row, 'metricKey'),
                metricValue: _requireDouble(row, 'metricValue'),
              ),
            );
      }

      for (final row in settings) {
        await _db.into(_db.appSettings).insert(
              AppSettingsCompanion.insert(
                id: Value(_requireInt(row, 'id')),
                settingKey: _requireString(row, 'settingKey'),
                settingValue: _requireString(row, 'settingValue'),
                updatedAt:
                    Value(DateTime.parse(_requireString(row, 'updatedAt'))),
              ),
            );
      }

      for (final row in lifeTables) {
        await _db.into(_db.absLifeTables).insert(
              AbsLifeTablesCompanion.insert(
                id: Value(_requireInt(row, 'id')),
                tableVersion: _requireString(row, 'tableVersion'),
                biologicalSex: _requireString(row, 'biologicalSex'),
                age: _requireInt(row, 'age'),
                lx: _requireDouble(row, 'lx'),
                qx: _requireDouble(row, 'qx'),
                ex: _requireDouble(row, 'ex'),
              ),
            );
      }

      for (final row in assessments) {
        final memberIdRaw = row['memberId'];
        final customHorizonRaw = row['customHorizonAge'];
        await _db.into(_db.longevityAssessments).insert(
              LongevityAssessmentsCompanion.insert(
                id: Value(_requireInt(row, 'id')),
                memberId: Value(memberIdRaw is int ? memberIdRaw : null),
                label: _requireString(row, 'label'),
                currentAge: _requireInt(row, 'currentAge'),
                biologicalSex: _requireString(row, 'biologicalSex'),
                tableVersion: _requireString(row, 'tableVersion'),
                baselineExpectancyYears:
                    _requireDouble(row, 'baselineExpectancyYears'),
                totalAdjustmentYears:
                    _requireDouble(row, 'totalAdjustmentYears'),
                adjustedExpectancyYears:
                    _requireDouble(row, 'adjustedExpectancyYears'),
                selectedPercentile: _requireInt(row, 'selectedPercentile'),
                planningHorizonAge: _requireDouble(row, 'planningHorizonAge'),
                customHorizonAge: Value(
                  customHorizonRaw is num ? customHorizonRaw.toDouble() : null,
                ),
                assessedAt:
                    Value(DateTime.parse(_requireString(row, 'assessedAt'))),
              ),
            );
      }

      for (final row in factorInputs) {
        await _db.into(_db.longevityFactorInputs).insert(
              LongevityFactorInputsCompanion.insert(
                id: Value(_requireInt(row, 'id')),
                assessmentId: _requireInt(row, 'assessmentId'),
                factorKey: _requireString(row, 'factorKey'),
                selectedOptionKey: _requireString(row, 'selectedOptionKey'),
                yearDelta: _requireDouble(row, 'yearDelta'),
              ),
            );
      }

      for (final row in accounts) {
        await _db.into(_db.accounts).insert(
              AccountsCompanion.insert(
                id: Value(_requireInt(row, 'id')),
                accountNumber: _requireString(row, 'accountNumber'),
                accountName: _requireString(row, 'accountName'),
                institution: Value(_optionalString(row, 'institution') ?? 'NAB'),
                accountType: Value(_optionalString(row, 'accountType') ?? 'bank'),
                isActive: Value(_optionalBool(row, 'isActive') ?? true),
                isSystemUnknown:
                    Value(_optionalBool(row, 'isSystemUnknown') ?? false),
              ),
            );
      }

      for (final row in suppliers) {
        await _db.into(_db.suppliers).insert(
              SuppliersCompanion.insert(
                id: Value(_requireInt(row, 'id')),
                name: _requireString(row, 'name'),
                isSystemUnknown:
                    Value(_optionalBool(row, 'isSystemUnknown') ?? false),
              ),
            );
      }

      for (final row in providers) {
        await _db.into(_db.providers).insert(
              ProvidersCompanion.insert(
                id: Value(_requireInt(row, 'id')),
                name: _requireString(row, 'name'),
              ),
            );
      }

      for (final row in services) {
        await _db.into(_db.services).insert(
              ServicesCompanion.insert(
                id: Value(_requireInt(row, 'id')),
                name: _requireString(row, 'name'),
                isCash: Value(_optionalBool(row, 'isCash') ?? true),
                isInvestment: Value(_optionalBool(row, 'isInvestment') ?? false),
                isTax: Value(_optionalBool(row, 'isTax') ?? false),
                isDiscretionary:
                    Value(_optionalBool(row, 'isDiscretionary') ?? false),
                notes: Value(_optionalString(row, 'notes')),
                isSystemUnknown:
                    Value(_optionalBool(row, 'isSystemUnknown') ?? false),
              ),
            );
      }

      for (final row in periods) {
        final finalisedRaw = _optionalString(row, 'finalisedAt');
        await _db.into(_db.processingPeriods).insert(
              ProcessingPeriodsCompanion.insert(
                id: Value(_requireInt(row, 'id')),
                startDate: DateTime.parse(_requireString(row, 'startDate')),
                endDate: DateTime.parse(_requireString(row, 'endDate')),
                status: Value(_optionalString(row, 'status') ?? 'staging'),
                processedAt: Value(
                  DateTime.parse(_requireString(row, 'processedAt')),
                ),
                finalisedAt: Value(
                  finalisedRaw != null ? DateTime.parse(finalisedRaw) : null,
                ),
                eomBalancesJson: Value(_optionalString(row, 'eomBalancesJson')),
              ),
            );
      }

      for (final row in dropRules) {
        await _db.into(_db.dropTransactionRules).insert(
              DropTransactionRulesCompanion.insert(
                id: Value(_requireInt(row, 'id')),
                transactionTypePattern:
                    _requireString(row, 'transactionTypePattern'),
                categoryPattern:
                    Value(_optionalString(row, 'categoryPattern') ?? ''),
                matchMode: Value(_optionalString(row, 'matchMode') ?? 'exact'),
                isActive: Value(_optionalBool(row, 'isActive') ?? true),
                notes: Value(_optionalString(row, 'notes')),
              ),
            );
      }

      for (final row in mappingRules) {
        await _db.into(_db.transactionMappingRules).insert(
              TransactionMappingRulesCompanion.insert(
                id: Value(_requireInt(row, 'id')),
                legacyMapId: Value(_optionalInt(row, 'legacyMapId')),
                priority: Value(_optionalInt(row, 'priority') ?? 100),
                accountId: Value(_optionalInt(row, 'accountId')),
                accountNumberPattern:
                    Value(_optionalString(row, 'accountNumberPattern')),
                transactionDetailsPattern:
                    Value(_optionalString(row, 'transactionDetailsPattern')),
                merchantNamePattern:
                    Value(_optionalString(row, 'merchantNamePattern')),
                manualReviewFlag:
                    Value(_optionalBool(row, 'manualReviewFlag') ?? false),
                supplierId: _requireInt(row, 'supplierId'),
                providerId: Value(_optionalInt(row, 'providerId')),
                serviceId: _requireInt(row, 'serviceId'),
                defaultDescription:
                    Value(_optionalString(row, 'defaultDescription')),
                splitFlag: Value(_optionalBool(row, 'splitFlag') ?? false),
                isActive: Value(_optionalBool(row, 'isActive') ?? true),
              ),
            );
      }

      for (final row in splitRules) {
        await _db.into(_db.transactionSplitRules).insert(
              TransactionSplitRulesCompanion.insert(
                id: Value(_requireInt(row, 'id')),
                mappingRuleId: _requireInt(row, 'mappingRuleId'),
                matchAmount: _requireDouble(row, 'matchAmount'),
                tolerance: Value(_optionalDouble(row, 'tolerance') ?? 0.01),
                isActive: Value(_optionalBool(row, 'isActive') ?? true),
              ),
            );
      }

      for (final row in splitLines) {
        await _db.into(_db.transactionSplitLines).insert(
              TransactionSplitLinesCompanion.insert(
                id: Value(_requireInt(row, 'id')),
                splitRuleId: _requireInt(row, 'splitRuleId'),
                lineOrder: Value(_optionalInt(row, 'lineOrder') ?? 0),
                serviceId: Value(_optionalInt(row, 'serviceId')),
                supplierIdOverride:
                    Value(_optionalInt(row, 'supplierIdOverride')),
                descriptionOverride:
                    Value(_optionalString(row, 'descriptionOverride')),
                manualReviewOverride:
                    Value(_optionalBool(row, 'manualReviewOverride')),
                splitAmount: Value(_optionalDouble(row, 'splitAmount')),
              ),
            );
      }

      for (final row in stagedRaw) {
        final processedRaw = _optionalString(row, 'processedOn');
        await _db.into(_db.stagedRawTransactions).insert(
              StagedRawTransactionsCompanion.insert(
                id: Value(_requireInt(row, 'id')),
                periodId: _requireInt(row, 'periodId'),
                rawRowIndex: _requireInt(row, 'rawRowIndex'),
                transactionDate:
                    DateTime.parse(_requireString(row, 'transactionDate')),
                amount: _requireDouble(row, 'amount'),
                accountNumber: _requireString(row, 'accountNumber'),
                transactionType: _requireString(row, 'transactionType'),
                transactionDetails: _requireString(row, 'transactionDetails'),
                balance: Value(_optionalDouble(row, 'balance')),
                category: Value(_optionalString(row, 'category')),
                merchantName: Value(_optionalString(row, 'merchantName')),
                processedOn: Value(
                  processedRaw != null ? DateTime.parse(processedRaw) : null,
                ),
              ),
            );
      }

      for (final row in staged) {
        final processedRaw = _optionalString(row, 'processedOn');
        await _db.into(_db.stagedTransactions).insert(
              StagedTransactionsCompanion.insert(
                id: Value(_requireInt(row, 'id')),
                periodId: _requireInt(row, 'periodId'),
                rawRowIndex: _requireInt(row, 'rawRowIndex'),
                splitLineIndex: Value(_optionalInt(row, 'splitLineIndex') ?? 0),
                datePaid: DateTime.parse(_requireString(row, 'datePaid')),
                rawAccountNumber: _requireString(row, 'rawAccountNumber'),
                transactionType: _requireString(row, 'transactionType'),
                transactionDetails: _requireString(row, 'transactionDetails'),
                merchantName: Value(_optionalString(row, 'merchantName')),
                category: Value(_optionalString(row, 'category')),
                rawAmount: _requireDouble(row, 'rawAmount'),
                balance: Value(_optionalDouble(row, 'balance')),
                processedOn: Value(
                  processedRaw != null ? DateTime.parse(processedRaw) : null,
                ),
                accountId: Value(_optionalInt(row, 'accountId')),
                supplierId: Value(_optionalInt(row, 'supplierId')),
                providerId: Value(_optionalInt(row, 'providerId')),
                serviceId: Value(_optionalInt(row, 'serviceId')),
                mappingRuleId: Value(_optionalInt(row, 'mappingRuleId')),
                description: Value(_optionalString(row, 'description')),
                referenceNumber: Value(_optionalString(row, 'referenceNumber')),
                amount: _requireDouble(row, 'amount'),
                isDropped: Value(_optionalBool(row, 'isDropped') ?? false),
                isUnmapped: Value(_optionalBool(row, 'isUnmapped') ?? false),
                needsManualReview:
                    Value(_optionalBool(row, 'needsManualReview') ?? false),
                isSplitChild: Value(_optionalBool(row, 'isSplitChild') ?? false),
              ),
            );
      }

      for (final row in txns) {
        final issuedRaw = _optionalString(row, 'dateIssued');
        await _db.into(_db.transactions).insert(
              TransactionsCompanion.insert(
                id: Value(_requireInt(row, 'id')),
                periodId: Value(_optionalInt(row, 'periodId')),
                datePaid: DateTime.parse(_requireString(row, 'datePaid')),
                dateIssued: Value(
                  issuedRaw != null ? DateTime.parse(issuedRaw) : null,
                ),
                dateApplied: DateTime.parse(_requireString(row, 'dateApplied')),
                accountId: _requireInt(row, 'accountId'),
                supplierId: _requireInt(row, 'supplierId'),
                providerId: Value(_optionalInt(row, 'providerId')),
                serviceId: _requireInt(row, 'serviceId'),
                referenceNumber: Value(_optionalString(row, 'referenceNumber')),
                description: Value(_optionalString(row, 'description')),
                amount: _requireDouble(row, 'amount'),
                createdAt:
                    Value(DateTime.parse(_requireString(row, 'createdAt'))),
                updatedAt:
                    Value(DateTime.parse(_requireString(row, 'updatedAt'))),
              ),
            );
      }
    });
  }

  List<Map<String, Object?>> _requireList(
    Map<String, Object?> parent,
    String key,
  ) {
    final value = parent[key];
    if (value is! List<Object?>) {
      throw BackupFormatException('Missing table list "$key".');
    }
    return [
      for (final item in value)
        if (item is Map<String, Object?>)
          item
        else
          throw BackupFormatException('Invalid row entry in table "$key".'),
    ];
  }

  List<Map<String, Object?>> _optionalList(
    Map<String, Object?> parent,
    String key,
  ) {
    if (!parent.containsKey(key)) {
      return const [];
    }
    return _requireList(parent, key);
  }

  int _requireInt(Map<String, Object?> row, String key) {
    final value = row[key];
    if (value is int) {
      return value;
    }
    throw BackupFormatException('Expected integer for "$key".');
  }

  String _requireString(Map<String, Object?> row, String key) {
    final value = row[key];
    if (value is String) {
      return value;
    }
    throw BackupFormatException('Expected string for "$key".');
  }

  double _requireDouble(Map<String, Object?> row, String key) {
    final value = row[key];
    if (value is num) {
      return value.toDouble();
    }
    throw BackupFormatException('Expected number for "$key".');
  }

  String? _optionalString(Map<String, Object?> row, String key) {
    final value = row[key];
    return value is String ? value : null;
  }

  int? _optionalInt(Map<String, Object?> row, String key) {
    final value = row[key];
    return value is int ? value : null;
  }

  double? _optionalDouble(Map<String, Object?> row, String key) {
    final value = row[key];
    return value is num ? value.toDouble() : null;
  }

  bool? _optionalBool(Map<String, Object?> row, String key) {
    final value = row[key];
    return value is bool ? value : null;
  }
}
