import 'dart:math' as math;

import '../../../core/database/app_database.dart';
import '../data/superannuation_dao.dart';
import 'superannuation_models.dart';

/// Fully computed superannuation statement row containing every derived metric
/// matching `Superannuation Statement Summary.xlsx` (`Detail` worksheet) plus
/// configurable rolling averages and CAGR (`FR-SUP-02`).
class SuperComputedStatement {
  const SuperComputedStatement({
    required this.statement,
    required this.computedClosingBalance,
    required this.effectiveWithdrawalBenefit,
    required this.reconciliationVariance,
    required this.salaryAmountIncrease,
    required this.salaryPctIncrease,
    required this.salaryCumulativePctIncrease,
    required this.salaryCagrPct,
    required this.withdrawalAmountIncrease,
    required this.withdrawalCumulativeAmountIncrease,
    required this.withdrawalPctIncrease,
    required this.withdrawalAllTimeAvgPctIncrease,
    required this.withdrawalRollingAvgPctIncrease,
    required this.withdrawalCumulativePctIncrease,
    required this.withdrawalCagrPct,
    required this.returnBeforeCostsPct,
    required this.returnAfterCostsPct,
    required this.cumulativePaymentsIn,
    required this.cumulativeInvestmentEarnings,
    required this.cumulativeFeesAndInsurance,
  });

  final SuperStatementRow statement;

  /// `Opening + In + Out + Insurance + Fixed + Net Tax + Earnings`.
  final double computedClosingBalance;

  /// Reported withdrawal benefit, falling back to [computedClosingBalance].
  final double effectiveWithdrawalBenefit;

  /// `computedClosingBalance - effectiveWithdrawalBenefit` (rounded to cents).
  final double reconciliationVariance;

  bool get hasReconciliationWarning => reconciliationVariance.abs() > 0.01;

  final double? salaryAmountIncrease;
  final double? salaryPctIncrease;
  final double? salaryCumulativePctIncrease;
  final double? salaryCagrPct;

  final double withdrawalAmountIncrease;
  final double withdrawalCumulativeAmountIncrease;
  final double? withdrawalPctIncrease;
  final double? withdrawalAllTimeAvgPctIncrease;
  final double? withdrawalRollingAvgPctIncrease;
  final double? withdrawalCumulativePctIncrease;
  final double? withdrawalCagrPct;

  final double? returnBeforeCostsPct;
  final double? returnAfterCostsPct;

  final double cumulativePaymentsIn;
  final double cumulativeInvestmentEarnings;
  final double cumulativeFeesAndInsurance;

  double get totalCostsAndTax => SuperannuationCalculator.roundCents(
        statement.insurancePremiums + statement.fixedCosts + statement.netTax,
      );

  /// Extracts the numeric value for any dynamic [SuperChartMetric] (`FR-SUP-03`).
  double? valueForMetric(SuperChartMetric metric) {
    return switch (metric) {
      SuperChartMetric.closingBalance => computedClosingBalance,
      SuperChartMetric.withdrawalBenefit => effectiveWithdrawalBenefit,
      SuperChartMetric.salary => statement.salaryAmount,
      SuperChartMetric.paymentsIn => statement.paymentsIn,
      SuperChartMetric.paymentsOut => statement.paymentsOut,
      SuperChartMetric.insurancePremiums => statement.insurancePremiums,
      SuperChartMetric.fixedCosts => statement.fixedCosts,
      SuperChartMetric.netTax => statement.netTax,
      SuperChartMetric.investmentEarnings => statement.investmentEarnings,
      SuperChartMetric.cumulativePaymentsIn => cumulativePaymentsIn,
      SuperChartMetric.cumulativeEarnings => cumulativeInvestmentEarnings,
      SuperChartMetric.deathBenefit => statement.deathBenefit,
      SuperChartMetric.tpdBenefit => statement.tpdBenefit,
      SuperChartMetric.incomeProtection => statement.incomeProtectionBenefit,
      SuperChartMetric.returnBeforeCostsPct => returnBeforeCostsPct,
      SuperChartMetric.returnAfterCostsPct => returnAfterCostsPct,
      SuperChartMetric.balanceGrowthPct => withdrawalPctIncrease,
      SuperChartMetric.allTimeAvgPct => withdrawalAllTimeAvgPctIncrease,
      SuperChartMetric.rollingAvgPct => withdrawalRollingAvgPctIncrease,
      SuperChartMetric.cagrPct => withdrawalCagrPct,
      SuperChartMetric.salaryGrowthPct => salaryPctIncrease,
    };
  }
}

/// Evaluation of a superannuation account's active death benefit nomination
/// (`FR-SUP-01`).
class SuperNominationEvaluation {
  const SuperNominationEvaluation({
    required this.nominationType,
    required this.alertLevel,
    required this.beneficiaryTotalPct,
    required this.isSplitValid,
    this.effectiveDate,
    this.expiryDate,
    this.daysRemaining,
  });

