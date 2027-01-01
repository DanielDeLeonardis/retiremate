import 'dart:convert';

import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';
import '../../../core/interfaces/bank_statement_parser.dart';
import '../data/income_expense_dao.dart';
import 'bank_statement_pipeline.dart';

/// Result returned when staging or re-running a bank statement processing
/// period.
class StagedPeriodSummary {
  const StagedPeriodSummary({
    required this.period,
    required this.pipelineResult,
  });

  final ProcessingPeriodRow period;
  final PipelineRunResult pipelineResult;
}

/// Orchestrates staging, idempotent re-running, and transactional final commit
/// of bank statement batches into the canonical ledger (`FR-REV-02` – `FR-REV-03`).
class BankStatementService {
  const BankStatementService(this._dao);

  final IncomeExpenseDao _dao;

  /// Suggests the next processing month based on the latest finalised period.
  Future<({DateTime startDate, DateTime endDate})> suggestNextPeriod({
    DateTime? now,
  }) async {
    final latest = await _dao.getLatestFinalisedPeriod();
    return BankStatementPipeline.suggestNextPeriod(
      latestFinalisedPeriod: latest,
      now: now,
    );
  }

  /// Stores [rawTransactions] under the `(startDate, endDate)` processing
  /// period and executes the 9-stage pipeline to populate `staged_transactions`.
  ///
  /// Throws a [StateError] if a finalised period already exists for the exact
  /// same `(startDate, endDate)` window (`TD-27`) to prevent duplicate commits.
  Future<StagedPeriodSummary> stageStatements({
    required DateTime startDate,
    required DateTime endDate,
    required List<RawBankTransaction> rawTransactions,
    DateTime? now,
  }) async {
    await _dao.ensureUnknownReferences();
    final normStart = DateTime(startDate.year, startDate.month, startDate.day);
    final normEnd = DateTime(endDate.year, endDate.month, endDate.day);
    final existingPeriods = await _dao.getAllProcessingPeriods();
    for (final p in existingPeriods) {
      if (p.startDate == normStart &&
          p.endDate == normEnd &&
          p.status == ProcessingPeriodStatus.finalised.name) {
        throw StateError(
          'Processing period ${normStart.toIso8601String().substring(0, 10)} – '
          '${normEnd.toIso8601String().substring(0, 10)} is already finalised '
          'and cannot be re-staged.',
        );
      }
    }
    final period = await _dao.upsertProcessingPeriod(
      startDate: startDate,
      endDate: endDate,
      status: ProcessingPeriodStatus.inReview,
      processedAt: now,
    );

    final rawCompanions = <StagedRawTransactionsCompanion>[
      for (var i = 0; i < rawTransactions.length; i++)
        StagedRawTransactionsCompanion.insert(
          periodId: period.id,
          rawRowIndex: i,
          transactionDate: DateTime(
            rawTransactions[i].date.year,
            rawTransactions[i].date.month,
            rawTransactions[i].date.day,
          ),
          amount: rawTransactions[i].amount,
          accountNumber: rawTransactions[i].accountNumber.trim(),
          transactionType: rawTransactions[i].transactionType,
          transactionDetails: rawTransactions[i].transactionDetails,
          balance: Value(rawTransactions[i].balance),
          category: Value(rawTransactions[i].category),
          merchantName: Value(rawTransactions[i].merchantName),
          processedOn: Value(rawTransactions[i].processedOn),
        ),
    ];
    await _dao.replaceStagedRawTransactions(period.id, rawCompanions);

    return rerunPeriod(period.id, now: now);
  }

