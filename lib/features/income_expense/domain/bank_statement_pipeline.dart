import '../../../core/database/app_database.dart';
import '../../../core/interfaces/bank_statement_parser.dart';
import '../data/income_expense_dao.dart';

/// Output row produced by [BankStatementPipeline] ready for staging persistence.
class ProcessedStagedRow {
  const ProcessedStagedRow({
    required this.rawRowIndex,
    required this.splitLineIndex,
    required this.datePaid,
    required this.rawAccountNumber,
    required this.transactionType,
    required this.transactionDetails,
    required this.rawAmount,
    required this.amount,
    required this.isDropped,
    required this.isUnmapped,
    required this.needsManualReview,
    required this.isSplitChild,
    this.merchantName,
    this.category,
    this.balance,
    this.processedOn,
    this.accountId,
    this.supplierId,
    this.providerId,
    this.serviceId,
    this.mappingRuleId,
    this.description,
  });

  final int rawRowIndex;
  final int splitLineIndex;
  final DateTime datePaid;
  final String rawAccountNumber;
  final String transactionType;
  final String transactionDetails;
  final String? merchantName;
  final String? category;
  final double rawAmount;
  final double? balance;
  final DateTime? processedOn;
  final int? accountId;
  final int? supplierId;
  final int? providerId;
  final int? serviceId;
  final int? mappingRuleId;
  final String? description;
  final double amount;
  final bool isDropped;
  final bool isUnmapped;
  final bool needsManualReview;
  final bool isSplitChild;
}

/// Complete deterministic output of [BankStatementPipeline.process].
class PipelineRunResult {
  const PipelineRunResult({
    required this.startDate,
    required this.endDate,
    required this.rowsInWindowCount,
    required this.stagedRows,
    required this.eomBalancesByAccountNumber,
    required this.unrecognisedAccountNumbers,
  });

  final DateTime startDate;
  final DateTime endDate;
  final int rowsInWindowCount;
  final List<ProcessedStagedRow> stagedRows;

  /// Map of `accountNumber -> closingBalance` (nullable when an account had no
  /// transactions during the period, matching `distribute.py` Stage 4).
  final Map<String, double?> eomBalancesByAccountNumber;
  final Set<String> unrecognisedAccountNumbers;

  int get finalCount => stagedRows.where((r) => !r.isDropped).length;
  int get droppedCount => stagedRows.where((r) => r.isDropped).length;
  int get unmappedCount =>
      stagedRows.where((r) => !r.isDropped && r.isUnmapped).length;
  int get manualReviewCount =>
      stagedRows.where((r) => !r.isDropped && r.needsManualReview).length;
}

/// Pure, deterministic 9-stage Dart port of `distribute.py` (`FR-REV-02`),
/// enforcing RetireMate's canonical **Income `+` / Expenses `-`** sign
/// convention without legacy `amount * -1` inversion.
abstract final class BankStatementPipeline {
  /// Stage 1: Suggests the next calendar month following [latestFinalisedPeriod]
  /// (or the previous completed calendar month relative to [now] if none exist).
  static ({DateTime startDate, DateTime endDate}) suggestNextPeriod({
    ProcessingPeriodRow? latestFinalisedPeriod,
    DateTime? now,
  }) {
    if (latestFinalisedPeriod != null) {
      final base = latestFinalisedPeriod.startDate;
      final nextStart = DateTime(base.year, base.month + 1, 1);
      final nextEnd = DateTime(nextStart.year, nextStart.month + 1, 0);
      return (startDate: nextStart, endDate: nextEnd);
    }
    final reference = now ?? DateTime.now();
    final prevStart = DateTime(reference.year, reference.month - 1, 1);
    final prevEnd = DateTime(prevStart.year, prevStart.month + 1, 0);
    return (startDate: prevStart, endDate: prevEnd);
  }

