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

/// Fixed column widths for the virtualised spreadsheet ledger.
///
/// The first 8 columns (~1,018 px) fit completely inside a standard 1280 px
/// desktop viewport with zero horizontal scrolling, while dragging the visible
/// horizontal scrollbar exposes all remaining historical fields.
abstract final class _LedgerCols {
  static const double checkbox = 42;
  static const double dateApplied = 116;
  static const double account = 120;
  static const double supplier = 136;
  static const double service = 170;
  static const double description = 162;
  static const double amount = 108;
  static const double actions = 122;
  static const double datePaid = 108;
  static const double dateIssued = 112;
  static const double yearMonth = 88;
  static const double taxYear = 106;
  static const double accountNumber = 128;
  static const double provider = 126;
  static const double refNum = 120;
  static const double horizontalPadding = 24;

  static const double totalWidth =
      checkbox +
      dateApplied +
      account +
      supplier +
      service +
      description +
      amount +
      actions +
      datePaid +
      dateIssued +
      yearMonth +
      taxYear +
      accountNumber +
      provider +
      refNum +
      horizontalPadding;
}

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
                            _CompactKpiChip(
                              label: l10n.incExpKpiIncome,
                              value: AuFormatters.formatSignedAud(
                                viewData.totalIncome,
                              ),
                              color: scheme.primary,
                            ),
                            _CompactKpiChip(
                              label: l10n.incExpKpiExpenses,
                              value: AuFormatters.formatSignedAud(
                                viewData.totalExpenses,
                              ),
                              color: scheme.error,
                            ),
                            _CompactKpiChip(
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
                                child: _SummaryKpiCard(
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
                                child: _SummaryKpiCard(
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
                                child: _SummaryKpiCard(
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
                                      width: compact ? 185 : 162,
                                      child: TextField(
                                        key: const Key('ledger_search_field'),
                                        controller: _searchCtrl,
                                        decoration: InputDecoration(
                                          isDense: true,
                                          prefixIcon: const Icon(
                                            Icons.search,
                                            size: 18,
                                          ),
                                          labelText:
                                              l10n.incExpFilterSearchHint,
                                        ),
                                        onChanged: _onSearchChanged,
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
                                      width: _LedgerCols.totalWidth,
                                      child: Column(
                                        children: [
                                          _LedgerHeaderRow(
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
                                                  return _LedgerVirtualRow(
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

class _LedgerHeaderRow extends StatelessWidget {
  const _LedgerHeaderRow({
    required this.allSelected,
    required this.sortCriteria,
    required this.onSortFieldTap,
    required this.onToggleAll,
  });

  final bool allSelected;
  final List<TransactionSortCriterion> sortCriteria;
  final ValueChanged<TransactionSortField> onSortFieldTap;
  final ValueChanged<bool> onToggleAll;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    final baseStyle = Theme.of(
      context,
    ).textTheme.labelMedium?.copyWith(fontWeight: FontWeight.w700);

    Widget staticCell(
      String text,
      double width, {
      TextAlign align = TextAlign.left,
    }) {
      return SizedBox(
        width: width,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 6),
          child: Text(
            text,
            style: baseStyle,
            textAlign: align,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      );
    }

    Widget sortCell(
      TransactionSortField field,
      double width, {
      bool alignRight = false,
    }) {
      final sortIndex = sortCriteria.indexWhere((c) => c.field == field);
      final active = sortIndex != -1;
      final criterion = active ? sortCriteria[sortIndex] : null;
      final labelStyle = active
          ? baseStyle?.copyWith(color: scheme.primary)
          : baseStyle;

      return SizedBox(
        width: width,
        height: 44,
        child: InkWell(
          key: ValueKey('ledger_sort_col_${field.name}'),
          onTap: () => onSortFieldTap(field),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6),
            child: Row(
              mainAxisAlignment: alignRight
                  ? MainAxisAlignment.end
                  : MainAxisAlignment.start,
              children: [
                Flexible(
                  child: Text(
                    transactionSortFieldLabel(l10n, field),
                    style: labelStyle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                if (criterion != null) ...[
                  const SizedBox(width: 2),
                  Icon(
                    criterion.ascending
                        ? Icons.arrow_upward
                        : Icons.arrow_downward,
                    size: 14,
                    color: scheme.primary,
                  ),
                  if (sortCriteria.length > 1)
                    Text(
                      '${sortIndex + 1}',
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        fontSize: 10,
                        fontWeight: FontWeight.w800,
                        color: scheme.primary,
                      ),
                    ),
                ],
              ],
            ),
          ),
        ),
      );
    }

    return Container(
      height: 44,
      color: scheme.surfaceContainerHighest.withValues(alpha: 0.55),
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Row(
        children: [
          SizedBox(
            width: _LedgerCols.checkbox,
            child: Checkbox(
              value: allSelected,
              onChanged: (v) => onToggleAll(v ?? false),
            ),
          ),
          sortCell(TransactionSortField.dateApplied, _LedgerCols.dateApplied),
          sortCell(TransactionSortField.account, _LedgerCols.account),
          sortCell(TransactionSortField.supplier, _LedgerCols.supplier),
          sortCell(TransactionSortField.service, _LedgerCols.service),
          sortCell(TransactionSortField.description, _LedgerCols.description),
          sortCell(
            TransactionSortField.amount,
            _LedgerCols.amount,
            alignRight: true,
          ),
          staticCell(
            l10n.incExpColActions,
            _LedgerCols.actions,
            align: TextAlign.center,
          ),
          sortCell(TransactionSortField.datePaid, _LedgerCols.datePaid),
          sortCell(TransactionSortField.dateIssued, _LedgerCols.dateIssued),
          sortCell(TransactionSortField.yearMonth, _LedgerCols.yearMonth),
          sortCell(TransactionSortField.taxYear, _LedgerCols.taxYear),
          sortCell(
            TransactionSortField.accountNumber,
            _LedgerCols.accountNumber,
          ),
          sortCell(TransactionSortField.provider, _LedgerCols.provider),
          sortCell(TransactionSortField.referenceNumber, _LedgerCols.refNum),
        ],
      ),
    );
  }
}

class _LedgerVirtualRow extends StatelessWidget {
  const _LedgerVirtualRow({
    super.key,
    required this.detail,
    required this.isSelected,
    required this.isAlternate,
    required this.onToggleSelected,
    required this.onInspect,
    required this.onEdit,
    required this.onDelete,
  });

  final TransactionDetail detail;
  final bool isSelected;
  final bool isAlternate;
  final ValueChanged<bool> onToggleSelected;
  final VoidCallback onInspect;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    final bodyStyle = Theme.of(context).textTheme.bodySmall;
    final txn = detail.transaction;
    final desc = txn.description ?? '';

    Widget textCell(
      String text,
      double width, {
      TextAlign align = TextAlign.left,
      TextStyle? style,
    }) {
      return SizedBox(
        width: width,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 6),
          child: Text(
            text,
            style: style ?? bodyStyle,
            textAlign: align,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      );
    }

    final bgColor = isSelected
        ? scheme.primaryContainer.withValues(alpha: 0.35)
        : (isAlternate
              ? scheme.surfaceContainerLowest.withValues(alpha: 0.65)
              : Colors.transparent);

    return RepaintBoundary(
      child: Semantics(
        container: true,
        explicitChildNodes: true,
        child: Material(
          color: bgColor,
          child: InkWell(
            onTap: onInspect,
            child: Container(
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(
                    color: scheme.outlineVariant.withValues(alpha: 0.35),
                  ),
                ),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Row(
                children: [
                  SizedBox(
                    width: _LedgerCols.checkbox,
                    child: Checkbox(
                      value: isSelected,
                      onChanged: (v) => onToggleSelected(v ?? false),
                    ),
                  ),
                  textCell(
                    AuFormatters.formatDate(detail.dateApplied),
                    _LedgerCols.dateApplied,
                  ),
                  textCell(
                    detail.account.accountName,
                    _LedgerCols.account,
                  ),
                  textCell(
                    detail.supplier.name,
                    _LedgerCols.supplier,
                  ),
                  SizedBox(
                    width: _LedgerCols.service,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 6),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            detail.service.name,
                            style: bodyStyle?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          if (detail.service.isCash ||
                              detail.service.isInvestment ||
                              detail.service.isTax ||
                              detail.service.isDiscretionary)
                            Padding(
                              padding: const EdgeInsets.only(top: 2),
                              child: FittedBox(
                                fit: BoxFit.scaleDown,
                                alignment: Alignment.centerLeft,
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    if (detail.service.isCash)
                                      _TinyTagBadge(
                                        label: l10n.incExpTagCash,
                                        color: scheme.onSurfaceVariant,
                                      ),
                                    if (detail.service.isInvestment)
                                      _TinyTagBadge(
                                        label: l10n.incExpTagInvestment,
                                        color: scheme.primary,
                                      ),
                                    if (detail.service.isTax)
                                      _TinyTagBadge(
                                        label: l10n.incExpTagTax,
                                        color: scheme.tertiary,
                                      ),
                                    if (detail.service.isDiscretionary)
                                      _TinyTagBadge(
                                        label: l10n.incExpTagDiscretionary,
                                        color: scheme.secondary,
                                      ),
                                  ],
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                  textCell(desc, _LedgerCols.description),
                  textCell(
                    AuFormatters.formatSignedAud(txn.amount),
                    _LedgerCols.amount,
                    align: TextAlign.right,
                    style: bodyStyle?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: txn.amount >= 0 ? scheme.primary : scheme.error,
                    ),
                  ),
                  SizedBox(
                    width: _LedgerCols.actions,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        IconButton(
                          tooltip: l10n.incExpViewDetails,
                          visualDensity: VisualDensity.compact,
                          padding: EdgeInsets.zero,
                          constraints: const BoxConstraints(
                            minWidth: 30,
                            minHeight: 30,
                          ),
                          icon: const Icon(
                            Icons.visibility_outlined,
                            size: 17,
                          ),
                          onPressed: onInspect,
                        ),
                        IconButton(
                          tooltip: l10n.incExpEditTransaction,
                          visualDensity: VisualDensity.compact,
                          padding: EdgeInsets.zero,
                          constraints: const BoxConstraints(
                            minWidth: 30,
                            minHeight: 30,
                          ),
                          icon: const Icon(Icons.edit_outlined, size: 17),
                          onPressed: onEdit,
                        ),
                        IconButton(
                          tooltip: l10n.incExpDeleteTransaction,
                          visualDensity: VisualDensity.compact,
                          padding: EdgeInsets.zero,
                          constraints: const BoxConstraints(
                            minWidth: 30,
                            minHeight: 30,
                          ),
                          icon: const Icon(Icons.delete_outline, size: 17),
                          onPressed: onDelete,
                        ),
                      ],
                    ),
                  ),
                  textCell(
                    AuFormatters.formatDate(txn.datePaid),
                    _LedgerCols.datePaid,
                  ),
                  textCell(
                    txn.dateIssued != null
                        ? AuFormatters.formatDate(txn.dateIssued!)
                        : '\u2014',
                    _LedgerCols.dateIssued,
                  ),
                  textCell(detail.yearMonth, _LedgerCols.yearMonth),
                  textCell(detail.taxYearLabel, _LedgerCols.taxYear),
                  textCell(
                    detail.account.accountNumber,
                    _LedgerCols.accountNumber,
                  ),
                  textCell(
                    detail.provider?.name ?? '\u2014',
                    _LedgerCols.provider,
                  ),
                  textCell(
                    txn.referenceNumber ?? '\u2014',
                    _LedgerCols.refNum,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _TinyTagBadge extends StatelessWidget {
  const _TinyTagBadge({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: 4),
      padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w600,
          color: color,
        ),
      ),
    );
  }
}

class _CompactKpiChip extends StatelessWidget {
  const _CompactKpiChip({
    required this.label,
    required this.value,
    required this.color,
  });

  final String label;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Chip(
      visualDensity: VisualDensity.compact,
      label: Text(
        '$label: $value',
        style: TextStyle(color: color, fontWeight: FontWeight.w700),
      ),
    );
  }
}

class _SummaryKpiCard extends StatelessWidget {
  const _SummaryKpiCard({
    required this.label,
    required this.value,
    required this.color,
    required this.icon,
  });

  final String label;
  final String value;
  final Color color;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        child: Row(
          children: [
            Icon(icon, color: color, size: 20),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label, style: Theme.of(context).textTheme.labelMedium),
                  const SizedBox(height: 2),
                  Text(
                    value,
                    style: Theme.of(context).textTheme.titleMedium
                        ?.copyWith(color: color, fontWeight: FontWeight.w700),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