  /// Idempotently re-runs the 9-stage pipeline for [periodId] using the latest
  /// database accounts, drop rules, mapping rules, and split rules without
  /// duplicating rows.
  Future<StagedPeriodSummary> rerunPeriod(
    int periodId, {
    DateTime? now,
  }) async {
    final periods = await _dao.getAllProcessingPeriods();
    final period = periods.firstWhere(
      (p) => p.id == periodId,
      orElse: () =>
          throw StateError('Processing period $periodId does not exist.'),
    );

    final rawRows = await _dao.getStagedRawTransactions(periodId);
    final rawTransactions = [
      for (final r in rawRows)
        RawBankTransaction(
          date: r.transactionDate,
          amount: r.amount,
          accountNumber: r.accountNumber,
          transactionType: r.transactionType,
          transactionDetails: r.transactionDetails,
          balance: r.balance,
          category: r.category,
          merchantName: r.merchantName,
          processedOn: r.processedOn,
        ),
    ];

    final accounts = await _dao.getAllAccounts();
    final dropRules = await _dao.getAllDropRules();
    final mappingRules = await _dao.getAllMappingRules();
    final splitRules = await _dao.getAllSplitRulesWithLines();

    final result = BankStatementPipeline.process(
      startDate: period.startDate,
      endDate: period.endDate,
      rawTransactions: rawTransactions,
      accounts: accounts,
      dropRules: dropRules,
      mappingRules: mappingRules,
      splitRules: splitRules,
    );

    final stagedCompanions = <StagedTransactionsCompanion>[
      for (final row in result.stagedRows)
        StagedTransactionsCompanion.insert(
          periodId: periodId,
          rawRowIndex: row.rawRowIndex,
          splitLineIndex: Value(row.splitLineIndex),
          datePaid: row.datePaid,
          rawAccountNumber: row.rawAccountNumber,
          transactionType: row.transactionType,
          transactionDetails: row.transactionDetails,
          merchantName: Value(row.merchantName),
          category: Value(row.category),
          rawAmount: row.rawAmount,
          balance: Value(row.balance),
          processedOn: Value(row.processedOn),
          accountId: Value(row.accountId),
          supplierId: Value(row.supplierId),
          providerId: Value(row.providerId),
          serviceId: Value(row.serviceId),
          mappingRuleId: Value(row.mappingRuleId),
          description: Value(row.description),
          amount: row.amount,
          isDropped: Value(row.isDropped),
          isUnmapped: Value(row.isUnmapped),
          needsManualReview: Value(row.needsManualReview),
          isSplitChild: Value(row.isSplitChild),
        ),
    ];
    await _dao.replaceStagedTransactions(periodId, stagedCompanions);

    final updatedPeriod = await _dao.upsertProcessingPeriod(
      startDate: period.startDate,
      endDate: period.endDate,
      status: period.status == ProcessingPeriodStatus.finalised.name
          ? ProcessingPeriodStatus.finalised
          : ProcessingPeriodStatus.inReview,
      processedAt: now,
      eomBalancesJson: jsonEncode(result.eomBalancesByAccountNumber),
    );

    return StagedPeriodSummary(
      period: updatedPeriod,
      pipelineResult: result,
    );
  }

  /// Atomically commits all non-dropped staged rows for [periodId] into
  /// `transactions` and marks the period `finalised`, preventing accidental
  /// duplicate commits. Returns the number of committed transactions.
  Future<int> commitPeriod(int periodId, {DateTime? now}) async {
    final periods = await _dao.getAllProcessingPeriods();
    final period = periods.firstWhere(
      (p) => p.id == periodId,
      orElse: () =>
          throw StateError('Processing period $periodId does not exist.'),
    );
    if (period.status == ProcessingPeriodStatus.finalised.name) {
      throw StateError(
        'Processing period $periodId is already finalised and cannot be committed twice.',
      );
    }

    final unknown = await _dao.ensureUnknownReferences();
    final staged = await _dao.getStagedTransactions(periodId);
    final toCommit = staged.where((r) => !r.isDropped).toList();
    final timestamp = now ?? DateTime.now();

    return _dao.transaction(() async {
      var inserted = 0;
      for (final row in toCommit) {
        await _dao.saveTransaction(
          periodId: periodId,
          datePaid: row.datePaid,
          accountId: row.accountId ?? unknown.accountId,
          supplierId: row.supplierId ?? unknown.supplierId,
          providerId: row.providerId,
          serviceId: row.serviceId ?? unknown.serviceId,
          referenceNumber: row.referenceNumber,
          description: row.description,
          amount: row.amount,
          now: timestamp,
        );
        inserted++;
      }

      await _dao.upsertProcessingPeriod(
        startDate: period.startDate,
        endDate: period.endDate,
        status: ProcessingPeriodStatus.finalised,
        processedAt: period.processedAt,
        finalisedAt: timestamp,
        eomBalancesJson: period.eomBalancesJson,
      );
      return inserted;
    });
  }
}
