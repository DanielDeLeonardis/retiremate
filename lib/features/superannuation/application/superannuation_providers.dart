import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/app_database.dart';
import '../../../core/database/database_providers.dart';
import '../../../core/time/clock_provider.dart';
import '../data/superannuation_dao.dart';
import '../domain/legacy_super_importer.dart';
import '../domain/superannuation_calculator.dart';
import '../domain/superannuation_models.dart';

/// Provides the Drift [SuperannuationDao] bound to [appDatabaseProvider].
final superannuationDaoProvider = Provider<SuperannuationDao>((ref) {
  return ref.watch(appDatabaseProvider).superannuationDao;
});

/// Factory creating a [LegacySuperImporter] bound to a specific [accountId].
final legacySuperImporterProvider =
    Provider.family<LegacySuperImporter, int>((ref, accountId) {
  return LegacySuperImporter(
    ref.watch(superannuationDaoProvider),
    accountId: accountId,
    nowProvider: ref.watch(clockProvider),
  );
});

final superAccountsStreamProvider = StreamProvider<List<SuperAccountRow>>((
  ref,
) {
  return ref.watch(superannuationDaoProvider).watchAccounts();
});

final superAllocationsStreamProvider =
    StreamProvider<List<SuperInvestmentAllocationRow>>((ref) {
  return ref.watch(superannuationDaoProvider).watchAllAllocations();
});

final superNominationsStreamProvider =
    StreamProvider<List<SuperDeathNominationRow>>((ref) {
  return ref.watch(superannuationDaoProvider).watchAllNominations();
});

final superBeneficiariesStreamProvider =
    StreamProvider<List<SuperNominationBeneficiaryRow>>((ref) {
  return ref.watch(superannuationDaoProvider).watchAllBeneficiaries();
});

final superStatementsStreamProvider =
    StreamProvider<List<SuperStatementRow>>((ref) {
  return ref.watch(superannuationDaoProvider).watchAllStatements();
});

/// Memoised aggregate stream bundling every superannuation account with its
/// linked household member, investment strategy history, death benefit
/// nominations + beneficiaries, and chronological statements (`FR-SUP-01`).
final superAccountBundlesProvider =
    Provider<AsyncValue<List<SuperAccountBundle>>>((ref) {
  final accountsAsync = ref.watch(superAccountsStreamProvider);
  final allocationsAsync = ref.watch(superAllocationsStreamProvider);
  final nominationsAsync = ref.watch(superNominationsStreamProvider);
  final beneficiariesAsync = ref.watch(superBeneficiariesStreamProvider);
  final statementsAsync = ref.watch(superStatementsStreamProvider);
  final members = ref.watch(householdMembersProvider).valueOrNull ?? const [];

  if (accountsAsync.isLoading ||
      allocationsAsync.isLoading ||
      nominationsAsync.isLoading ||
      beneficiariesAsync.isLoading ||
      statementsAsync.isLoading) {
    return const AsyncLoading();
  }
  if (accountsAsync.hasError) {
    return AsyncError(accountsAsync.error!, accountsAsync.stackTrace!);
  }
  if (allocationsAsync.hasError) {
    return AsyncError(allocationsAsync.error!, allocationsAsync.stackTrace!);
  }
  if (nominationsAsync.hasError) {
    return AsyncError(nominationsAsync.error!, nominationsAsync.stackTrace!);
  }
  if (beneficiariesAsync.hasError) {
    return AsyncError(
      beneficiariesAsync.error!,
      beneficiariesAsync.stackTrace!,
    );
  }
  if (statementsAsync.hasError) {
    return AsyncError(statementsAsync.error!, statementsAsync.stackTrace!);
  }

  final accounts = accountsAsync.valueOrNull ?? const [];
  final allocations = allocationsAsync.valueOrNull ?? const [];
  final nominations = nominationsAsync.valueOrNull ?? const [];
  final beneficiaries = beneficiariesAsync.valueOrNull ?? const [];
  final statements = statementsAsync.valueOrNull ?? const [];

  final memberById = {for (final m in members) m.id: m};
  final benByNomId = <int, List<SuperNominationBeneficiaryRow>>{};
  for (final b in beneficiaries) {
    benByNomId.putIfAbsent(b.nominationId, () => []).add(b);
  }

  final nomByAccountId = <int, List<SuperNominationWithBeneficiaries>>{};
  for (final n in nominations) {
    nomByAccountId.putIfAbsent(n.accountId, () => []).add(
          SuperNominationWithBeneficiaries(
            nomination: n,
            beneficiaries: List<SuperNominationBeneficiaryRow>.unmodifiable(
              benByNomId[n.id] ?? const [],
            ),
          ),
        );
  }

  final allocByAccountId = <int, Map<DateTime, List<SuperInvestmentAllocationRow>>>{};
  for (final a in allocations) {
    final day = DateTime(
      a.effectiveDate.year,
      a.effectiveDate.month,
      a.effectiveDate.day,
    );
    allocByAccountId
        .putIfAbsent(a.accountId, () => {})
        .putIfAbsent(day, () => [])
        .add(a);
  }

  final stmtByAccountId = <int, List<SuperStatementRow>>{};
  for (final s in statements) {
    stmtByAccountId.putIfAbsent(s.accountId, () => []).add(s);
  }

  final bundles = <SuperAccountBundle>[];
  for (final acc in accounts) {
    final dateMap = allocByAccountId[acc.id] ?? const {};
    final dates = dateMap.keys.toList()..sort((a, b) => b.compareTo(a));
    final strategies = [
      for (final d in dates)
        SuperInvestmentStrategySnapshot(
          effectiveDate: d,
          allocations: List<SuperInvestmentAllocationRow>.unmodifiable(
            dateMap[d]!,
          ),
        ),
    ];

    bundles.add(
      SuperAccountBundle(
        account: acc,
        member: acc.memberId == null ? null : memberById[acc.memberId!],
        strategies: List<SuperInvestmentStrategySnapshot>.unmodifiable(
          strategies,
        ),
        nominations: List<SuperNominationWithBeneficiaries>.unmodifiable(
          nomByAccountId[acc.id] ?? const [],
        ),
        statements: List<SuperStatementRow>.unmodifiable(
          stmtByAccountId[acc.id] ?? const [],
        ),
      ),
    );
  }

  return AsyncData(List<SuperAccountBundle>.unmodifiable(bundles));
});

