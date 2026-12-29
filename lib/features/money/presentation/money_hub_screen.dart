import 'package:flutter/material.dart';

import '../../../core/widgets/disclaimer_banner.dart';
import '../../../core/widgets/help_info_button.dart';
import '../../../l10n/generated/app_localizations.dart';

/// Hub screen listing all 9 Phase 1 Money sub-modules with contextual help.
class MoneyHubScreen extends StatelessWidget {
  const MoneyHubScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final modules = [
      (
        icon: Icons.savings_outlined,
        title: l10n.moneySubSuper,
        subPhase: '1.5',
        helpId: 'super_preservation_age',
      ),
      (
        icon: Icons.show_chart,
        title: l10n.moneySubShares,
        subPhase: '1.6',
        helpId: 'franking_credits',
      ),
      (
        icon: Icons.receipt_long_outlined,
        title: l10n.moneySubRevExp,
        subPhase: '1.3',
        helpId: 'sign_convention',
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
      (
        icon: Icons.bolt_outlined,
        title: l10n.moneySubElectricity,
        subPhase: '1.4',
        helpId: 'sign_convention',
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
        padding: const EdgeInsets.all(20),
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
                const SizedBox(height: 16),
                Wrap(
                  spacing: 16,
                  runSpacing: 16,
                  children: [
                    for (final m in modules)
                      SizedBox(
                        width: 340,
                        child: Card(
                          child: ListTile(
                            leading: Icon(
                              m.icon,
                              color: Theme.of(context).colorScheme.primary,
                            ),
                            title: Text(m.title),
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
