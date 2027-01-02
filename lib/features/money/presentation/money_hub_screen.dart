import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/formatting/au_formatters.dart';
import '../../../core/navigation/app_router.dart';
import '../../../core/widgets/disclaimer_banner.dart';
import '../../../core/widgets/help_info_button.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../electricity/application/electricity_providers.dart';
import '../../income_expense/application/income_expense_providers.dart';
import '../../superannuation/application/superannuation_providers.dart';

/// Hub screen listing all 9 Phase 1 Money sub-modules, separating active
/// trackers with live metrics from upcoming scheduled sub-phases (`TD-43`).
class MoneyHubScreen extends ConsumerWidget {
  const MoneyHubScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    final cashFlowAsync = ref.watch(currentFyCashFlowSummaryProvider);
    final elecSummaryAsync = ref.watch(electricityHubSummaryProvider);
    final superSummaryAsync = ref.watch(superHubSummaryProvider);

    final activeModules = [
      (
        key: const Key('money_active_inc_exp_card'),
        icon: Icons.receipt_long_outlined,
        title: l10n.moneySubIncExp,
        helpId: 'sign_convention',
        route: AppRoutes.incomeExpense,
        liveSubtitle: cashFlowAsync.maybeWhen(
          data: (summary) => l10n.moneyIncExpLiveSummary(
            summary.totalTransactionCount,
            AuFormatters.formatSignedAud(summary.netCashFlow),
          ),
          orElse: () => l10n.dashboardOpenModule,
        ),
      ),
      (
        key: const Key('money_active_electricity_card'),
        icon: Icons.bolt_outlined,
        title: l10n.moneySubElectricity,
        helpId: 'electricity_billing_and_solar',
        route: AppRoutes.electricity,
        liveSubtitle: elecSummaryAsync.maybeWhen(
          data: (summary) => l10n.moneyElecLiveSummary(
            summary.billCount,
            AuFormatters.formatAud(summary.totalNetPaid),
          ),
          orElse: () => l10n.dashboardOpenModule,
        ),
      ),
      (
        key: const Key('money_active_super_card'),
        icon: Icons.savings_outlined,
        title: l10n.moneySubSuper,
        helpId: 'super_accumulation_vs_pension',
        route: AppRoutes.superannuation,
        liveSubtitle: superSummaryAsync.maybeWhen(
          data: (summary) => l10n.moneySuperLiveSummary(
            summary.activeAccountCount,
            AuFormatters.formatAud(summary.totalBalance),
          ),
          orElse: () => l10n.dashboardOpenModule,
        ),
      ),
    ];

    final upcomingModules = [
      (
        icon: Icons.show_chart,
        title: l10n.moneySubShares,
        subPhase: '1.6',
        helpId: 'franking_credits',
      ),
      (
        icon: Icons.pie_chart_outline,
        title: l10n.moneySubBudget,
        subPhase: '1.7',
        helpId: 'rba_inflation_target',
      ),
      (
        icon: Icons.account_balance_outlined,
        title: l10n.moneySubAssets,
        subPhase: '1.8',
        helpId: 'age_pension_tests',
      ),
      (
        icon: Icons.work_off_outlined,
        title: l10n.moneySubRetrenchment,
        subPhase: '1.9',
        helpId: 'genuine_redundancy',
      ),
      (
        icon: Icons.elderly_outlined,
        title: l10n.moneySubPension,
        subPhase: '1.9',
        helpId: 'age_pension_tests',
      ),
      (
        icon: Icons.local_fire_department_outlined,
        title: l10n.moneySubCashFlow,
        subPhase: '1.10',
        helpId: 'fire_variations',
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.moduleMoneyTitle),
        actions: [
          HelpInfoButton(
            helpId: 'sign_convention',
            termLabel: l10n.moduleMoneyTitle,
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
                const DisclaimerBanner(),
                const SizedBox(height: 12),
                Text(
                  l10n.moneySignConventionNote,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                ),
                const SizedBox(height: 20),
                Text(
                  l10n.moneyActiveModulesTitle,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 10),
                LayoutBuilder(
                  builder: (context, constraints) {
                    Widget buildActiveCard(int index) {
                      final m = activeModules[index];
                      return Card(
                        key: m.key,
                        elevation: 1,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                          side: BorderSide(
                            color: scheme.primary.withValues(alpha: 0.4),
                          ),
                        ),
                        child: ListTile(
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),
                          onTap: () => context.go(m.route),
                          leading: CircleAvatar(
                            backgroundColor: scheme.primaryContainer,
                            foregroundColor: scheme.onPrimaryContainer,
                            child: Icon(m.icon),
                          ),
                          title: Text(
                            m.title,
                            style: Theme.of(context)
                                .textTheme
                                .titleMedium
                                ?.copyWith(fontWeight: FontWeight.w700),
                          ),
                          subtitle: Text(m.liveSubtitle),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              FilledButton.tonal(
                                onPressed: () => context.go(m.route),
                                child: Text(l10n.dashboardOpenModule),
                              ),
                              HelpInfoButton(
                                helpId: m.helpId,
                                termLabel: m.title,
                              ),
                            ],
                          ),
                        ),
                      );
                    }

                    if (constraints.maxWidth >= 760) {
                      final rows = <Widget>[];
                      for (var i = 0; i < activeModules.length; i += 2) {
                        final hasSecond = i + 1 < activeModules.length;
                        rows.add(
                          IntrinsicHeight(
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                Expanded(child: buildActiveCard(i)),
                                const SizedBox(width: 16),
                                Expanded(
                                  child: hasSecond
                                      ? buildActiveCard(i + 1)
                                      : const SizedBox.shrink(),
                                ),
                              ],
                            ),
                          ),
                        );
                        if (i + 2 < activeModules.length) {
                          rows.add(const SizedBox(height: 12));
                        }
                      }
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: rows,
                      );
                    }
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        for (var i = 0; i < activeModules.length; i++) ...[
                          buildActiveCard(i),
                          if (i + 1 < activeModules.length)
                            const SizedBox(height: 12),
                        ],
                      ],
                    );
                  },
                ),
                const SizedBox(height: 24),
                Text(
                  l10n.moneyUpcomingModulesTitle,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 16,
                  runSpacing: 16,
                  children: [
                    for (final m in upcomingModules)
                      SizedBox(
                        width: 340,
                        child: Card(
                          color: scheme.surfaceContainerLow,
                          child: ListTile(
                            leading: Icon(
                              m.icon,
                              color: scheme.onSurfaceVariant,
                            ),
                            title: Text(
                              m.title,
                              style: TextStyle(color: scheme.onSurfaceVariant),
                            ),
                            subtitle: Text(l10n.subPhaseScheduled(m.subPhase)),
                            trailing: HelpInfoButton(
                              helpId: m.helpId,
                              termLabel: m.title,
                            ),
                          ),
                        ),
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