/// Currently selected Superannuation account ID for Statements & Charts tabs.
/// When `null`, defaults to the first active account.
final selectedSuperAccountIdProvider = StateProvider<int?>((ref) => null);

/// Effective selected [SuperAccountBundle] (auto-falling back to the first
/// account if the user has not chosen one or the chosen account was deleted).
final effectiveSuperAccountBundleProvider = Provider<SuperAccountBundle?>((
  ref,
) {
  final bundles = ref.watch(superAccountBundlesProvider).valueOrNull ?? const [];
  if (bundles.isEmpty) return null;
  final selectedId = ref.watch(selectedSuperAccountIdProvider);
  if (selectedId != null) {
    for (final b in bundles) {
      if (b.account.id == selectedId) return b;
    }
  }
  return bundles.first;
});

/// Configurable rolling N-period average window for balance growth (`FR-SUP-02`).
final superRollingWindowProvider = StateProvider<int>((ref) => 3);

/// Computed chronological statement series for the currently selected account.
final selectedSuperComputedStatementsProvider =
    Provider<List<SuperComputedStatement>>((ref) {
  final bundle = ref.watch(effectiveSuperAccountBundleProvider);
  if (bundle == null) return const [];
  final window = ref.watch(superRollingWindowProvider);
  return SuperannuationCalculator.computeStatementSeries(
    bundle.statements,
    rollingWindow: window,
  );
});

/// Selected dynamic metrics for the Superannuation Charts tab (`FR-SUP-03`).
final superSelectedChartMetricsProvider =
    StateProvider<Set<SuperChartMetric>>((ref) {
  return const {SuperChartMetric.closingBalance};
});

/// Selected date-range filter for the Superannuation Charts tab (`FR-SUP-03`).
final superChartRangeProvider =
    StateProvider<SuperChartRange>((ref) => SuperChartRange.all);

/// Filtered computed statements for the Superannuation Charts tab.
final superChartStatementsProvider = Provider<List<SuperComputedStatement>>((
  ref,
) {
  final all = ref.watch(selectedSuperComputedStatementsProvider);
  final range = ref.watch(superChartRangeProvider);
  if (all.isEmpty || range == SuperChartRange.all) return all;

  final latestDate = all.last.statement.statementDate;
  final yearsBack = switch (range) {
    SuperChartRange.threeYears => 3,
    SuperChartRange.fiveYears => 5,
    SuperChartRange.tenYears => 10,
    SuperChartRange.all => 0,
  };
  final cutoff = DateTime(
    latestDate.year - yearsBack,
    latestDate.month,
    latestDate.day,
  );
  return List<SuperComputedStatement>.unmodifiable([
    for (final item in all)
      if (!item.statement.statementDate.isBefore(cutoff)) item,
  ]);
});

/// Downstream provider exposing the latest balance per active super account to
/// **Assets & Liability Tracker** (`Sub-Phase 1.8`) and **Cash Flow Simulator**
/// (`Sub-Phase 1.10`).
final superLatestAccountBalancesProvider =
    Provider<AsyncValue<List<SuperAccountBalanceSnapshot>>>((ref) {
  return ref
      .watch(superAccountBundlesProvider)
      .whenData(SuperannuationCalculator.computeLatestAccountBalances);
});

