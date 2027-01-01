import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/app_database.dart';
import '../../../core/formatting/au_formatters.dart';
import '../../../core/time/clock_provider.dart';
import '../../../core/widgets/confirm_delete_dialog.dart';
import '../../../core/widgets/help_info_button.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../application/income_expense_providers.dart';
import '../data/income_expense_dao.dart';
import '../domain/income_expense_reports.dart';
import 'transaction_sort_dialog.dart';
import 'widgets/ledger_dialogs.dart';
import 'widgets/ledger_table_widgets.dart';

/// High-performance virtualised Transactions Ledger tab (`FR-REV-04`) capable
/// of smoothly scrolling and filtering thousands of transactions while exposing
/// every transaction field via both horizontal grid columns and a tap-to-inspect
/// Transaction Details dialog.
class LedgerTab extends ConsumerStatefulWidget {
  const LedgerTab({super.key});

  @override
  ConsumerState<LedgerTab> createState() => _LedgerTabState();
}

class _LedgerTabState extends ConsumerState<LedgerTab> {
  final Set<int> _selectedIds = <int>{};
  final TextEditingController _searchCtrl = TextEditingController();
  final ScrollController _horizontalCtrl = ScrollController();
  final ScrollController _verticalCtrl = ScrollController();
  Timer? _searchDebounce;
  bool _filtersExpanded = false;
  int _filterResetVersion = 0;

  @override
  void dispose() {
    _searchDebounce?.cancel();
    _searchCtrl.dispose();
    _horizontalCtrl.dispose();
    _verticalCtrl.dispose();
    super.dispose();
  }

  void _onSearchChanged(String query) {
    _searchDebounce?.cancel();
    _searchDebounce = Timer(const Duration(milliseconds: 120), () {
      if (!mounted) return;
      final current = ref.read(ledgerFilterProvider);
      ref.read(ledgerFilterProvider.notifier).state = current.copyWith(
        searchQuery: query,
      );
    });
  }

  Future<void> _openTransactionDialog({TransactionDetail? existing}) async {
    final dao = ref.read(incomeExpenseDaoProvider);
    await dao.ensureUnknownReferences();
    if (!mounted) return;

    final accounts = await dao.getAllAccounts();
    final suppliers = await dao.getAllSuppliers();
    final providers = await dao.getAllProviders();
    final services = await dao.getAllServices();
    if (!mounted) return;

    final saved = await showDialog<bool>(
      context: context,
      builder: (_) => LedgerTransactionDialog(
        existing: existing,
        accounts: accounts,
        suppliers: suppliers,
        providers: providers,
        services: services,
      ),
    );
    if (saved == true && mounted) {
      final l10n = AppLocalizations.of(context);
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(SnackBar(content: Text(l10n.incExpTransactionSaved)));
    }
  }

  Future<void> _openDetailsDialog(TransactionDetail detail) async {
    final action = await showDialog<String>(
      context: context,
      builder: (_) => LedgerTransactionDetailsDialog(detail: detail),
    );
    if (!mounted) return;
    if (action == 'edit') {
      await _openTransactionDialog(existing: detail);
    } else if (action == 'delete') {
      await _deleteTransaction(detail);
    }
  }

  Future<void> _deleteTransaction(TransactionDetail detail) async {
    final l10n = AppLocalizations.of(context);
    final label =
        '${detail.service.name} (${AuFormatters.formatSignedAud(detail.transaction.amount)})';
    final confirmed = await showConfirmDeleteDialog(
      context,
      title: l10n.commonConfirmDeleteTitle,
      message: l10n.commonConfirmDeleteMessage(label),
    );
    if (!confirmed || !mounted) return;
    await ref
        .read(incomeExpenseDaoProvider)
        .deleteTransaction(detail.transaction.id);
    if (mounted) {
      setState(() => _selectedIds.remove(detail.transaction.id));
    }
  }

  Future<void> _openBulkMoveDialog() async {
    final services = await ref.read(incomeExpenseDaoProvider).getAllServices();
    if (!mounted || services.isEmpty) return;

    final chosen = await showDialog<ServiceRow>(
      context: context,
      builder: (_) => LedgerBulkMoveServiceDialog(services: services),
    );
    if (chosen == null || !mounted) return;

    final ids = _selectedIds.toList();
    final now = ref.read(clockProvider)();
    final moved = await ref
        .read(incomeExpenseDaoProvider)
        .bulkReassignService(
          transactionIds: ids,
          targetServiceId: chosen.id,
          now: now,
        );
    setState(_selectedIds.clear);
    if (!mounted) return;
    final l10n = AppLocalizations.of(context);
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(
        SnackBar(content: Text(l10n.incExpBulkMoveSuccess(moved, chosen.name))),
      );
  }

