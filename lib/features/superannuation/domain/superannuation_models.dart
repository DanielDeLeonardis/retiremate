/// Account phase in the Australian superannuation system (`FR-SUP-01`).
enum SuperAccountPhase {
  accumulation,
  ttr,
  pension;

  static SuperAccountPhase fromStorage(String raw) {
    return SuperAccountPhase.values.firstWhere(
      (v) => v.name == raw,
      orElse: () => SuperAccountPhase.accumulation,
    );
  }
}

/// Australian superannuation death benefit nomination types (`FR-SUP-01`).
enum SuperNominationType {
  bindingLapsing,
  bindingNonLapsing,
  nonBinding,
  reversionaryPension,
  none;

  bool get requiresBeneficiaries => this != SuperNominationType.none;

  bool get isLapsing => this == SuperNominationType.bindingLapsing;

  static SuperNominationType fromStorage(String raw) {
    return SuperNominationType.values.firstWhere(
      (v) => v.name == raw,
      orElse: () => SuperNominationType.none,
    );
  }
}

/// Relationship categories recognised under the SIS Act & ATO death benefit
/// rules (`FR-SUP-01`).
enum SuperBeneficiaryRelationship {
  spouse,
  child,
  financialDependant,
  interdependency,
  legalPersonalRepresentative;

  static SuperBeneficiaryRelationship fromStorage(String raw) {
    return SuperBeneficiaryRelationship.values.firstWhere(
      (v) => v.name == raw,
      orElse: () => SuperBeneficiaryRelationship.spouse,
    );
  }
}

/// Alert state returned by nomination expiry & completeness evaluation.
enum SuperNominationAlertLevel {
  ok,
  expiringSoon,
  expired,
  missing,
}

/// Selectable time-series metrics for the dynamic Superannuation chart
/// (`FR-SUP-03`).
enum SuperChartMetric {
  closingBalance(isPercent: false),
  withdrawalBenefit(isPercent: false),
  salary(isPercent: false),
  paymentsIn(isPercent: false),
  paymentsOut(isPercent: false),
  insurancePremiums(isPercent: false),
  fixedCosts(isPercent: false),
  netTax(isPercent: false),
  investmentEarnings(isPercent: false),
  cumulativePaymentsIn(isPercent: false),
  cumulativeEarnings(isPercent: false),
  deathBenefit(isPercent: false),
  tpdBenefit(isPercent: false),
  incomeProtection(isPercent: false),
  returnBeforeCostsPct(isPercent: true),
  returnAfterCostsPct(isPercent: true),
  balanceGrowthPct(isPercent: true),
  allTimeAvgPct(isPercent: true),
  rollingAvgPct(isPercent: true),
  cagrPct(isPercent: true),
  salaryGrowthPct(isPercent: true);

  const SuperChartMetric({required this.isPercent});

  final bool isPercent;
}

/// Time-range filter presets for Superannuation charts (`FR-SUP-03`).
enum SuperChartRange {
  all,
  threeYears,
  fiveYears,
  tenYears,
}

/// Standard Australian superannuation investment option presets (`FR-SUP-01`).
const List<String> kSuperInvestmentCategories = [
  'High Growth',
  'Growth',
  'Balanced',
  'Conservative',
  'Indexed',
  'Cash',
];

/// Input model for creating or updating a superannuation account (`FR-SUP-01`).
class SuperAccountInput {
  const SuperAccountInput({
    this.memberId,
    required this.fundName,
    required this.accountName,
    this.accountNumber,
    this.phase = SuperAccountPhase.accumulation,
    this.taxFreeComponent,
    this.taxableComponent,
    this.isActive = true,
    this.notes,
  });

  final int? memberId;
  final String fundName;
  final String accountName;
  final String? accountNumber;
  final SuperAccountPhase phase;
  final double? taxFreeComponent;
  final double? taxableComponent;
  final bool isActive;
  final String? notes;
}

/// Single investment option allocation within a strategy snapshot (`FR-SUP-01`).
class SuperInvestmentAllocationInput {
  const SuperInvestmentAllocationInput({
    required this.categoryName,
    required this.allocationPct,
    this.notes,
  });

  final String categoryName;
  final double allocationPct;
  final String? notes;
}

/// Single beneficiary row within a death benefit nomination (`FR-SUP-01`).
class SuperBeneficiaryInput {
  const SuperBeneficiaryInput({
    required this.beneficiaryName,
    required this.relationship,
    required this.isTaxDependant,
    required this.allocationPct,
  });

  final String beneficiaryName;
  final SuperBeneficiaryRelationship relationship;
  final bool isTaxDependant;
  final double allocationPct;
}

/// Input model for saving a death benefit nomination and its beneficiaries.
class SuperNominationInput {
  const SuperNominationInput({
    required this.accountId,
    required this.nominationType,
    this.effectiveDate,
    this.expiryDate,
    this.notes,
    this.beneficiaries = const [],
  });

  final int accountId;
  final SuperNominationType nominationType;
  final DateTime? effectiveDate;
  final DateTime? expiryDate;
  final String? notes;
  final List<SuperBeneficiaryInput> beneficiaries;
}

/// Input model for creating or updating a superannuation statement (`FR-SUP-02`).
class SuperStatementInput {
  const SuperStatementInput({
    required this.accountId,
    required this.statementDate,
    this.salaryAmount,
    required this.openingBalance,
    this.paymentsIn = 0.0,
    this.employerSgIn,
    this.salarySacrificeIn,
    this.personalConcessionalIn,
    this.personalNonConcessionalIn,
    this.downsizerIn,
    this.govCoContributionIn,
    this.paymentsOut = 0.0,
    this.insurancePremiums = 0.0,
    this.fixedCosts = 0.0,
    this.netTax = 0.0,
    this.investmentEarnings = 0.0,
    this.withdrawalBenefit,
    this.deathBenefit,
    this.tpdBenefit,
    this.deathInsuredAmount,
    this.tpdInsuredAmount,
    this.incomeProtectionBenefit,
    this.incomeProtectionNotes,
    this.notes,
  });

  final int accountId;
  final DateTime statementDate;
  final double? salaryAmount;
  final double openingBalance;
  final double paymentsIn;
  final double? employerSgIn;
  final double? salarySacrificeIn;
  final double? personalConcessionalIn;
  final double? personalNonConcessionalIn;
  final double? downsizerIn;
  final double? govCoContributionIn;
  final double paymentsOut;
  final double insurancePremiums;
  final double fixedCosts;
  final double netTax;
  final double investmentEarnings;
  final double? withdrawalBenefit;
  final double? deathBenefit;
  final double? tpdBenefit;
  final double? deathInsuredAmount;
  final double? tpdInsuredAmount;
  final double? incomeProtectionBenefit;
  final String? incomeProtectionNotes;
  final String? notes;
}