/// Live KPI summary consumed by Dashboard, Money Hub, Settings, and Accounts
/// overview (`TD-68`).
class SuperHubSummary {
  const SuperHubSummary({
    required this.activeAccountCount,
    required this.totalAccountCount,
    required this.totalBalance,
    required this.nominationAlertCount,
    required this.statementCount,
    this.latestStatementDate,
  });

  final int activeAccountCount;
  final int totalAccountCount;
  final double totalBalance;
  final int nominationAlertCount;
  final int statementCount;
  final DateTime? latestStatementDate;

  int get inactiveAccountCount => totalAccountCount - activeAccountCount;
}

/// Precomputed per-account card view data eliminating calculator calls inside
/// `Widget.build()` (`TD-69`).
class SuperAccountCardViewData {
  const SuperAccountCardViewData({
    required this.bundle,
    required this.latestStatement,
    required this.nominationEvaluation,
  });

  final SuperAccountBundle bundle;
  final SuperComputedStatement? latestStatement;
  final SuperNominationEvaluation nominationEvaluation;
}

/// Controls whether inactive/rolled-over super accounts are displayed on
/// Accounts & Nominations (`TD-68`).
final superShowInactiveAccountsProvider = StateProvider<bool>((ref) => false);

/// Memoised per-account view models for `SuperAccountsTab` (`TD-69`).
final superAccountsViewDataProvider =
    Provider<AsyncValue<List<SuperAccountCardViewData>>>((ref) {
  final bundlesAsync = ref.watch(superAccountBundlesProvider);
  final now = ref.watch(clockProvider)();
  return bundlesAsync.whenData((bundles) {
    final items = <SuperAccountCardViewData>[];
    for (final b in bundles) {
      final computed = SuperannuationCalculator.computeStatementSeries(
        b.statements,
      );
      items.add(
        SuperAccountCardViewData(
          bundle: b,
          latestStatement: computed.isEmpty ? null : computed.last,
          nominationEvaluation: SuperannuationCalculator.evaluateNomination(
            b.currentNomination,
            now: now,
          ),
        ),
      );
    }
    return List<SuperAccountCardViewData>.unmodifiable(items);
  });
});

/// Sort direction for the Statements grid (`true` = newest first, `TD-74`).
final superStatementsSortDescProvider = StateProvider<bool>((ref) => true);

/// Optional statement calendar-year filter for the Statements grid (`TD-74`).
final superStatementsYearFilterProvider = StateProvider<int?>((ref) => null);

/// Available statement years (descending) for the selected super account.
final selectedSuperAvailableYearsProvider = Provider<List<int>>((ref) {
  final computed = ref.watch(selectedSuperComputedStatementsProvider);
  final years = <int>{for (final c in computed) c.statement.statementDate.year}
      .toList()
    ..sort((a, b) => b.compareTo(a));
  return List<int>.unmodifiable(years);
});

/// Filtered and sorted statement list ready for display in `SuperStatementsTab`
/// (`TD-74`).
final selectedSuperDisplayStatementsProvider =
    Provider<List<SuperComputedStatement>>((ref) {
  final computed = ref.watch(selectedSuperComputedStatementsProvider);
  final yearFilter = ref.watch(superStatementsYearFilterProvider);
  final sortDesc = ref.watch(superStatementsSortDescProvider);
  final filtered = yearFilter == null
      ? computed
      : [
          for (final c in computed)
            if (c.statement.statementDate.year == yearFilter) c,
        ];
  final ordered = sortDesc ? filtered.reversed.toList() : filtered.toList();
  return List<SuperComputedStatement>.unmodifiable(ordered);
});

final superHubSummaryProvider = Provider<AsyncValue<SuperHubSummary>>((ref) {
  final viewAsync = ref.watch(superAccountsViewDataProvider);
  return viewAsync.whenData((items) {
    var activeCount = 0;
    var totalBalance = 0.0;
    var alertCount = 0;
    var stmtCount = 0;
    DateTime? latestStatementDate;
    for (final item in items) {
      stmtCount += item.bundle.statements.length;
      if (!item.bundle.account.isActive) continue;
      activeCount++;
      final latest = item.latestStatement;
      if (latest != null) {
        totalBalance += latest.effectiveWithdrawalBenefit;
        final lastDate = latest.statement.statementDate;
        if (latestStatementDate == null ||
            lastDate.isAfter(latestStatementDate)) {
          latestStatementDate = lastDate;
        }
      }
      if (item.nominationEvaluation.alertLevel !=
          SuperNominationAlertLevel.ok) {
        alertCount++;
      }
    }
    return SuperHubSummary(
      activeAccountCount: activeCount,
      totalAccountCount: items.length,
      totalBalance: SuperannuationCalculator.roundCents(totalBalance),
      nominationAlertCount: alertCount,
      statementCount: stmtCount,
      latestStatementDate: latestStatementDate,
    );
  });
});