  Future<void> _openMonthFilterDialog(
    List<String> availableMonths,
    TransactionFilter filter,
  ) async {
    final chosen = await showDialog<Set<String>>(
      context: context,
      builder: (_) => LedgerMonthMultiSelectDialog(
        availableMonths: availableMonths,
        initialSelected: filter.yearMonths,
      ),
    );
    if (chosen == null || !mounted) return;
    final current = ref.read(ledgerFilterProvider);
    ref.read(ledgerFilterProvider.notifier).state = chosen.isEmpty
        ? current.copyWith(clearYearMonths: true)
        : current.copyWith(yearMonths: chosen);
  }

  Future<void> _openCopyPeriodDialog(List<String> availableMonths) async {
    final copied = await showDialog<int>(
      context: context,
      builder: (_) => LedgerCopyPeriodDialog(
        availableMonths: availableMonths,
        selectedIds: _selectedIds.isEmpty ? null : _selectedIds.toList(),
      ),
    );
    if (copied != null && copied > 0 && mounted) {
      setState(_selectedIds.clear);
      final l10n = AppLocalizations.of(context);
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(SnackBar(content: Text(l10n.incExpCopySuccess(copied))));
    }
  }

  void _onHeaderSortTap(TransactionSortField field) {
    final current = ref.read(ledgerSortProvider);
    ref
        .read(ledgerSortProvider.notifier)
        .setCriteria(toggleTransactionSortField(current, field));
  }

  Future<void> _openSortDialog() async {
    final current = ref.read(ledgerSortProvider);
    final chosen = await showDialog<List<TransactionSortCriterion>>(
      context: context,
      builder: (_) => TransactionSortDialog(initialCriteria: current),
    );
    if (chosen == null || !mounted) return;
    ref.read(ledgerSortProvider.notifier).setCriteria(chosen);
  }

