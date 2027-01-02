import '../../../../l10n/generated/app_localizations.dart';
import '../../domain/superannuation_models.dart';

/// Localised display-label helpers for Superannuation Tracker enums.
abstract final class SuperL10nHelpers {
  static String phaseLabel(AppLocalizations l10n, SuperAccountPhase phase) {
    return switch (phase) {
      SuperAccountPhase.accumulation => l10n.superPhaseAccumulation,
      SuperAccountPhase.ttr => l10n.superPhaseTtr,
      SuperAccountPhase.pension => l10n.superPhasePension,
    };
  }

  static String nominationTypeLabel(
    AppLocalizations l10n,
    SuperNominationType type,
  ) {
    return switch (type) {
      SuperNominationType.bindingLapsing => l10n.superNomTypeBindingLapsing,
      SuperNominationType.bindingNonLapsing =>
        l10n.superNomTypeBindingNonLapsing,
      SuperNominationType.nonBinding => l10n.superNomTypeNonBinding,
      SuperNominationType.reversionaryPension => l10n.superNomTypeReversionary,
      SuperNominationType.none => l10n.superNomTypeNone,
    };
  }

  static String relationshipLabel(
    AppLocalizations l10n,
    SuperBeneficiaryRelationship rel,
  ) {
    return switch (rel) {
      SuperBeneficiaryRelationship.spouse => l10n.superNomRelSpouse,
      SuperBeneficiaryRelationship.child => l10n.superNomRelChild,
      SuperBeneficiaryRelationship.financialDependant =>
        l10n.superNomRelFinancial,
      SuperBeneficiaryRelationship.interdependency =>
        l10n.superNomRelInterdependency,
      SuperBeneficiaryRelationship.legalPersonalRepresentative =>
        l10n.superNomRelLpr,
    };
  }

  static String metricLabel(AppLocalizations l10n, SuperChartMetric metric) {
    return switch (metric) {
      SuperChartMetric.closingBalance => l10n.superMetricClosingBalance,
      SuperChartMetric.withdrawalBenefit => l10n.superMetricWithdrawalBenefit,
      SuperChartMetric.salary => l10n.superMetricSalary,
      SuperChartMetric.paymentsIn => l10n.superMetricPaymentsIn,
      SuperChartMetric.paymentsOut => l10n.superMetricPaymentsOut,
      SuperChartMetric.insurancePremiums => l10n.superMetricInsurance,
      SuperChartMetric.fixedCosts => l10n.superMetricFixedCosts,
      SuperChartMetric.netTax => l10n.superMetricNetTax,
      SuperChartMetric.investmentEarnings => l10n.superMetricEarnings,
      SuperChartMetric.cumulativePaymentsIn => l10n.superMetricCumulIn,
      SuperChartMetric.cumulativeEarnings => l10n.superMetricCumulEarnings,
      SuperChartMetric.deathBenefit => l10n.superMetricDeathBenefit,
      SuperChartMetric.tpdBenefit => l10n.superMetricTpdBenefit,
      SuperChartMetric.incomeProtection => l10n.superMetricIncomeProtection,
      SuperChartMetric.returnBeforeCostsPct => l10n.superMetricReturnBefore,
      SuperChartMetric.returnAfterCostsPct => l10n.superMetricReturnAfter,
      SuperChartMetric.balanceGrowthPct => l10n.superMetricBalanceGrowth,
      SuperChartMetric.allTimeAvgPct => l10n.superMetricAllTimeAvg,
      SuperChartMetric.rollingAvgPct => l10n.superMetricRollingAvg,
      SuperChartMetric.cagrPct => l10n.superMetricCagr,
      SuperChartMetric.salaryGrowthPct => l10n.superMetricSalaryGrowth,
    };
  }

  static String rangeLabel(AppLocalizations l10n, SuperChartRange range) {
    return switch (range) {
      SuperChartRange.all => l10n.superChartRangeAll,
      SuperChartRange.threeYears => l10n.superChartRange3y,
      SuperChartRange.fiveYears => l10n.superChartRange5y,
      SuperChartRange.tenYears => l10n.superChartRange10y,
    };
  }
}
