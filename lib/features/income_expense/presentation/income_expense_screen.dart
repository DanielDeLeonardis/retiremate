import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/widgets/help_info_button.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../application/income_expense_providers.dart';
import 'import_review_tab.dart';
import 'ledger_tab.dart';
import 'reference_rules_tab.dart';
import 'reports_tab.dart';

/// Main Income & Expense Tracker workspace hosting the Transactions Ledger,
/// NAB Bank Statement Import & Review Queue, Summary & Tax Reports, and
/// Reference & Mapping Rules CRUD (`FR-REV-01` – `FR-REV-06`).
class IncomeExpenseScreen extends ConsumerStatefulWidget {
  const IncomeExpenseScreen({super.key});

  @override
  ConsumerState<IncomeExpenseScreen> createState() =>
      _IncomeExpenseScreenState();
}

class _IncomeExpenseScreenState extends ConsumerState<IncomeExpenseScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;
  int _activeIndex = 0;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
    _tabController.addListener(_handleTabChanged);
    unawaited(ref.read(incomeExpenseDaoProvider).ensureUnknownReferences());
  }

  void _handleTabChanged() {
    if (_tabController.index != _activeIndex && mounted) {
      setState(() => _activeIndex = _tabController.index);
    }
  }

  @override
  void dispose() {
    _tabController.removeListener(_handleTabChanged);
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.incExpTitle),
        actions: [
          HelpInfoButton(
            helpId: 'income_expense_service_tags',
            termLabel: l10n.incExpTitle,
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          isScrollable: true,
          tabAlignment: TabAlignment.start,
          tabs: [
            Tab(
              icon: const Icon(Icons.table_rows_outlined),
              text: l10n.incExpTabLedger,
            ),
            Tab(
              icon: const Icon(Icons.upload_file_outlined),
              text: l10n.incExpTabImport,
            ),
            Tab(
              icon: const Icon(Icons.summarize_outlined),
              text: l10n.incExpTabReports,
            ),
            Tab(
              icon: const Icon(Icons.rule_folder_outlined),
              text: l10n.incExpTabRules,
            ),
          ],
        ),
      ),
      // Render only the active tab directly (no nested horizontal TabBarView
      // PageView) so horizontal grid scrollbars and Windows AXTree semantics
      // stay conflict-free.
      body: switch (_activeIndex) {
        0 => const LedgerTab(),
        1 => const ImportReviewTab(),
        2 => const ReportsTab(),
        _ => const ReferenceRulesTab(),
      },
    );
  }
}
