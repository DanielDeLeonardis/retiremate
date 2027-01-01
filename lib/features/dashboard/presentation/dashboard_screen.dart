import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/database/app_database.dart';
import '../../../core/database/database_providers.dart';
import '../../../core/formatting/au_formatters.dart';
import '../../../core/interfaces/regulatory_rates_provider.dart';
import '../../../core/navigation/app_router.dart';
import '../../../core/rates/regulatory_rates_providers.dart';
import '../../../core/time/clock_provider.dart';
import '../../../core/widgets/disclaimer_banner.dart';
import '../../../core/widgets/help_info_button.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../income_expense/application/income_expense_providers.dart';
import '../../time/application/time_providers.dart';
import '../../time/domain/life_table_models.dart';

/// Main overview screen summarising the household profile, current Australian
/// financial year cash flow, active statutory schedules, and module navigation.
class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final householdAsync = ref.watch(primaryHouseholdProvider);
    final membersAsync = ref.watch(householdMembersProvider);
    final ratesAsync = ref.watch(syncedRegulatorySchedulesProvider);
    final horizonAsync = ref.watch(planningHorizonProvider);
    final cashFlowAsync = ref.watch(currentFyCashFlowSummaryProvider);
    final nowYear = ref.watch(clockProvider)().year;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.dashboardTitle),
        actions: [
          HelpInfoButton(
            helpId: 'household_profile',
            termLabel: l10n.dashboardProfileCardTitle,
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1120),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.dashboardWelcome,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 12),
                const DisclaimerBanner(),
                const SizedBox(height: 20),
                LayoutBuilder(
                  builder: (context, constraints) {
                    final isDesktop = constraints.maxWidth >= 960;
                    final isTablet = constraints.maxWidth >= 640 && !isDesktop;
                    final profileCard = _ProfileSummaryCard(
                      householdAsync: householdAsync,
                      membersAsync: membersAsync,
                      horizonAsync: horizonAsync,
                      alignBottomAction: isDesktop || isTablet,
                    );
                    final cashFlowCard = _CashFlowSummaryCard(
                      cashFlowAsync: cashFlowAsync,
                      alignBottomAction: isDesktop || isTablet,
                    );
                    final ratesCard = _RegulatorySummaryCard(
                      ratesAsync: ratesAsync,
                      currentYear: nowYear,
                      alignBottomAction: isDesktop,
                    );

                    if (isDesktop) {
                      return IntrinsicHeight(
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Expanded(child: profileCard),
                            const SizedBox(width: 16),
                            Expanded(child: cashFlowCard),
                            const SizedBox(width: 16),
                            Expanded(child: ratesCard),
                          ],
                        ),
                      );
                    }
                    if (constraints.maxWidth >= 640) {
                      return Column(
                        children: [
                          IntrinsicHeight(
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                Expanded(child: profileCard),
                                const SizedBox(width: 16),
                                Expanded(child: cashFlowCard),
                              ],
                            ),
                          ),
                          const SizedBox(height: 16),
                          SizedBox(width: double.infinity, child: ratesCard),
                        ],
                      );
                    }
                    return Column(
                      children: [
                        profileCard,
                        const SizedBox(height: 16),
                        cashFlowCard,
                        const SizedBox(height: 16),
                        ratesCard,
                      ],
                    );
                  },
                ),
                const SizedBox(height: 24),
                Text(
                  l10n.dashboardPhase1Title,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 12),
                LayoutBuilder(
                  builder: (context, constraints) {
                    final isTwoCol = constraints.maxWidth >= 640;
                    final timeCard = _ModuleCard(
                      icon: Icons.hourglass_bottom,
                      title: l10n.moduleTimeTitle,
                      description: l10n.moduleTimeDescription,
                      actionLabel: l10n.dashboardOpenModule,
                      onTap: () => context.go(AppRoutes.time),
                      expandWidth: true,
                      alignBottomAction: isTwoCol,
                    );
                    final moneyCard = _ModuleCard(
                      icon: Icons.account_balance_wallet,
                      title: l10n.moduleMoneyTitle,
                      description: l10n.moduleMoneyDescription,
                      actionLabel: l10n.dashboardOpenModule,
                      onTap: () => context.go(AppRoutes.money),
                      expandWidth: true,
                      alignBottomAction: isTwoCol,
                    );
                    if (isTwoCol) {
                      return IntrinsicHeight(
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Expanded(child: timeCard),
                            const SizedBox(width: 16),
                            Expanded(child: moneyCard),
                          ],
                        ),
                      );
                    }
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        timeCard,
                        const SizedBox(height: 16),
                        moneyCard,
                      ],
                    );
                  },
                ),
                const SizedBox(height: 24),
                Text(
                  l10n.dashboardPhase2Title,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 16,
                  runSpacing: 16,
                  children: [
                    _ModuleCard(
                      icon: Icons.favorite_outline,
                      title: l10n.moduleHealthTitle,
                      description: l10n.moduleHealthDescription,
                      badge: l10n.dashboardComingSoon,
                    ),
                    _ModuleCard(
                      icon: Icons.wb_sunny_outlined,
                      title: l10n.moduleHappinessTitle,
                      description: l10n.moduleHappinessDescription,
                      badge: l10n.dashboardComingSoon,
                    ),
                    _ModuleCard(
                      icon: Icons.flight_takeoff,
                      title: l10n.moduleTravelTitle,
                      description: l10n.moduleTravelDescription,
                      badge: l10n.dashboardComingSoon,
                    ),
                    _ModuleCard(
                      icon: Icons.home_outlined,
                      title: l10n.moduleHomeTitle,
                      description: l10n.moduleHomeDescription,
                      badge: l10n.dashboardComingSoon,
                    ),
                    _ModuleCard(
                      icon: Icons.checklist_rtl,
                      title: l10n.moduleOtherTitle,
                      description: l10n.moduleOtherDescription,
                      badge: l10n.dashboardComingSoon,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ProfileSummaryCard extends StatelessWidget {
  const _ProfileSummaryCard({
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

class _CashFlowSummaryCard extends StatelessWidget {
  const _CashFlowSummaryCard({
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

class _RegulatorySummaryCard extends StatelessWidget {
  const _RegulatorySummaryCard({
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
                Icon(
                  Icons.gavel_outlined,
                  color: scheme.primary,
                ),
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

class _ModuleCard extends StatelessWidget {
  const _ModuleCard({
    required this.icon,
    required this.title,
    required this.description,
    this.actionLabel,
    this.badge,
    this.onTap,
    this.expandWidth = false,
    this.alignBottomAction = false,
  });

  final IconData icon;
  final String title;
  final String description;
  final String? actionLabel;
  final String? badge;
  final VoidCallback? onTap;
  final bool expandWidth;
  final bool alignBottomAction;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final card = Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: scheme.primary),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    title,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(description, style: Theme.of(context).textTheme.bodyMedium),
            const SizedBox(height: 12),
            if (alignBottomAction) const Spacer(),
            if (onTap != null && actionLabel != null)
              FilledButton.tonal(
                onPressed: onTap,
                child: Text(actionLabel!),
              )
            else if (badge != null)
              Chip(label: Text(badge!)),
          ],
        ),
      ),
    );
    if (expandWidth) return card;
    return SizedBox(width: 340, child: card);
  }
}
