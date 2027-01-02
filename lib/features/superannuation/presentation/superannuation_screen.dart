import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/navigation/app_router.dart';
import '../../../core/widgets/help_info_button.dart';
import '../../../l10n/generated/app_localizations.dart';
import 'widgets/super_accounts_tab.dart';
import 'widgets/super_charts_tab.dart';
import 'widgets/super_statements_tab.dart';

/// Superannuation Tracker workspace featuring 3 tabs:
/// 1. **Accounts & Nominations** (multi-account metadata, investment category
///    history, and binding death nominations with 3-year expiry alerts)
/// 2. **Statements** (frozen-column statement ledger matching
///    `Superannuation Statement Summary.xlsx` + XLSX/CSV import & export)
/// 3. **Dynamic Charts** (user-selectable dollar or return/growth metrics over
///    time across accounts and date filters)
/// (`FR-SUP-01` – `FR-SUP-03`).
class SuperannuationScreen extends StatelessWidget {
  const SuperannuationScreen({super.key});

  @override
  Widget build(BuildContext context) {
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
          title: Text(l10n.moneySubSuper),
          actions: [
            HelpInfoButton(
              helpId: 'super_accumulation_vs_pension',
              termLabel: l10n.moneySubSuper,
            ),
          ],
          bottom: TabBar(
            isScrollable: true,
            tabAlignment: TabAlignment.start,
            tabs: [
              Tab(
                icon: const Icon(Icons.savings_outlined),
                text: l10n.superTabAccounts,
              ),
              Tab(
                icon: const Icon(Icons.table_chart_outlined),
                text: l10n.superTabStatements,
              ),
              Tab(
                icon: const Icon(Icons.show_chart),
                text: l10n.superTabCharts,
              ),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            SuperAccountsTab(),
            SuperStatementsTab(),
            SuperChartsTab(),
          ],
        ),
      ),
    );
  }
}