  final SuperNominationType nominationType;
  final SuperNominationAlertLevel alertLevel;
  final double beneficiaryTotalPct;
  final bool isSplitValid;
  final DateTime? effectiveDate;
  final DateTime? expiryDate;
  final int? daysRemaining;
}

/// Latest balance snapshot exposed to downstream **Assets & Liability Tracker**
/// (`Sub-Phase 1.8`) and **Cash Flow Simulator** (`Sub-Phase 1.10`).
class SuperAccountBalanceSnapshot {
  const SuperAccountBalanceSnapshot({
    required this.accountId,
    required this.fundName,
    required this.accountName,
    required this.phase,
    required this.latestBalance,
    this.latestStatementDate,
    this.memberId,
    this.taxFreeComponent,
    this.taxableComponent,
  });

  final int accountId;
  final String fundName;
  final String accountName;
  final SuperAccountPhase phase;
  final double latestBalance;
  final DateTime? latestStatementDate;
  final int? memberId;
  final double? taxFreeComponent;
  final double? taxableComponent;
}

/// Deterministic superannuation financial math, nomination expiry checks, and
/// strategy split validators (`FR-SUP-01` – `FR-SUP-03`).
abstract final class SuperannuationCalculator {
  /// Rounds [value] to exact Australian cents avoiding `-0.0`.
  static double roundCents(double value) {
    final rounded = (value * 100.0).round() / 100.0;
    return rounded == 0 ? 0.0 : rounded;
  }

  /// Normalises outflow fields (`Payments Out`, `Insurance Premiums`,
  /// `Fixed Costs`) so non-zero positive inputs become negative (`<= 0`).
  static double normaliseOutflow(double value) {
    final rounded = roundCents(value);
    if (rounded > 0) return -rounded;
    return rounded == 0 ? 0.0 : rounded;
  }

  /// Returns `true` when percentage splits sum to `100.0%` within `±0.01%`.
  static bool isAllocationTotalValid(Iterable<double> percentages) {
    final list = percentages.toList();
    if (list.isEmpty) return false;
    final total = list.fold<double>(0.0, (sum, p) => sum + p);
    return (total - 100.0).abs() <= 0.01;
  }

  /// Computes the default 3-year lapsing expiry date for a signed Binding
  /// Lapsing nomination (`FR-SUP-01`).
  static DateTime defaultLapsingExpiryDate(DateTime effectiveDate) {
    return DateTime(
      effectiveDate.year + 3,
      effectiveDate.month,
      effectiveDate.day,
    );
  }

  /// Computes exact Closing Balance matching `SUM(Opening:Earnings)` in
  /// `Superannuation Statement Summary.xlsx`.
  static double computeClosingBalance({
    required double openingBalance,
    required double paymentsIn,
    required double paymentsOut,
    required double insurancePremiums,
    required double fixedCosts,
    required double netTax,
    required double investmentEarnings,
  }) {
    return roundCents(
      openingBalance +
          paymentsIn +
          paymentsOut +
          insurancePremiums +
          fixedCosts +
          netTax +
          investmentEarnings,
    );
  }

  /// Computes Investment Return % Before Costs: `(Earnings / Opening) * 100`.
  static double? computeReturnBeforeCostsPct({
    required double openingBalance,
    required double investmentEarnings,
  }) {
    if (openingBalance <= 0) return null;
    return (investmentEarnings / openingBalance) * 100.0;
  }

  /// Computes Investment Return % After Costs:
  /// `((Insurance + Fixed Costs + Net Tax + Earnings) / Opening) * 100`.
  static double? computeReturnAfterCostsPct({
    required double openingBalance,
    required double insurancePremiums,
    required double fixedCosts,
    required double netTax,
    required double investmentEarnings,
  }) {
    if (openingBalance <= 0) return null;
    return ((insurancePremiums + fixedCosts + netTax + investmentEarnings) /
            openingBalance) *
        100.0;
  }

