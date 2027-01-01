import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/navigation/app_router.dart';
import '../../../core/widgets/help_info_button.dart';
import '../../../l10n/generated/app_localizations.dart';
import 'widgets/electricity_bills_tab.dart';
import 'widgets/electricity_charts_tab.dart';
import 'widgets/electricity_summary_tab.dart';

/// Top-level 3-tab screen for Sub-Phase 1.4: Electricity Usage & Expense
/// Tracker (`FR-ELC-01`, `FR-ELC-02`).
class ElectricityScreen extends ConsumerWidget {
  const ElectricityScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            tooltip: l10n.moduleMoneyTitle,
            icon: const Icon(Icons.arrow_back),
            onPressed: () => context.go(AppRoutes.money),
          ),
          title: Text(l10n.moneySubElectricity),
          actions: [
            HelpInfoButton(
              helpId: 'electricity_billing_and_solar',
              termLabel: l10n.moneySubElectricity,
            ),
          ],
          bottom: TabBar(
            isScrollable: true,
            tabAlignment: TabAlignment.start,
            tabs: [
              Tab(
                icon: const Icon(Icons.receipt_outlined, size: 18),
                text: l10n.elecTabBills,
              ),
              Tab(
                icon: const Icon(Icons.table_chart_outlined, size: 18),
                text: l10n.elecTabSummary,
              ),
              Tab(
                icon: const Icon(Icons.show_chart, size: 18),
                text: l10n.elecTabCharts,
              ),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            ElectricityBillsTab(),
            ElectricitySummaryTab(),
            ElectricityChartsTab(),
          ],
        ),
      ),
    );
  }
}
