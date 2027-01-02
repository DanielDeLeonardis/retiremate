import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/database/database_providers.dart';
import '../../../core/navigation/app_router.dart';
import '../../../core/rates/regulatory_rates_providers.dart';
import '../../../core/time/clock_provider.dart';
import '../../../core/widgets/disclaimer_banner.dart';
import '../../../core/widgets/help_info_button.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../electricity/application/electricity_providers.dart';
import '../../income_expense/application/income_expense_providers.dart';
import '../../superannuation/application/superannuation_providers.dart';
import '../../time/application/time_providers.dart';
import 'widgets/dashboard_overview_cards.dart';

/// Main overview screen summarising the household profile, active statutory
/// schedules, live financial trackers (Cash Flow, Superannuation, Electricity),
/// and module navigation.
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
    final superSummaryAsync = ref.watch(superHubSummaryProvider);
    final electricitySummaryAsync = ref.watch(
      currentFyElectricitySummaryProvider,
    );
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
                    final isDesktop = constraints.maxWidth >= 900;
                    final isTablet = constraints.maxWidth >= 640 && !isDesktop;
                    final profileCard = DashboardProfileSummaryCard(
                      householdAsync: householdAsync,
                      membersAsync: membersAsync,
                      horizonAsync: horizonAsync,
                      alignBottomAction: isDesktop || isTablet,
                    );
                    final ratesCard = DashboardRegulatorySummaryCard(
                      ratesAsync: ratesAsync,
                      currentYear: nowYear,
                      alignBottomAction: isDesktop || isTablet,
                    );
                    final cashFlowCard = DashboardCashFlowSummaryCard(
                      cashFlowAsync: cashFlowAsync,
                      alignBottomAction: isDesktop || isTablet,
                    );
                    final superCard = DashboardSuperannuationSummaryCard(
                      summaryAsync: superSummaryAsync,
                      alignBottomAction: isDesktop || isTablet,
                    );
                    final electricityCard = DashboardElectricitySummaryCard(
                      summaryAsync: electricitySummaryAsync,
                      alignBottomAction: isDesktop,
                    );

                    if (isDesktop) {
                      return Column(
                        children: [
                          IntrinsicHeight(
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                Expanded(child: profileCard),
                                const SizedBox(width: 16),
                                Expanded(child: ratesCard),
                              ],
                            ),
                          ),
                          const SizedBox(height: 16),
                          IntrinsicHeight(
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                Expanded(child: cashFlowCard),
                                const SizedBox(width: 16),
                                Expanded(child: superCard),
                                const SizedBox(width: 16),
                                Expanded(child: electricityCard),
                              ],
                            ),
                          ),
                        ],
                      );
                    }
                    if (isTablet) {
                      return Column(
                        children: [
                          IntrinsicHeight(
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                Expanded(child: profileCard),
                                const SizedBox(width: 16),
                                Expanded(child: ratesCard),
                              ],
                            ),
                          ),
                          const SizedBox(height: 16),
                          IntrinsicHeight(
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                Expanded(child: cashFlowCard),
                                const SizedBox(width: 16),
                                Expanded(child: superCard),
                              ],
                            ),
                          ),
                          const SizedBox(height: 16),
                          SizedBox(
                            width: double.infinity,
                            child: electricityCard,
                          ),
                        ],
                      );
                    }
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        profileCard,
                        const SizedBox(height: 16),
                        ratesCard,
                        const SizedBox(height: 16),
                        cashFlowCard,
                        const SizedBox(height: 16),
                        superCard,
                        const SizedBox(height: 16),
                        electricityCard,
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