  /// Computes the complete chronological series of derived statement metrics
  /// for an account, matching `Superannuation Statement Summary.xlsx` (`Detail`)
  /// within `<= $0.01` plus configurable rolling N-period averages & CAGR.
  static List<SuperComputedStatement> computeStatementSeries(
    List<SuperStatementRow> rawStatements, {
    int rollingWindow = 3,
  }) {
    if (rawStatements.isEmpty) return const [];
    final window = math.max(1, rollingWindow);
    final sorted = List<SuperStatementRow>.of(rawStatements)
      ..sort((a, b) {
        final cmp = a.statementDate.compareTo(b.statementDate);
        if (cmp != 0) return cmp;
        return a.id.compareTo(b.id);
      });

    final results = <SuperComputedStatement>[];
    var cumulPaymentsIn = 0.0;
    var cumulEarnings = 0.0;
    var cumulFeesAndIns = 0.0;
    var cumulWithdrawalInc = 0.0;
    var cumulWithdrawalPct = 0.0;
    var cumulSalaryPct = 0.0;
    double? firstPositiveSalary;
    DateTime? firstSalaryDate;
    double? prevSalary;
    double? prevWithdrawal;
    final withdrawalPctHistory = <double>[];

    final firstOpening = sorted.first.openingBalance;
    final firstDate = sorted.first.statementDate;

    for (var i = 0; i < sorted.length; i++) {
      final s = sorted[i];
      final closing = computeClosingBalance(
        openingBalance: s.openingBalance,
        paymentsIn: s.paymentsIn,
        paymentsOut: s.paymentsOut,
        insurancePremiums: s.insurancePremiums,
        fixedCosts: s.fixedCosts,
        netTax: s.netTax,
        investmentEarnings: s.investmentEarnings,
      );
      final withdrawal = s.withdrawalBenefit ?? closing;
      final variance = roundCents(closing - withdrawal);

      // Salary metrics
      double? salInc;
      double? salPct;
      double? salCumulPct;
      double? salCagr;
      final curSal = s.salaryAmount;
      if (curSal != null && curSal > 0) {
        if (prevSalary != null && prevSalary > 0) {
          salInc = roundCents(curSal - prevSalary);
          salPct = (curSal / prevSalary - 1.0) * 100.0;
          cumulSalaryPct += salPct;
          salCumulPct = cumulSalaryPct;
        }
        if (firstPositiveSalary == null) {
          firstPositiveSalary = curSal;
          firstSalaryDate = s.statementDate;
        } else if (firstSalaryDate != null) {
          final years = _yearsBetween(firstSalaryDate, s.statementDate);
          if (years > 0.25) {
            salCagr = (math.pow(curSal / firstPositiveSalary, 1.0 / years) - 1.0) *
                100.0;
          }
        }
        prevSalary = curSal;
      }

      // Withdrawal / Balance growth metrics (Row 0 compares vs Opening Balance;
      // subsequent rows compare vs previous Withdrawal Benefit — matching
      // `Superannuation Statement Summary.xlsx` formulas `F3-N3` & `F4-F3`).
      final double baseForGrowth = i == 0 ? s.openingBalance : prevWithdrawal!;
      final wInc = roundCents(withdrawal - baseForGrowth);
      cumulWithdrawalInc = roundCents(cumulWithdrawalInc + wInc);

      final double? wPct = baseForGrowth > 0
          ? (withdrawal / baseForGrowth - 1.0) * 100.0
          : null;
      double? wAllTimeAvg;
      double? wRollingAvg;
      double? wCumulPct;
      if (wPct != null) {
        withdrawalPctHistory.add(wPct);
        cumulWithdrawalPct += wPct;
        wCumulPct = cumulWithdrawalPct;
        wAllTimeAvg = withdrawalPctHistory.fold<double>(0.0, (a, b) => a + b) /
            withdrawalPctHistory.length;
        final startIdx = math.max(0, withdrawalPctHistory.length - window);
        final slice = withdrawalPctHistory.sublist(startIdx);
        wRollingAvg =
            slice.fold<double>(0.0, (a, b) => a + b) / slice.length;
      }

      double? wCagr;
      if (firstOpening > 0 && withdrawal > 0) {
        final years = i == 0
            ? 1.0
            : math.max(1.0, _yearsBetween(firstDate, s.statementDate) + 1.0);
        wCagr = (math.pow(withdrawal / firstOpening, 1.0 / years) - 1.0) * 100.0;
      }
      prevWithdrawal = withdrawal;

      // Return percentages
      final retBefore = computeReturnBeforeCostsPct(
        openingBalance: s.openingBalance,
        investmentEarnings: s.investmentEarnings,
      );
      final retAfter = computeReturnAfterCostsPct(
        openingBalance: s.openingBalance,
        insurancePremiums: s.insurancePremiums,
        fixedCosts: s.fixedCosts,
        netTax: s.netTax,
        investmentEarnings: s.investmentEarnings,
      );

      // Cumulative totals
      cumulPaymentsIn = roundCents(cumulPaymentsIn + s.paymentsIn);
      cumulEarnings = roundCents(cumulEarnings + s.investmentEarnings);
      cumulFeesAndIns = roundCents(
        cumulFeesAndIns + s.insurancePremiums + s.fixedCosts,
      );

      results.add(
        SuperComputedStatement(
          statement: s,
          computedClosingBalance: closing,
          effectiveWithdrawalBenefit: withdrawal,
          reconciliationVariance: variance,
          salaryAmountIncrease: salInc,
          salaryPctIncrease: salPct,
          salaryCumulativePctIncrease: salCumulPct,
          salaryCagrPct: salCagr,
          withdrawalAmountIncrease: wInc,
          withdrawalCumulativeAmountIncrease: cumulWithdrawalInc,
          withdrawalPctIncrease: wPct,
          withdrawalAllTimeAvgPctIncrease: wAllTimeAvg,
          withdrawalRollingAvgPctIncrease: wRollingAvg,
          withdrawalCumulativePctIncrease: wCumulPct,
          withdrawalCagrPct: wCagr,
          returnBeforeCostsPct: retBefore,
          returnAfterCostsPct: retAfter,
          cumulativePaymentsIn: cumulPaymentsIn,
          cumulativeInvestmentEarnings: cumulEarnings,
          cumulativeFeesAndInsurance: cumulFeesAndIns,
        ),
      );
    }

    return List<SuperComputedStatement>.unmodifiable(results);
  }

