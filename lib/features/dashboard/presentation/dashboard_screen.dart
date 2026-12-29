import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/database/app_database.dart';
import '../../../core/database/database_providers.dart';
import '../../../core/navigation/app_router.dart';
import '../../../core/rates/regulatory_rates_providers.dart';
import '../../../core/widgets/disclaimer_banner.dart';
import '../../../core/widgets/help_info_button.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../time/application/time_providers.dart';
import '../../time/domain/life_table_models.dart';

/// Main overview screen summarising the household profile, active Australian
/// regulatory schedules, and module navigation.
class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final householdAsync = ref.watch(primaryHouseholdProvider);
    final membersAsync = ref.watch(householdMembersProvider);
    final ratesAsync = ref.watch(syncedRegulatorySchedulesProvider);
    final horizonAsync = ref.watch(planningHorizonProvider);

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
        padding: const EdgeInsets.all(20),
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
                    final twoCols = constraints.maxWidth >= 700;
                    final profileCard = _ProfileSummaryCard(
                      householdAsync: householdAsync,
                      membersAsync: membersAsync,
                      horizonAsync: horizonAsync,
                    );
                    final ratesCard = _RegulatorySummaryCard(
                      ratesAsync: ratesAsync,
                    );
                    if (twoCols) {
                      return IntrinsicHeight(
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Expanded(child: profileCard),
                            const SizedBox(width: 16),
                            Expanded(child: ratesCard),
                          ],
                        ),
                      );
                    }
                    return Column(
                      children: [
                        profileCard,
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
                Wrap(
                  spacing: 16,
                  runSpacing: 16,
                  children: [
                    _ModuleCard(
                      icon: Icons.hourglass_bottom,
                      title: l10n.moduleTimeTitle,
                      description: l10n.moduleTimeDescription,
                      actionLabel: l10n.dashboardOpenModule,
                      onTap: () => context.go(AppRoutes.time),
                    ),
                    _ModuleCard(
                      icon: Icons.account_balance_wallet,
                      title: l10n.moduleMoneyTitle,
                      description: l10n.moduleMoneyDescription,
                      actionLabel: l10n.dashboardOpenModule,
                      onTap: () => context.go(AppRoutes.money),
                    ),
                  ],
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
  });

  final AsyncValue<HouseholdProfileRow?> householdAsync;
  final AsyncValue<List<MemberRow>> membersAsync;
  final AsyncValue<PlanningHorizon> horizonAsync;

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
                    ActionChip(
                      key: const Key('dashboard_horizon_chip'),
                      avatar: const Icon(Icons.flag_outlined, size: 16),
                      label: Text(
                        l10n.dashboardHorizonChip(
                          horizon.effectiveHorizonAge.toStringAsFixed(1),
                          horizon.effectiveRemainingYears.toStringAsFixed(1),
                        ),
                      ),
                      onPressed: () => context.go(AppRoutes.time),
                    ),
                ],
              ),
            ],
            const SizedBox(height: 12),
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

class _RegulatorySummaryCard extends StatelessWidget {
  const _RegulatorySummaryCard({required this.ratesAsync});

  final AsyncValue<List<Object>> ratesAsync;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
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
                  color: Theme.of(context).colorScheme.primary,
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
              data: (schedules) => Text(
                l10n.dashboardRegulatorySchedulesCount(schedules.length),
                style: Theme.of(context).textTheme.titleLarge,
              ),
              loading: () => const LinearProgressIndicator(),
              error: (err, _) => Text(l10n.commonError(err.toString())),
            ),
            const SizedBox(height: 12),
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
  });

  final IconData icon;
  final String title;
  final String description;
  final String? actionLabel;
  final String? badge;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return SizedBox(
      width: 340,
      child: Card(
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
      ),
    );
  }
}