  void _toggleSelectAllVisible(List<TransactionDetail> rows, bool selectAll) {
    setState(() {
      if (selectAll) {
        for (final r in rows) {
          _selectedIds.add(r.transaction.id);
        }
      } else {
        for (final r in rows) {
          _selectedIds.remove(r.transaction.id);
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    final viewAsync = ref.watch(ledgerViewDataProvider);
    final filter = ref.watch(ledgerFilterProvider);
    final sortCriteria = ref.watch(ledgerSortProvider);
    final accounts = ref.watch(accountsProvider).valueOrNull ?? const [];
    final services = ref.watch(servicesProvider).valueOrNull ?? const [];

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1400),
          child: viewAsync.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, _) =>
                Center(child: Text(l10n.commonError(e.toString()))),
            data: (viewData) {
              final rows = viewData.filteredRows;
              final availableMonths = viewData.availableMonths;
              final allVisibleSelected =
                  rows.isNotEmpty &&
                  rows.every((r) => _selectedIds.contains(r.transaction.id));

              return LayoutBuilder(
                builder: (context, constraints) {
                  final compact = constraints.maxWidth < 720;

                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Compact KPI bar (single row on desktop, wrapping pills on phone)
                      if (compact)
                        Wrap(
                          spacing: 8,
                          runSpacing: 6,
                          children: [
                            CompactKpiChip(
                              label: l10n.incExpKpiIncome,
                              value: AuFormatters.formatSignedAud(
                                viewData.totalIncome,
                              ),
                              color: scheme.primary,
                            ),
                            CompactKpiChip(
                              label: l10n.incExpKpiExpenses,
                              value: AuFormatters.formatSignedAud(
                                viewData.totalExpenses,
                              ),
                              color: scheme.error,
                            ),
                            CompactKpiChip(
                              label: l10n.incExpKpiNet,
                              value: AuFormatters.formatSignedAud(
                                viewData.netCashFlow,
                              ),
                              color: viewData.netCashFlow >= 0
                                  ? scheme.primary
                                  : scheme.error,
                            ),
                          ],
                        )
                      else
                        IntrinsicHeight(
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Expanded(
                                child: SummaryKpiCard(
                                  label: l10n.incExpKpiIncome,
                                  value: AuFormatters.formatSignedAud(
                                    viewData.totalIncome,
                                  ),
                                  color: scheme.primary,
                                  icon: Icons.arrow_upward,
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: SummaryKpiCard(
                                  label: l10n.incExpKpiExpenses,
                                  value: AuFormatters.formatSignedAud(
                                    viewData.totalExpenses,
                                  ),
                                  color: scheme.error,
                                  icon: Icons.arrow_downward,
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: SummaryKpiCard(
                                  label: l10n.incExpKpiNet,
                                  value: AuFormatters.formatSignedAud(
                                    viewData.netCashFlow,
                                  ),
                                  color: viewData.netCashFlow >= 0
                                      ? scheme.primary
                                      : scheme.error,
                                  icon: Icons.account_balance_wallet_outlined,
                                ),
                              ),
                            ],
                          ),
                        ),
                      const SizedBox(height: 10),
                      // Toolbar & collapsible filters card
                      Card(
                        margin: EdgeInsets.zero,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 10,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Wrap(
                                spacing: 8,
                                runSpacing: 8,
                                crossAxisAlignment: WrapCrossAlignment.center,
                                children: [
                                  FilledButton.icon(
                                    key: const Key('add_transaction_button'),
                                    onPressed: _openTransactionDialog,
                                    icon: const Icon(Icons.add, size: 18),
                                    label: Text(l10n.incExpAddTransaction),
                                  ),
                                  FilledButton.tonalIcon(
                                    key: const Key('bulk_move_service_button'),
                                    onPressed: _selectedIds.isEmpty
                                        ? null
                                        : _openBulkMoveDialog,
                                    icon: const Icon(
                                      Icons.drive_file_move_outlined,
                                      size: 18,
                                    ),
                                    label: Text(
                                      l10n.incExpBulkMoveButton(
                                        _selectedIds.length,
                                      ),
                                    ),
                                  ),
                                  OutlinedButton.icon(
                                    key: const Key('copy_period_button'),
                                    onPressed: availableMonths.isEmpty
                                        ? null
                                        : () => _openCopyPeriodDialog(
                                            availableMonths,
                                          ),
                                    icon: const Icon(
                                      Icons.copy_all_outlined,
                                      size: 18,
                                    ),
                                    label: Text(l10n.incExpCopyPeriodButton),
                                  ),
                                  Builder(
                                    builder: (context) {
                                      final isCustomSort =
                                          sortCriteria.length !=
                                              defaultTransactionSort.length ||
                                          sortCriteria.first !=
                                              defaultTransactionSort.first;
                                      final label = Text(
                                        sortCriteria.length > 1
                                            ? l10n.incExpSortButtonCount(
                                                sortCriteria.length,
                                              )
                                            : l10n.incExpSortButton,
                                      );
                                      return isCustomSort
                                          ? FilledButton.tonalIcon(
                                              key: const Key(
                                                'ledger_sort_button',
                                              ),
                                              onPressed: _openSortDialog,
                                              icon: const Icon(
                                                Icons.sort,
                                                size: 18,
                                              ),
                                              label: label,
                                            )
                                          : OutlinedButton.icon(
                                              key: const Key(
                                                'ledger_sort_button',
                                              ),
                                              onPressed: _openSortDialog,
                                              icon: const Icon(
                                                Icons.sort,
                                                size: 18,
                                              ),
                                              label: label,
                                            );
                                    },
                                  ),
                                  Chip(
                                    key: const Key('ledger_showing_count_chip'),
                                    visualDensity: VisualDensity.compact,
                                    label: Text(
                                      l10n.incExpShowingCount(
                                        rows.length,
                                        viewData.totalCount,
                                      ),
                                    ),
                                  ),
                                  if (compact)
                                    IconButton(
                                      tooltip: _filtersExpanded
                                          ? l10n.incExpHideFilters
                                          : l10n.incExpShowFilters,
                                      icon: Icon(
                                        _filtersExpanded
                                            ? Icons.expand_less
                                            : Icons.filter_list,
                                      ),
                                      onPressed: () => setState(
                                        () => _filtersExpanded =
                                            !_filtersExpanded,
                                      ),
                                    ),
                                  HelpInfoButton(
                                    helpId: 'sign_convention',
                                    termLabel: l10n.incExpTabLedger,
                                  ),
                                ],
                              ),
                              if (!compact || _filtersExpanded) ...[
                                const SizedBox(height: 10),
                                Wrap(
                                  spacing: 8,
                                  runSpacing: 8,
                                  crossAxisAlignment: WrapCrossAlignment.center,
                                  children: [
                                    SizedBox(
                                      width: compact ? 200 : 156,
                                      child: TextField(
                                        key: const Key('ledger_search_field'),
                                        controller: _searchCtrl,
                                        decoration: InputDecoration(
                                          isDense: true,
                                          prefixIcon: const Icon(
                                            Icons.search,
                                            size: 18,
                                          ),
                                          hintText:
                                              l10n.incExpFilterSearchHintShort,
                                          suffixIcon:
                                              _searchCtrl.text.isNotEmpty
                                              ? IconButton(
                                                  key: const Key(
                                                    'ledger_clear_search',
                                                  ),
                                                  tooltip:
                                                      l10n.commonClearSearch,
                                                  icon: const Icon(
                                                    Icons.clear,
                                                    size: 18,
                                                  ),
                                                  onPressed: () {
                                                    _searchCtrl.clear();
                                                    _onSearchChanged('');
                                                    setState(() {});
                                                  },
                                                )
                                              : null,
                                        ),
                                        onChanged: (q) {
                                          setState(() {});
                                          _onSearchChanged(q);
                                        },
                                      ),
                                    ),
                                    OutlinedButton.icon(
                                      key: const Key(
                                        'ledger_months_filter_button',
                                      ),
                                      onPressed: availableMonths.isEmpty
                                          ? null
                                          : () => _openMonthFilterDialog(
                                              availableMonths,
                                              filter,
                                            ),
                                      icon: const Icon(
                                        Icons.calendar_month_outlined,
                                        size: 18,
                                      ),
                                      label: Text(
                                        filter.yearMonths.isEmpty
                                            ? l10n.incExpFilterAllMonths
                                            : filter.yearMonths.length == 1
                                            ? filter.yearMonths.first
                                            : l10n.incExpMonthsSelectedCount(
                                                filter.yearMonths.length,
                                              ),
                                      ),
                                    ),
                                    SizedBox(
                                      width: 126,
                                      child: DropdownButtonFormField<int?>(
                                        key: ValueKey(
                                          'svc_$_filterResetVersion',
                                        ),
                                        initialValue:
                                            services.any(
                                              (s) => s.id == filter.serviceId,
                                            )
                                            ? filter.serviceId
                                            : null,
                                        isDense: true,
                                        isExpanded: true,
                                        decoration: InputDecoration(
                                          labelText: l10n.incExpColService,
                                        ),
                                        items: [
                                          DropdownMenuItem<int?>(
                                            value: null,
                                            child: Text(
                                              l10n.incExpFilterAllServices,
                                            ),
                                          ),
                                          for (final s in services)
                                            DropdownMenuItem<int?>(
                                              value: s.id,
                                              child: Text(
                                                s.name,
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                            ),
                                        ],
                                        onChanged: (v) =>
                                            ref
                                                .read(
                                                  ledgerFilterProvider.notifier,
                                                )
                                                .state = v == null
                                            ? filter.copyWith(
                                                clearService: true,
                                              )
                                            : filter.copyWith(serviceId: v),
                                      ),
                                    ),
                                    SizedBox(
                                      width: 126,
                                      child: DropdownButtonFormField<int?>(
                                        key: ValueKey(
                                          'acct_$_filterResetVersion',
                                        ),
                                        initialValue:
                                            accounts.any(
                                              (a) => a.id == filter.accountId,
                                            )
                                            ? filter.accountId
                                            : null,
                                        isDense: true,
                                        isExpanded: true,
                                        decoration: InputDecoration(
                                          labelText: l10n.incExpColAccount,
                                        ),
                                        items: [
                                          DropdownMenuItem<int?>(
                                            value: null,
                                            child: Text(
                                              l10n.incExpFilterAllAccounts,
                                            ),
                                          ),
                                          for (final a in accounts)
                                            DropdownMenuItem<int?>(
                                              value: a.id,
                                              child: Text(
                                                a.isActive
                                                    ? a.accountName
                                                    : '${a.accountName} (${l10n.incExpAccountClosedBadge})',
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                            ),
                                        ],
                                        onChanged: (v) =>
                                            ref
                                                .read(
                                                  ledgerFilterProvider.notifier,
                                                )
                                                .state = v == null
                                            ? filter.copyWith(
                                                clearAccount: true,
                                              )
                                            : filter.copyWith(accountId: v),
                                      ),
                                    ),
                                    FilterChip(
                                      visualDensity: VisualDensity.compact,
                                      label: Text(l10n.incExpTagCash),
                                      selected: filter.onlyCash,
                                      onSelected: (v) =>
                                          ref
                                              .read(
                                                ledgerFilterProvider.notifier,
                                              )
                                              .state = filter.copyWith(
                                            onlyCash: v,
                                          ),
                                    ),
                                    FilterChip(
                                      visualDensity: VisualDensity.compact,
                                      label: Text(l10n.incExpTagInvestment),
                                      selected: filter.onlyInvestment,
                                      onSelected: (v) =>
                                          ref
                                              .read(
                                                ledgerFilterProvider.notifier,
                                              )
                                              .state = filter.copyWith(
                                            onlyInvestment: v,
                                          ),
                                    ),
                                    FilterChip(
                                      visualDensity: VisualDensity.compact,
                                      label: Text(l10n.incExpTagTax),
                                      selected: filter.onlyTax,
                                      onSelected: (v) =>
                                          ref
                                              .read(
                                                ledgerFilterProvider.notifier,
                                              )
                                              .state = filter.copyWith(
                                            onlyTax: v,
                                          ),
                                    ),
                                    FilterChip(
                                      visualDensity: VisualDensity.compact,
                                      label: Text(l10n.incExpTagDiscretionary),
                                      selected: filter.onlyDiscretionary,
                                      onSelected: (v) =>
                                          ref
                                              .read(
                                                ledgerFilterProvider.notifier,
                                              )
                                              .state = filter.copyWith(
                                            onlyDiscretionary: v,
                                          ),
                                    ),
                                    if (!filter.isEmpty)
                                      TextButton(
                                        onPressed: () {
                                          _searchDebounce?.cancel();
                                          _searchCtrl.clear();
                                          setState(() => _filterResetVersion++);
                                          ref
                                                  .read(
                                                    ledgerFilterProvider
                                                        .notifier,
                                                  )
                                                  .state =
                                              const TransactionFilter();
                                        },
                                        child: Text(l10n.incExpFilterClear),
                                      ),
                                  ],
                                ),
                              ],
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      // Virtualised full-height table with sticky header & visible scrollbars
                      Expanded(
                        child: Card(
                          margin: EdgeInsets.zero,
                          clipBehavior: Clip.antiAlias,
                          child: rows.isEmpty
                              ? Center(
                                  child: Padding(
                                    padding: const EdgeInsets.all(24),
                                    child: Text(l10n.incExpNoTransactions),
                                  ),
                                )
                              : Scrollbar(
                                  controller: _horizontalCtrl,
                                  thumbVisibility: true,
                                  notificationPredicate: (n) =>
                                      n.metrics.axis == Axis.horizontal,
                                  child: SingleChildScrollView(
                                    controller: _horizontalCtrl,
                                    scrollDirection: Axis.horizontal,
                                    child: SizedBox(
                                      width: LedgerCols.totalWidth,
                                      child: Column(
                                        children: [
                                          LedgerHeaderRow(
                                            allSelected: allVisibleSelected,
                                            sortCriteria: sortCriteria,
                                            onSortFieldTap: _onHeaderSortTap,
                                            onToggleAll: (checked) =>
                                                _toggleSelectAllVisible(
                                                  rows,
                                                  checked,
                                                ),
                                          ),
                                          const Divider(height: 1),
                                          Expanded(
                                            child: Scrollbar(
                                              controller: _verticalCtrl,
                                              thumbVisibility: true,
                                              child: ListView.builder(
                                                key: const Key(
                                                  'virtualised_ledger_list',
                                                ),
                                                controller: _verticalCtrl,
                                                addSemanticIndexes: false,
                                                itemCount: rows.length,
                                                itemExtent: 52,
                                                itemBuilder: (context, index) {
                                                  final detail = rows[index];
                                                  final isSelected =
                                                      _selectedIds.contains(
                                                        detail.transaction.id,
                                                      );
                                                  return LedgerVirtualRow(
                                                    key: ValueKey(
                                                      detail.transaction.id,
                                                    ),
                                                    detail: detail,
                                                    isSelected: isSelected,
                                                    isAlternate: index.isOdd,
                                                    onToggleSelected: (val) {
                                                      setState(() {
                                                        if (val) {
                                                          _selectedIds.add(
                                                            detail
                                                                .transaction
                                                                .id,
                                                          );
                                                        } else {
                                                          _selectedIds.remove(
                                                            detail
                                                                .transaction
                                                                .id,
                                                          );
                                                        }
                                                      });
                                                    },
                                                    onInspect: () =>
                                                        _openDetailsDialog(
                                                          detail,
                                                        ),
                                                    onEdit: () =>
                                                        _openTransactionDialog(
                                                          existing: detail,
                                                        ),
                                                    onDelete: () =>
                                                        _deleteTransaction(
                                                          detail,
                                                        ),
                                                  );
                                                },
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                        ),
                      ),
                    ],
                  );
                },
              );
            },
          ),
        ),
      ),
    );
  }
}