  /// Evaluates a nomination's validity and 3-year lapsing expiry status
  /// relative to [now] (`FR-SUP-01`).
  static SuperNominationEvaluation evaluateNomination(
    SuperNominationWithBeneficiaries? active, {
    required DateTime now,
    int warningThresholdDays = 90,
  }) {
    if (active == null) {
      return const SuperNominationEvaluation(
        nominationType: SuperNominationType.none,
        alertLevel: SuperNominationAlertLevel.missing,
        beneficiaryTotalPct: 0.0,
        isSplitValid: false,
      );
    }
    final type = SuperNominationType.fromStorage(
      active.nomination.nominationType,
    );
    if (type == SuperNominationType.none) {
      return const SuperNominationEvaluation(
        nominationType: SuperNominationType.none,
        alertLevel: SuperNominationAlertLevel.missing,
        beneficiaryTotalPct: 0.0,
        isSplitValid: false,
      );
    }

    final totalPct = active.beneficiaries
        .fold<double>(0.0, (sum, b) => sum + b.allocationPct);
    final splitValid =
        active.beneficiaries.isNotEmpty && (totalPct - 100.0).abs() <= 0.01;

    DateTime? expiry = active.nomination.expiryDate;
    if (expiry == null &&
        type.isLapsing &&
        active.nomination.effectiveDate != null) {
      expiry = defaultLapsingExpiryDate(active.nomination.effectiveDate!);
    }

    int? daysRemaining;
    var level = splitValid
        ? SuperNominationAlertLevel.ok
        : SuperNominationAlertLevel.missing;

    if (type.isLapsing && expiry != null) {
      final todayUtc = DateTime.utc(now.year, now.month, now.day);
      final expUtc = DateTime.utc(expiry.year, expiry.month, expiry.day);
      daysRemaining = expUtc.difference(todayUtc).inDays;
      if (daysRemaining < 0) {
        level = SuperNominationAlertLevel.expired;
      } else if (daysRemaining <= warningThresholdDays) {
        level = SuperNominationAlertLevel.expiringSoon;
      }
    }

    return SuperNominationEvaluation(
      nominationType: type,
      alertLevel: level,
      beneficiaryTotalPct: totalPct,
      isSplitValid: splitValid,
      effectiveDate: active.nomination.effectiveDate,
      expiryDate: expiry,
      daysRemaining: daysRemaining,
    );
  }

  /// Extracts the latest computed balance for every active super account for
  /// downstream Assets & Liabilities and Cash Flow Simulator integration.
  static List<SuperAccountBalanceSnapshot> computeLatestAccountBalances(
    List<SuperAccountBundle> bundles,
  ) {
    final snapshots = <SuperAccountBalanceSnapshot>[];
    for (final b in bundles) {
      if (!b.account.isActive) continue;
      final computed = computeStatementSeries(b.statements);
      final latest = computed.isEmpty ? null : computed.last;
      snapshots.add(
        SuperAccountBalanceSnapshot(
          accountId: b.account.id,
          fundName: b.account.fundName,
          accountName: b.account.accountName,
          phase: SuperAccountPhase.fromStorage(b.account.phase),
          latestBalance: latest?.effectiveWithdrawalBenefit ?? 0.0,
          latestStatementDate: latest?.statement.statementDate,
          memberId: b.account.memberId,
          taxFreeComponent: b.account.taxFreeComponent,
          taxableComponent: b.account.taxableComponent,
        ),
      );
    }
    return List<SuperAccountBalanceSnapshot>.unmodifiable(snapshots);
  }

  static double _yearsBetween(DateTime from, DateTime to) {
    final a = DateTime.utc(from.year, from.month, from.day);
    final b = DateTime.utc(to.year, to.month, to.day);
    return b.difference(a).inDays / 365.25;
  }
}
