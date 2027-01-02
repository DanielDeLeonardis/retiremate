import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/database/app_database.dart';
import '../../../../core/formatting/au_formatters.dart';
import '../../../../core/interfaces/regulatory_rates_provider.dart';
import '../../../../core/navigation/app_router.dart';
import '../../../../core/widgets/help_info_button.dart';
import '../../../../l10n/generated/app_localizations.dart';
import '../../../electricity/application/electricity_providers.dart';
import '../../../income_expense/application/income_expense_providers.dart';
import '../../../superannuation/application/superannuation_providers.dart';
import '../../../time/domain/life_table_models.dart';

/// Household profile & planning horizon overview card on the Dashboard (`TD-78`).
class DashboardProfileSummaryCard extends StatelessWidget {
  const DashboardProfileSummaryCard({
    super.key,
    required this.householdAsync,
    required this.membersAsync,
    required this.horizonAsync,
    this.alignBottomAction = false,
  });

  final AsyncValue<HouseholdProfileRow?> householdAsync;
  final AsyncValue<List<MemberRow>> membersAsync;
  final AsyncValue<PlanningHorizon> horizonAsync;
  final bool alignBottomAction;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final household = householdAsync.valueOrNull;
    final members = membersAsync.valueOrNull ?? const <MemberRow>[];

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.people_outline,
                  color: Theme.of(context).colorScheme.primary,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    l10n.dashboardProfileCardTitle,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            if (household == null)
              Text(l10n.dashboardNoProfile)
            else ...[
              Text(
                household.name,
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 6),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  Chip(
                    label: Text(
                      household.householdType == HouseholdType.couple.name
                          ? l10n.dashboardHouseholdTypeCouple
                          : l10n.dashboardHouseholdTypeSingle,
                    ),
                  ),
                  Chip(label: Text(household.stateTerritory)),
                  Chip(label: Text(l10n.dashboardMembersCount(members.length))),
                  if (horizonAsync.valueOrNull case final horizon?)
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: Alignment.centerLeft,
                      child: ActionChip(
                        key: const Key('dashboard_horizon_chip'),
                        visualDensity: VisualDensity.compact,
                        padding: const EdgeInsets.symmetric(horizontal: 2),
                        avatar: const Icon(Icons.flag_outlined, size: 15),
                        label: Text(
                          l10n.dashboardHorizonChip(
                            horizon.effectiveHorizonAge.toStringAsFixed(1),
                            horizon.effectiveRemainingYears.toStringAsFixed(1),
                          ),
                          style: Theme.of(context).textTheme.labelMedium,
                        ),
                        onPressed: () => context.go(AppRoutes.time),
                      ),
                    ),
                ],
              ),
            ],
            const SizedBox(height: 12),
            if (alignBottomAction) const Spacer(),
            FilledButton.tonalIcon(
              onPressed: () => context.go(AppRoutes.settings),
              icon: const Icon(Icons.tune, size: 18),
              label: Text(l10n.dashboardConfigureProfile),
            ),
          ],
        ),
      ),
    );
  }
}

/// Active Australian statutory rate schedules overview card (`TD-57`, `TD-78`).
class DashboardRegulatorySummaryCard extends StatelessWidget {
  const DashboardRegulatorySummaryCard({
    super.key,
    required this.ratesAsync,
    required this.currentYear,
    this.alignBottomAction = false,
  });

  final AsyncValue<List<RegulatoryRateSchedule>> ratesAsync;
  final int currentYear;
  final bool alignBottomAction;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.gavel_outlined, color: scheme.primary),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    l10n.dashboardRegulatoryCardTitle,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
                HelpInfoButton(
                  helpId: 'age_pension_tests',
                  termLabel: l10n.dashboardRegulatoryCardTitle,
                ),
              ],
            ),
            const SizedBox(height: 12),
            ratesAsync.when(
              data: (schedules) {
                final maxYear = schedules.isEmpty
                    ? null
                    : schedules
                        .map((s) => (s.effectiveTo ?? s.effectiveFrom).year)
                        .reduce((a, b) => a > b ? a : b);
                final isStale = maxYear != null && maxYear < currentYear;
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.dashboardRegulatorySchedulesCount(schedules.length),
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    if (maxYear != null) ...[
                      const SizedBox(height: 4),
                      Text(
                        l10n.dashboardSchedulesEffective(maxYear),
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                    if (isStale) ...[
                      const SizedBox(height: 6),
                      Text(
                        l10n.dashboardRatesStaleHint(currentYear),
                        key: const Key('dashboard_rates_stale_hint'),
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                              color: scheme.tertiary,
                              fontWeight: FontWeight.w600,
                            ),
                      ),
                    ],
                  ],
                );
              },
              loading: () => const LinearProgressIndicator(),
              error: (err, _) => Text(l10n.commonError(err.toString())),
            ),
            const SizedBox(height: 12),
            if (alignBottomAction) const Spacer(),
            OutlinedButton.icon(
              onPressed: () => context.go(AppRoutes.glossary),
              icon: const Icon(Icons.menu_book_outlined, size: 18),
              label: Text(l10n.navGlossary),
            ),
          ],
        ),
      ),
    );
  }
}