  /// Executes Stages 2–9 deterministically against the provided reference data
  /// and rule sets.
  static PipelineRunResult process({
    required DateTime startDate,
    required DateTime endDate,
    required List<RawBankTransaction> rawTransactions,
    required List<AccountRow> accounts,
    required List<DropTransactionRuleRow> dropRules,
    required List<TransactionMappingRuleRow> mappingRules,
    required List<SplitRuleWithLines> splitRules,
  }) {
    final normStart = DateTime(startDate.year, startDate.month, startDate.day);
    final normEnd = DateTime(endDate.year, endDate.month, endDate.day);

    // Stage 3: Strict inclusive date-window filter.
    final filtered = <({int rawIndex, RawBankTransaction txn})>[];
    for (var i = 0; i < rawTransactions.length; i++) {
      final txn = rawTransactions[i];
      final d = DateTime(txn.date.year, txn.date.month, txn.date.day);
      if (!d.isBefore(normStart) && !d.isAfter(normEnd)) {
        filtered.add((rawIndex: i, txn: txn));
      }
    }

    // Build account lookup by trimmed account number.
    final accountsByNumber = <String, AccountRow>{
      for (final a in accounts)
        if (!a.isSystemUnknown) a.accountNumber.trim(): a,
    };

    // Stage 4: EOM balance extraction per account.
    // NAB exports are reverse-chronological, so the first transaction on the
    // latest date for each account carries the month-end closing balance.
    final eomBalances = <String, double?>{
      for (final a in accounts)
        if (!a.isSystemUnknown && a.isActive) a.accountNumber.trim(): null,
    };
    final latestDateByAcct = <String, DateTime>{};
    for (final item in filtered) {
      final acctNum = item.txn.accountNumber.trim();
      final bal = item.txn.balance;
      if (bal == null) {
        continue;
      }
      final d = DateTime(
        item.txn.date.year,
        item.txn.date.month,
        item.txn.date.day,
      );
      final prevDate = latestDateByAcct[acctNum];
      if (prevDate == null || d.isAfter(prevDate)) {
        latestDateByAcct[acctNum] = d;
        eomBalances[acctNum] = bal;
      }
    }

    final activeDropRules = dropRules.where((r) => r.isActive).toList();
    final activeMappingRules = mappingRules.where((r) => r.isActive).toList()
      ..sort((a, b) {
        final byPriority = a.priority.compareTo(b.priority);
        return byPriority != 0 ? byPriority : a.id.compareTo(b.id);
      });
    final splitsByMappingId = <int, List<SplitRuleWithLines>>{};
    for (final s in splitRules) {
      if (!s.rule.isActive) {
        continue;
      }
      splitsByMappingId.putIfAbsent(s.rule.mappingRuleId, () => []).add(s);
    }

    final unrecognisedAccounts = <String>{};
    final staged = <ProcessedStagedRow>[];

    for (final item in filtered) {
      final txn = item.txn;
      final acctNum = txn.accountNumber.trim();

      // Stage 5: Account mapping.
      final account = accountsByNumber[acctNum];
      if (account == null) {
        unrecognisedAccounts.add(acctNum);
      }

      // Stage 6: Drop flagging.
      final isDropped = _matchesAnyDropRule(txn, activeDropRules);

      // Stage 7: Transaction mapping (first match in priority order wins).
      final matchedRule = _findMatchingRule(
        txn: txn,
        accountId: account?.id,
        rules: activeMappingRules,
      );

      final isUnmapped = matchedRule == null;

      // Stage 8: Transaction splitting on (mappingRuleId, canonical amount).
      SplitRuleWithLines? matchedSplit;
      if (!isDropped && matchedRule != null) {
        final candidates = splitsByMappingId[matchedRule.id];
        if (candidates != null) {
          for (final candidate in candidates) {
            if ((txn.amount - candidate.rule.matchAmount).abs() <=
                candidate.rule.tolerance) {
              matchedSplit = candidate;
              break;
            }
          }
        }
      }

      if (matchedSplit != null && matchedSplit.lines.isNotEmpty) {
        final lines = matchedSplit.lines;
        for (var lineIdx = 0; lineIdx < lines.length; lineIdx++) {
          final line = lines[lineIdx];
          staged.add(
            ProcessedStagedRow(
              rawRowIndex: item.rawIndex,
              splitLineIndex: lineIdx,
              datePaid: DateTime(txn.date.year, txn.date.month, txn.date.day),
              rawAccountNumber: acctNum,
              transactionType: txn.transactionType,
              transactionDetails: txn.transactionDetails,
              merchantName: txn.merchantName,
              category: txn.category,
              rawAmount: txn.amount,
              balance: txn.balance,
              processedOn: txn.processedOn,
              accountId: account?.id,
              supplierId: line.supplierIdOverride ?? matchedRule!.supplierId,
              providerId: matchedRule!.providerId,
              serviceId: line.serviceId ?? matchedRule.serviceId,
              mappingRuleId: matchedRule.id,
              description:
                  line.descriptionOverride ?? matchedRule.defaultDescription,
              amount: line.splitAmount ?? txn.amount,
              isDropped: false,
              isUnmapped: false,
              needsManualReview:
                  line.manualReviewOverride ?? matchedRule.manualReviewFlag,
              isSplitChild: lines.length > 1,
            ),
          );
        }
      } else {
        staged.add(
          ProcessedStagedRow(
            rawRowIndex: item.rawIndex,
            splitLineIndex: 0,
            datePaid: DateTime(txn.date.year, txn.date.month, txn.date.day),
            rawAccountNumber: acctNum,
            transactionType: txn.transactionType,
            transactionDetails: txn.transactionDetails,
            merchantName: txn.merchantName,
            category: txn.category,
            rawAmount: txn.amount,
            balance: txn.balance,
            processedOn: txn.processedOn,
            accountId: account?.id,
            supplierId: matchedRule?.supplierId,
            providerId: matchedRule?.providerId,
            serviceId: matchedRule?.serviceId,
            mappingRuleId: matchedRule?.id,
            description: matchedRule?.defaultDescription,
            amount: txn.amount,
            isDropped: isDropped,
            isUnmapped: isUnmapped,
            needsManualReview: matchedRule?.manualReviewFlag ?? false,
            isSplitChild: false,
          ),
        );
      }
    }

    // Stage 9: Sort chronologically by (datePaid, accountNumber, rawRowIndex, splitLineIndex).
    staged.sort((a, b) {
      final byDate = a.datePaid.compareTo(b.datePaid);
      if (byDate != 0) return byDate;
      final byAcct = a.rawAccountNumber.compareTo(b.rawAccountNumber);
      if (byAcct != 0) return byAcct;
      final byRaw = a.rawRowIndex.compareTo(b.rawRowIndex);
      if (byRaw != 0) return byRaw;
      return a.splitLineIndex.compareTo(b.splitLineIndex);
    });

    return PipelineRunResult(
      startDate: normStart,
      endDate: normEnd,
      rowsInWindowCount: filtered.length,
      stagedRows: List<ProcessedStagedRow>.unmodifiable(staged),
      eomBalancesByAccountNumber:
          Map<String, double?>.unmodifiable(eomBalances),
      unrecognisedAccountNumbers:
          Set<String>.unmodifiable(unrecognisedAccounts),
    );
  }