/// Live Current FY Cash Flow overview card (`TD-41`, `TD-76`, `TD-78`).
class DashboardCashFlowSummaryCard extends StatelessWidget {
  const DashboardCashFlowSummaryCard({
    super.key,
    required this.cashFlowAsync,
    this.alignBottomAction = false,
  });

  final AsyncValue<CurrentFyCashFlowSummary> cashFlowAsync;
  final bool alignBottomAction;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    return Card(
      key: const Key('dashboard_cash_flow_card'),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.account_balance_wallet_outlined, color: scheme.primary),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    l10n.dashboardCashFlowCardTitle,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
                HelpInfoButton(
                  helpId: 'sign_convention',
                  termLabel: l10n.dashboardCashFlowCardTitle,
                ),
              ],
            ),
            const SizedBox(height: 12),
            cashFlowAsync.when(
              loading: () => const LinearProgressIndicator(),
              error: (err, _) => Text(l10n.commonError(err.toString())),
              data: (summary) {
                final fyLabel = l10n.incExpFyLabel(summary.taxYearEnd);
                if (summary.fyTransactionCount == 0) {
                  return Text(
                    l10n.dashboardCashFlowEmpty(fyLabel),
                    style: Theme.of(context).textTheme.bodyMedium,
                  );
                }
                final netColor = summary.netCashFlow >= 0
                    ? scheme.primary
                    : scheme.error;
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      AuFormatters.formatSignedAud(summary.netCashFlow),
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            color: netColor,
                            fontWeight: FontWeight.w700,
                          ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      l10n.dashboardCashFlowTxnCount(
                        summary.fyTransactionCount,
                        fyLabel,
                      ),
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 6,
                      children: [
                        Chip(
                          visualDensity: VisualDensity.compact,
                          label: Text(
                            '${l10n.incExpKpiIncome}: ${AuFormatters.formatSignedAud(summary.totalIncome)}',
                          ),
                        ),
                        Chip(
                          visualDensity: VisualDensity.compact,
                          label: Text(
                            '${l10n.incExpKpiExpenses}: ${AuFormatters.formatSignedAud(summary.totalExpenses)}',
                          ),
                        ),
                      ],
                    ),
                  ],
                );
              },
            ),
            const SizedBox(height: 12),
            if (alignBottomAction) const Spacer(),
            FilledButton.tonalIcon(
              onPressed: () => context.go(AppRoutes.incomeExpense),
              icon: const Icon(Icons.receipt_long_outlined, size: 18),
              label: Text(l10n.moneySubIncExp),
            ),
          ],
        ),
      ),
    );
  }
}

/// Live Superannuation overview card showing active accounts, total balance,
/// last statement date, and nomination alerts (`TD-68`, `TD-78`).
class DashboardSuperannuationSummaryCard extends StatelessWidget {
  const DashboardSuperannuationSummaryCard({
    super.key,
    required this.summaryAsync,
    this.alignBottomAction = false,
  });

  final AsyncValue<SuperHubSummary> summaryAsync;
  final bool alignBottomAction;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    return Card(
      key: const Key('dashboard_super_card'),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.savings_outlined, color: scheme.primary),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    l10n.dashboardSuperCardTitle,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
                HelpInfoButton(
                  helpId: 'super_accumulation_vs_pension',
                  termLabel: l10n.dashboardSuperCardTitle,
                ),
              ],
            ),
            const SizedBox(height: 12),
            summaryAsync.when(
              loading: () => const LinearProgressIndicator(),
              error: (err, _) => Text(l10n.commonError(err.toString())),
              data: (summary) {
                if (summary.activeAccountCount == 0) {
                  return Text(
                    l10n.dashboardSuperEmpty,
                    style: Theme.of(context).textTheme.bodyMedium,
                  );
                }
                final hasAlerts = summary.nominationAlertCount > 0;
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      AuFormatters.formatAud(summary.totalBalance),
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            color: scheme.primary,
                            fontWeight: FontWeight.w700,
                          ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      l10n.dashboardSuperAccountsSummary(
                        summary.activeAccountCount,
                        summary.statementCount,
                      ),
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    if (summary.latestStatementDate != null) ...[
                      const SizedBox(height: 2),
                      Text(
                        l10n.dashboardSuperLastStatement(
                          AuFormatters.formatDate(summary.latestStatementDate!),
                        ),
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: scheme.onSurfaceVariant,
                            ),
                      ),
                    ],
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 6,
                      children: [
                        Chip(
                          visualDensity: VisualDensity.compact,
                          backgroundColor: hasAlerts
                              ? scheme.errorContainer.withValues(alpha: 0.55)
                              : scheme.primaryContainer.withValues(alpha: 0.45),
                          avatar: Icon(
                            hasAlerts
                                ? Icons.warning_amber_rounded
                                : Icons.verified_outlined,
                            size: 16,
                            color: hasAlerts
                                ? scheme.onErrorContainer
                                : scheme.onPrimaryContainer,
                          ),
                          label: Text(
                            hasAlerts
                                ? l10n.dashboardSuperNominationAlerts(
                                    summary.nominationAlertCount,
                                  )
                                : l10n.dashboardSuperNominationsOk,
                          ),
                        ),
                      ],
                    ),
                  ],
                );
              },
            ),
            const SizedBox(height: 12),
            if (alignBottomAction) const Spacer(),
            FilledButton.tonalIcon(
              key: const Key('dashboard_open_super_button'),
              onPressed: () => context.go(AppRoutes.superannuation),
              icon: const Icon(Icons.savings_outlined, size: 18),
              label: Text(l10n.moneySubSuper),
            ),
          ],
        ),
      ),
    );
  }
}

/// Live Current FY Electricity Usage & Cost overview card (`TD-78`).
class DashboardElectricitySummaryCard extends StatelessWidget {
  const DashboardElectricitySummaryCard({
    super.key,
    required this.summaryAsync,
    this.alignBottomAction = false,
  });

  final AsyncValue<CurrentFyElectricitySummary> summaryAsync;
  final bool alignBottomAction;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    return Card(
      key: const Key('dashboard_electricity_card'),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.bolt_outlined, color: scheme.primary),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    l10n.dashboardElectricityCardTitle,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
                HelpInfoButton(
                  helpId: 'electricity_billing_and_solar',
                  termLabel: l10n.dashboardElectricityCardTitle,
                ),
              ],
            ),
            const SizedBox(height: 12),
            summaryAsync.when(
              loading: () => const LinearProgressIndicator(),
              error: (err, _) => Text(l10n.commonError(err.toString())),
              data: (summary) {
                final fyLabel = l10n.incExpFyLabel(summary.taxYearEnd);
                if (summary.billCount == 0) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.dashboardElectricityFyEmpty(fyLabel),
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                      if (summary.latestBillEndDate != null) ...[
                        const SizedBox(height: 4),
                        Text(
                          l10n.dashboardElectricityLastBillEnd(
                            AuFormatters.formatDate(summary.latestBillEndDate!),
                          ),
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                color: scheme.onSurfaceVariant,
                              ),
                        ),
                      ],
                    ],
                  );
                }
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      AuFormatters.formatAud(summary.totalNetPaid),
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            color: summary.totalNetPaid <= 0
                                ? scheme.primary
                                : scheme.onSurface,
                            fontWeight: FontWeight.w700,
                          ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      l10n.dashboardElectricityFyBillsSummary(
                        summary.billCount,
                        fyLabel,
                      ),
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    if (summary.latestBillEndDate != null) ...[
                      const SizedBox(height: 2),
                      Text(
                        l10n.dashboardElectricityLastBillEnd(
                          AuFormatters.formatDate(summary.latestBillEndDate!),
                        ),
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: scheme.onSurfaceVariant,
                            ),
                      ),
                    ],
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 6,
                      children: [
                        Chip(
                          visualDensity: VisualDensity.compact,
                          label: Text(
                            '${l10n.elecKpiAvgPerDay}: ${AuFormatters.formatAud(summary.avgCostPerDay)}',
                          ),
                        ),
                        if (summary.totalSolarExport.abs() > 0.005)
                          Chip(
                            visualDensity: VisualDensity.compact,
                            label: Text(
                              '${l10n.elecKpiSolarExport}: ${AuFormatters.formatAud(summary.totalSolarExport)}',
                            ),
                          ),
                      ],
                    ),
                  ],
                );
              },
            ),
            const SizedBox(height: 12),
            if (alignBottomAction) const Spacer(),
            FilledButton.tonalIcon(
              key: const Key('dashboard_open_electricity_button'),
              onPressed: () => context.go(AppRoutes.electricity),
              icon: const Icon(Icons.bolt_outlined, size: 18),
              label: Text(l10n.dashboardOpenElectricity),
            ),
          ],
        ),
      ),
    );
  }
}