  static bool _matchesAnyDropRule(
    RawBankTransaction txn,
    List<DropTransactionRuleRow> rules,
  ) {
    final typeVal = txn.transactionType.trim();
    final catVal = (txn.category ?? '').trim();

    for (final rule in rules) {
      final typePat = rule.transactionTypePattern.trim();
      final catPat = rule.categoryPattern.trim();
      final mode = rule.matchMode;

      final typeMatches = _matchField(typeVal, typePat, mode);
      final catMatches = catPat.isEmpty
          ? (mode == RuleMatchMode.exact.name ? catVal.isEmpty : true)
          : _matchField(catVal, catPat, mode);
      if (typeMatches && catMatches) {
        return true;
      }
    }
    return false;
  }

  static bool _matchField(String value, String pattern, String mode) {
    if (mode == RuleMatchMode.contains.name) {
      return value.toLowerCase().contains(pattern.toLowerCase());
    }
    if (mode == RuleMatchMode.regex.name) {
      try {
        return RegExp(pattern, caseSensitive: false).hasMatch(value);
      } on FormatException {
        return false;
      }
    }
    // Default: exact match (case-insensitive trimmed).
    return value.toLowerCase() == pattern.toLowerCase();
  }

  static TransactionMappingRuleRow? _findMatchingRule({
    required RawBankTransaction txn,
    required int? accountId,
    required List<TransactionMappingRuleRow> rules,
  }) {
    final acctStr = txn.accountNumber.trim().toLowerCase();
    final detailsStr = txn.transactionDetails.toLowerCase();
    final merchantStr = (txn.merchantName ?? '').toLowerCase();

    for (final rule in rules) {
      final hasAcct = rule.accountId != null ||
          (rule.accountNumberPattern != null &&
              rule.accountNumberPattern!.trim().isNotEmpty);
      final hasDetails = rule.transactionDetailsPattern != null &&
          rule.transactionDetailsPattern!.trim().isNotEmpty;
      final hasMerchant = rule.merchantNamePattern != null &&
          rule.merchantNamePattern!.trim().isNotEmpty;

      // Skip rules with zero populated criteria (safety guard).
      if (!hasAcct && !hasDetails && !hasMerchant) {
        continue;
      }

      if (hasAcct) {
        final byId = rule.accountId != null && rule.accountId == accountId;
        final byPattern = rule.accountNumberPattern != null &&
            rule.accountNumberPattern!.trim().isNotEmpty &&
            acctStr.contains(rule.accountNumberPattern!.trim().toLowerCase());
        if (!byId && !byPattern) {
          continue;
        }
      }

      if (hasDetails &&
          !detailsStr
              .contains(rule.transactionDetailsPattern!.trim().toLowerCase())) {
        continue;
      }

      if (hasMerchant &&
          !merchantStr
              .contains(rule.merchantNamePattern!.trim().toLowerCase())) {
        continue;
      }

      return rule;
    }
    return null;
  }
}
