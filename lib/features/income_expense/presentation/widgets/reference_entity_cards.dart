import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/database/app_database.dart';
import '../../../../core/time/clock_provider.dart';
import '../../../../core/widgets/help_info_button.dart';
import '../../../../l10n/generated/app_localizations.dart';
import '../../application/income_expense_providers.dart';
import '../../data/income_expense_dao.dart';
import 'merge_reference_dialog.dart';

enum _RefSortOrder { nameAsc, mostTransactions, unusedFirst }

/// Shared search + sort filter bar used by Reference & Rules entity cards
/// (`TD-36`, `TD-47`, `TD-65`).
class _RefListFilterBar extends StatefulWidget {
  const _RefListFilterBar({
    required this.searchKey,
    required this.searchQuery,
    required this.onSearchChanged,
    required this.sortOrder,
    required this.onSortChanged,
    this.extraWidget,
  });

  final Key searchKey;
  final String searchQuery;
  final ValueChanged<String> onSearchChanged;
  final _RefSortOrder sortOrder;
  final ValueChanged<_RefSortOrder> onSortChanged;
  final Widget? extraWidget;

  @override
  State<_RefListFilterBar> createState() => _RefListFilterBarState();
}

class _RefListFilterBarState extends State<_RefListFilterBar> {
  late final TextEditingController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = TextEditingController(text: widget.searchQuery);
  }

  @override
  void didUpdateWidget(covariant _RefListFilterBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.searchQuery != _ctrl.text) {
      _ctrl.text = widget.searchQuery;
    }
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Wrap(
      spacing: 10,
      runSpacing: 8,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        SizedBox(
          width: 280,
          child: TextField(
            key: widget.searchKey,
            controller: _ctrl,
            decoration: InputDecoration(
              isDense: true,
              prefixIcon: const Icon(Icons.search, size: 18),
              hintText: l10n.incExpRefSearchHint,
              suffixIcon: widget.searchQuery.isNotEmpty
                  ? IconButton(
                      tooltip: l10n.commonClearSearch,
                      icon: const Icon(Icons.clear, size: 18),
                      onPressed: () {
                        _ctrl.clear();
                        widget.onSearchChanged('');
                      },
                    )
                  : null,
            ),
            onChanged: widget.onSearchChanged,
          ),
        ),
        SizedBox(
          width: 190,
          child: InputDecorator(
            decoration: const InputDecoration(
              isDense: true,
              contentPadding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<_RefSortOrder>(
                value: widget.sortOrder,
                isDense: true,
                isExpanded: true,
                items: [
                  DropdownMenuItem(
                    value: _RefSortOrder.nameAsc,
                    child: Text(l10n.incExpRefSortName),
                  ),
                  DropdownMenuItem(
                    value: _RefSortOrder.mostTransactions,
                    child: Text(l10n.incExpRefSortMostTxns),
                  ),
                  DropdownMenuItem(
                    value: _RefSortOrder.unusedFirst,
                    child: Text(l10n.incExpRefSortUnused),
                  ),
                ],
                onChanged: (v) {
                  if (v != null) widget.onSortChanged(v);
                },
              ),
            ),
          ),
        ),
        if (widget.extraWidget != null) widget.extraWidget!,
      ],
    );
  }
}

/// Shared Services CRUD + Merge card with search, sort, transaction counts, and
/// inline duplicate-name validation (`TD-25`, `TD-36`, `TD-47`).
class ServicesCard extends ConsumerStatefulWidget {
  const ServicesCard({super.key, required this.onDelete});

  final Future<void> Function(int id, String label) onDelete;

  @override
  ConsumerState<ServicesCard> createState() => _ServicesCardState();
}

class _ServicesCardState extends ConsumerState<ServicesCard> {
  String _query = '';
  _RefSortOrder _sort = _RefSortOrder.nameAsc;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final servicesAsync = ref.watch(servicesProvider);
    final counts = ref.watch(referenceTransactionCountsProvider);
    final services = servicesAsync.valueOrNull ?? const <ServiceRow>[];
    final mergeItems = [
      for (final s in services)
        MergeReferenceItem(
          id: s.id,
          name: s.name,
          transactionCount: counts.forService(s.id),
          locked: s.isSystemUnknown,
        ),
    ];
    final canMerge =
        mergeItems.length >= 2 && mergeItems.any((item) => !item.locked);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Wrap(
              spacing: 8,
              runSpacing: 8,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Text(
                  l10n.incExpSectionServices,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                HelpInfoButton(
                  helpId: 'income_expense_service_tags',
                  termLabel: l10n.incExpSectionServices,
                ),
                OutlinedButton.icon(
                  key: const Key('merge_services_button'),
                  onPressed: !canMerge
                      ? null
                      : () => openMergeReferenceDialog(
                          context: context,
                          entityLabel: l10n.incExpSectionServices,
                          items: mergeItems,
                          onMerge: (sourceIds, targetId) => ref
                              .read(incomeExpenseDaoProvider)
                              .mergeServices(
                                sourceIds: sourceIds,
                                targetId: targetId,
                                now: ref.read(clockProvider)(),
                              ),
                        ),
                  icon: const Icon(Icons.merge_type, size: 18),
                  label: Text(l10n.incExpMergeButton),
                ),
                FilledButton.tonalIcon(
                  key: const Key('add_service_button'),
                  onPressed: () => showDialog<void>(
                    context: context,
                    builder: (_) => _ServiceDialog(existingServices: services),
                  ),
                  icon: const Icon(Icons.add),
                  label: Text(l10n.incExpAddService),
                ),
              ],
            ),
            const SizedBox(height: 10),
            _RefListFilterBar(
              searchKey: const Key('ref_services_search'),
              searchQuery: _query,
              onSearchChanged: (v) => setState(() => _query = v),
              sortOrder: _sort,
              onSortChanged: (v) => setState(() => _sort = v),
            ),
            const SizedBox(height: 8),
            servicesAsync.when(
              loading: () => const LinearProgressIndicator(),
              error: (e, _) => Text(l10n.commonError(e.toString())),
              data: (rows) {
                final q = _query.trim().toLowerCase();
                final visible = [
                  for (final s in rows)
                    if (q.isEmpty || s.name.toLowerCase().contains(q)) s,
                ];
                visible.sort((a, b) {
                  if (a.isSystemUnknown != b.isSystemUnknown) {
                    return a.isSystemUnknown ? 1 : -1;
                  }
                  return switch (_sort) {
                    _RefSortOrder.nameAsc => a.name.toLowerCase().compareTo(
                      b.name.toLowerCase(),
                    ),
                    _RefSortOrder.mostTransactions =>
                      counts
                          .forService(b.id)
                          .compareTo(counts.forService(a.id)),
                    _RefSortOrder.unusedFirst =>
                      counts
                          .forService(a.id)
                          .compareTo(counts.forService(b.id)),
                  };
                });

                return Column(
                  children: [
                    for (final s in visible)
                      Builder(
                        builder: (context) {
                          final txCount = counts.forService(s.id);
                          return ListTile(
                            contentPadding: EdgeInsets.zero,
                            title: Text(s.name),
                            subtitle: Wrap(
                              spacing: 6,
                              runSpacing: 4,
                              crossAxisAlignment: WrapCrossAlignment.center,
                              children: [
                                Text(l10n.incExpTransactionCount(txCount)),
                                if (s.isCash)
                                  Chip(
                                    visualDensity: VisualDensity.compact,
                                    label: Text(l10n.incExpTagCash),
                                  ),
                                if (s.isInvestment)
                                  Chip(
                                    visualDensity: VisualDensity.compact,
                                    label: Text(l10n.incExpTagInvestment),
                                  ),
                                if (s.isTax)
                                  Chip(
                                    visualDensity: VisualDensity.compact,
                                    label: Text(l10n.incExpTagTax),
                                  ),
                                if (s.isDiscretionary)
                                  Chip(
                                    visualDensity: VisualDensity.compact,
                                    label: Text(l10n.incExpTagDiscretionary),
                                  ),
                              ],
                            ),
                            trailing: s.isSystemUnknown
                                ? null
                                : Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      IconButton(
                                        key: ValueKey('edit_service_${s.id}'),
                                        tooltip: l10n.commonEdit,
                                        icon: const Icon(Icons.edit_outlined),
                                        onPressed: () => showDialog<void>(
                                          context: context,
                                          builder: (_) => _ServiceDialog(
                                            existing: s,
                                            existingServices: services,
                                          ),
                                        ),
                                      ),
                                      IconButton(
                                        key: ValueKey('delete_service_${s.id}'),
                                        tooltip: txCount > 0
                                            ? l10n.incExpCannotDeleteWithTransactions(
                                                txCount,
                                              )
                                            : l10n.commonDelete,
                                        icon: const Icon(Icons.delete_outline),
                                        onPressed: txCount > 0
                                            ? null
                                            : () =>
                                                  widget.onDelete(s.id, s.name),
                                      ),
                                    ],
                                  ),
                          );
                        },
                      ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _ServiceDialog extends ConsumerStatefulWidget {
  const _ServiceDialog({this.existing, required this.existingServices});

  final ServiceRow? existing;
  final List<ServiceRow> existingServices;

  @override
  ConsumerState<_ServiceDialog> createState() => _ServiceDialogState();
}

class _ServiceDialogState extends ConsumerState<_ServiceDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameCtrl;
  late bool _isCash;
  late bool _isInvestment;
  late bool _isTax;
  late bool _isDiscretionary;
  String? _saveError;

  @override
  void initState() {
    super.initState();
    _nameCtrl = TextEditingController(text: widget.existing?.name ?? '');
    _isCash = widget.existing?.isCash ?? true;
    _isInvestment = widget.existing?.isInvestment ?? false;
    _isTax = widget.existing?.isTax ?? false;
    _isDiscretionary = widget.existing?.isDiscretionary ?? false;
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return AlertDialog(
      title: Text(l10n.incExpAddService),
      content: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextFormField(
              key: const Key('service_name_field'),
              controller: _nameCtrl,
              decoration: InputDecoration(
                labelText: l10n.incExpNameLabel,
                errorText: _saveError,
              ),
              onChanged: (_) {
                if (_saveError != null) setState(() => _saveError = null);
              },
              validator: (v) {
                final trimmed = (v ?? '').trim();
                if (trimmed.isEmpty) return l10n.settingsValidationRequired;
                final dup = widget.existingServices.any(
                  (s) =>
                      s.id != widget.existing?.id &&
                      s.name.toLowerCase() == trimmed.toLowerCase(),
                );
                if (dup) return l10n.commonDuplicateEntryError;
                return null;
              },
            ),
            CheckboxListTile(
              key: const Key('service_cash_checkbox'),
              contentPadding: EdgeInsets.zero,
              title: Text(l10n.incExpTagCash),
              value: _isCash,
              onChanged: (v) => setState(() => _isCash = v ?? true),
            ),
            CheckboxListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(l10n.incExpTagInvestment),
              value: _isInvestment,
              onChanged: (v) => setState(() => _isInvestment = v ?? false),
            ),
            CheckboxListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(l10n.incExpTagTax),
              value: _isTax,
              onChanged: (v) => setState(() => _isTax = v ?? false),
            ),
            CheckboxListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(l10n.incExpTagDiscretionary),
              value: _isDiscretionary,
              onChanged: (v) => setState(() => _isDiscretionary = v ?? false),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.commonCancel),
        ),
        FilledButton(
          onPressed: () async {
            if (!(_formKey.currentState?.validate() ?? false)) return;
            try {
              await ref
                  .read(incomeExpenseDaoProvider)
                  .saveService(
                    id: widget.existing?.id,
                    name: _nameCtrl.text,
                    isCash: _isCash,
                    isInvestment: _isInvestment,
                    isTax: _isTax,
                    isDiscretionary: _isDiscretionary,
                  );
              if (context.mounted) Navigator.of(context).pop();
            } on Exception {
              if (mounted) {
                setState(() => _saveError = l10n.commonDuplicateEntryError);
              }
            }
          },
          child: Text(l10n.commonSave),
        ),
      ],
    );
  }
}

/// Accounts CRUD + Closed-account flagging + Merge card with search, sort,
/// closed-account filter, and inline duplicate-number validation (`TD-25`,
/// `TD-36`, `TD-47`).
class AccountsCard extends ConsumerStatefulWidget {
  const AccountsCard({super.key, required this.onDelete});

  final Future<void> Function(int id, String label) onDelete;

  @override
  ConsumerState<AccountsCard> createState() => _AccountsCardState();
}

class _AccountsCardState extends ConsumerState<AccountsCard> {
  String _query = '';
  _RefSortOrder _sort = _RefSortOrder.nameAsc;
  bool _showClosed = true;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    final accountsAsync = ref.watch(accountsProvider);
    final counts = ref.watch(referenceTransactionCountsProvider);
    final accounts = accountsAsync.valueOrNull ?? const <AccountRow>[];
    final mergeItems = [
      for (final a in accounts)
        MergeReferenceItem(
          id: a.id,
          name: a.accountName,
          subtitle: a.accountNumber,
          transactionCount: counts.forAccount(a.id),
          locked: a.isSystemUnknown,
        ),
    ];
    final canMerge =
        mergeItems.length >= 2 && mergeItems.any((item) => !item.locked);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Wrap(
              spacing: 8,
              runSpacing: 8,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Text(
                  l10n.incExpSectionAccounts,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                HelpInfoButton(
                  helpId: 'account_closing_merging',
                  termLabel: l10n.incExpSectionAccounts,
                ),
                OutlinedButton.icon(
                  key: const Key('merge_accounts_button'),
                  onPressed: !canMerge
                      ? null
                      : () => openMergeReferenceDialog(
                          context: context,
                          entityLabel: l10n.incExpSectionAccounts,
                          items: mergeItems,
                          onMerge: (sourceIds, targetId) => ref
                              .read(incomeExpenseDaoProvider)
                              .mergeAccounts(
                                sourceIds: sourceIds,
                                targetId: targetId,
                                now: ref.read(clockProvider)(),
                              ),
                        ),
                  icon: const Icon(Icons.merge_type, size: 18),
                  label: Text(l10n.incExpMergeButton),
                ),
                FilledButton.tonalIcon(
                  key: const Key('add_account_button'),
                  onPressed: () => showDialog<void>(
                    context: context,
                    builder: (_) => _AccountDialog(existingAccounts: accounts),
                  ),
                  icon: const Icon(Icons.add),
                  label: Text(l10n.incExpAddAccount),
                ),
              ],
            ),
            const SizedBox(height: 10),
            _RefListFilterBar(
              searchKey: const Key('ref_accounts_search'),
              searchQuery: _query,
              onSearchChanged: (v) => setState(() => _query = v),
              sortOrder: _sort,
              onSortChanged: (v) => setState(() => _sort = v),
              extraWidget: FilterChip(
                key: const Key('ref_show_closed_accounts_chip'),
                visualDensity: VisualDensity.compact,
                label: Text(l10n.incExpShowClosedAccounts),
                selected: _showClosed,
                onSelected: (v) => setState(() => _showClosed = v),
              ),
            ),
            const SizedBox(height: 8),
            accountsAsync.when(
              loading: () => const LinearProgressIndicator(),
              error: (e, _) => Text(l10n.commonError(e.toString())),
              data: (rows) {
                final q = _query.trim().toLowerCase();
                final visible = [
                  for (final a in rows)
                    if ((_showClosed || a.isActive) &&
                        (q.isEmpty ||
                            a.accountName.toLowerCase().contains(q) ||
                            a.accountNumber.toLowerCase().contains(q) ||
                            a.institution.toLowerCase().contains(q)))
                      a,
                ];
                visible.sort((a, b) {
                  if (a.isSystemUnknown != b.isSystemUnknown) {
                    return a.isSystemUnknown ? 1 : -1;
                  }
                  return switch (_sort) {
                    _RefSortOrder.nameAsc => a.accountName
                        .toLowerCase()
                        .compareTo(b.accountName.toLowerCase()),
                    _RefSortOrder.mostTransactions =>
                      counts
                          .forAccount(b.id)
                          .compareTo(counts.forAccount(a.id)),
                    _RefSortOrder.unusedFirst =>
                      counts
                          .forAccount(a.id)
                          .compareTo(counts.forAccount(b.id)),
                  };
                });

                return Column(
                  children: [
                    for (final a in visible)
                      Builder(
                        builder: (context) {
                          final txCount = counts.forAccount(a.id);
                          return ListTile(
                            contentPadding: EdgeInsets.zero,
                            title: Wrap(
                              spacing: 8,
                              runSpacing: 4,
                              crossAxisAlignment: WrapCrossAlignment.center,
                              children: [
                                Text(
                                  a.accountName,
                                  style: a.isActive
                                      ? null
                                      : TextStyle(
                                          color: scheme.onSurfaceVariant,
                                        ),
                                ),
                                if (!a.isActive)
                                  Chip(
                                    key: ValueKey(
                                      'account_closed_badge_${a.id}',
                                    ),
                                    visualDensity: VisualDensity.compact,
                                    label: Text(l10n.incExpAccountClosedBadge),
                                  ),
                              ],
                            ),
                            subtitle: Text(
                              '${a.accountNumber} • ${a.institution} • ${l10n.incExpTransactionCount(txCount)}',
                            ),
                            trailing: a.isSystemUnknown
                                ? null
                                : Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      IconButton(
                                        key: ValueKey(
                                          'toggle_account_closed_${a.id}',
                                        ),
                                        tooltip: a.isActive
                                            ? l10n.incExpMarkAccountClosed
                                            : l10n.incExpReopenAccount,
                                        icon: Icon(
                                          a.isActive
                                              ? Icons.archive_outlined
                                              : Icons.unarchive_outlined,
                                        ),
                                        onPressed: () => ref
                                            .read(incomeExpenseDaoProvider)
                                            .setAccountActive(
                                              a.id,
                                              isActive: !a.isActive,
                                            ),
                                      ),
                                      IconButton(
                                        key: ValueKey('edit_account_${a.id}'),
                                        tooltip: l10n.incExpEditAccount,
                                        icon: const Icon(Icons.edit_outlined),
                                        onPressed: () => showDialog<void>(
                                          context: context,
                                          builder: (_) => _AccountDialog(
                                            existing: a,
                                            existingAccounts: accounts,
                                          ),
                                        ),
                                      ),
                                      IconButton(
                                        key: ValueKey('delete_account_${a.id}'),
                                        tooltip: txCount > 0
                                            ? l10n.incExpCannotDeleteWithTransactions(
                                                txCount,
                                              )
                                            : l10n.commonDelete,
                                        icon: const Icon(Icons.delete_outline),
                                        onPressed: txCount > 0
                                            ? null
                                            : () => widget.onDelete(
                                                a.id,
                                                a.accountName,
                                              ),
                                      ),
                                    ],
                                  ),
                          );
                        },
                      ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _AccountDialog extends ConsumerStatefulWidget {
  const _AccountDialog({this.existing, required this.existingAccounts});

  final AccountRow? existing;
  final List<AccountRow> existingAccounts;

  @override
  ConsumerState<_AccountDialog> createState() => _AccountDialogState();
}

class _AccountDialogState extends ConsumerState<_AccountDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _numCtrl;
  late final TextEditingController _nameCtrl;
  late final TextEditingController _instCtrl;
  late bool _isClosed;
  String? _saveError;

  @override
  void initState() {
    super.initState();
    _numCtrl = TextEditingController(text: widget.existing?.accountNumber ?? '');
    _nameCtrl = TextEditingController(text: widget.existing?.accountName ?? '');
    _instCtrl = TextEditingController(
      text: widget.existing?.institution ?? 'NAB',
    );
    _isClosed = !(widget.existing?.isActive ?? true);
  }

  @override
  void dispose() {
    _numCtrl.dispose();
    _nameCtrl.dispose();
    _instCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final existingType = FinancialAccountType.values.firstWhere(
      (t) => t.name == widget.existing?.accountType,
      orElse: () => FinancialAccountType.bank,
    );
    return AlertDialog(
      title: Text(
        widget.existing == null
            ? l10n.incExpAddAccount
            : l10n.incExpEditAccount,
      ),
      content: SizedBox(
        width: 420,
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                key: const Key('account_number_field'),
                controller: _numCtrl,
                decoration: InputDecoration(
                  labelText: l10n.incExpAccountNumber,
                  errorText: _saveError,
                ),
                onChanged: (_) {
                  if (_saveError != null) setState(() => _saveError = null);
                },
                validator: (v) {
                  final trimmed = (v ?? '').trim();
                  if (trimmed.isEmpty) return l10n.settingsValidationRequired;
                  final dup = widget.existingAccounts.any(
                    (a) =>
                        a.id != widget.existing?.id &&
                        a.accountNumber.toLowerCase() == trimmed.toLowerCase(),
                  );
                  if (dup) return l10n.commonDuplicateEntryError;
                  return null;
                },
              ),
              const SizedBox(height: 10),
              TextFormField(
                key: const Key('account_name_field'),
                controller: _nameCtrl,
                decoration: InputDecoration(labelText: l10n.incExpAccountName),
                validator: (v) => (v == null || v.trim().isEmpty)
                    ? l10n.settingsValidationRequired
                    : null,
              ),
              const SizedBox(height: 10),
              TextFormField(
                controller: _instCtrl,
                decoration: InputDecoration(labelText: l10n.incExpInstitution),
              ),
              const SizedBox(height: 8),
              CheckboxListTile(
                key: const Key('account_closed_checkbox'),
                contentPadding: EdgeInsets.zero,
                title: Text(l10n.incExpAccountClosedLabel),
                subtitle: Text(l10n.incExpAccountClosedSubtitle),
                value: _isClosed,
                onChanged: (v) => setState(() => _isClosed = v ?? false),
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.commonCancel),
        ),
        FilledButton(
          onPressed: () async {
            if (!(_formKey.currentState?.validate() ?? false)) return;
            try {
              await ref
                  .read(incomeExpenseDaoProvider)
                  .saveAccount(
                    id: widget.existing?.id,
                    accountNumber: _numCtrl.text,
                    accountName: _nameCtrl.text,
                    institution: _instCtrl.text.trim().isEmpty
                        ? 'NAB'
                        : _instCtrl.text,
                    accountType: existingType,
                    isActive: !_isClosed,
                  );
              if (context.mounted) Navigator.of(context).pop();
            } on Exception {
              if (mounted) {
                setState(() => _saveError = l10n.commonDuplicateEntryError);
              }
            }
          },
          child: Text(l10n.commonSave),
        ),
      ],
    );
  }
}

/// Reusable Suppliers / Providers CRUD + Merge card with search, sort,
/// transaction counts, and inline duplicate-name validation.
class SimpleNamedListCard extends StatefulWidget {
  const SimpleNamedListCard({
    super.key,
    required this.entityKeyPrefix,
    required this.title,
    required this.addLabel,
    required this.itemsAsync,
    required this.onSave,
    required this.onDelete,
    required this.onMerge,
  });

  final String entityKeyPrefix;
  final String title;
  final String addLabel;
  final AsyncValue<List<MergeReferenceItem>> itemsAsync;
  final Future<int> Function(int? id, String name) onSave;
  final Future<void> Function(int id, String label) onDelete;
  final Future<MergeReferenceResult> Function(List<int> sourceIds, int targetId)
  onMerge;

  @override
  State<SimpleNamedListCard> createState() => _SimpleNamedListCardState();
}

class _SimpleNamedListCardState extends State<SimpleNamedListCard> {
  String _query = '';
  _RefSortOrder _sort = _RefSortOrder.nameAsc;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final items = widget.itemsAsync.valueOrNull ?? const <MergeReferenceItem>[];
    final canMerge = items.length >= 2 && items.any((item) => !item.locked);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Wrap(
              spacing: 8,
              runSpacing: 8,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Text(
                  widget.title,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                HelpInfoButton(
                  helpId: 'account_closing_merging',
                  termLabel: widget.title,
                ),
                OutlinedButton.icon(
                  key: Key('merge_${widget.entityKeyPrefix}_button'),
                  onPressed: !canMerge
                      ? null
                      : () => openMergeReferenceDialog(
                          context: context,
                          entityLabel: widget.title,
                          items: items,
                          onMerge: widget.onMerge,
                        ),
                  icon: const Icon(Icons.merge_type, size: 18),
                  label: Text(l10n.incExpMergeButton),
                ),
                FilledButton.tonalIcon(
                  onPressed: () => showDialog<void>(
                    context: context,
                    builder: (_) => _SimpleNameDialog(
                      title: widget.addLabel,
                      existingItems: items,
                      onSave: widget.onSave,
                    ),
                  ),
                  icon: const Icon(Icons.add),
                  label: Text(widget.addLabel),
                ),
              ],
            ),
            const SizedBox(height: 10),
            _RefListFilterBar(
              searchKey: Key('ref_${widget.entityKeyPrefix}_search'),
              searchQuery: _query,
              onSearchChanged: (v) => setState(() => _query = v),
              sortOrder: _sort,
              onSortChanged: (v) => setState(() => _sort = v),
            ),
            const SizedBox(height: 8),
            widget.itemsAsync.when(
              loading: () => const LinearProgressIndicator(),
              error: (e, _) => Text(l10n.commonError(e.toString())),
              data: (rows) {
                final q = _query.trim().toLowerCase();
                final visible = [
                  for (final item in rows)
                    if (q.isEmpty || item.name.toLowerCase().contains(q)) item,
                ];
                visible.sort((a, b) {
                  if (a.locked != b.locked) return a.locked ? 1 : -1;
                  return switch (_sort) {
                    _RefSortOrder.nameAsc => a.name.toLowerCase().compareTo(
                      b.name.toLowerCase(),
                    ),
                    _RefSortOrder.mostTransactions => b.transactionCount
                        .compareTo(a.transactionCount),
                    _RefSortOrder.unusedFirst => a.transactionCount.compareTo(
                      b.transactionCount,
                    ),
                  };
                });

                return Column(
                  children: [
                    for (final item in visible)
                      ListTile(
                        contentPadding: EdgeInsets.zero,
                        title: Text(item.name),
                        subtitle: Text(
                          l10n.incExpTransactionCount(item.transactionCount),
                        ),
                        trailing: item.locked
                            ? null
                            : Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  IconButton(
                                    key: ValueKey(
                                      'edit_${widget.entityKeyPrefix}_${item.id}',
                                    ),
                                    tooltip: l10n.commonEdit,
                                    icon: const Icon(Icons.edit_outlined),
                                    onPressed: () => showDialog<void>(
                                      context: context,
                                      builder: (_) => _SimpleNameDialog(
                                        title: widget.addLabel,
                                        existingId: item.id,
                                        initialName: item.name,
                                        existingItems: items,
                                        onSave: widget.onSave,
                                      ),
                                    ),
                                  ),
                                  IconButton(
                                    key: ValueKey(
                                      'delete_${widget.entityKeyPrefix}_${item.id}',
                                    ),
                                    tooltip: item.transactionCount > 0
                                        ? l10n.incExpCannotDeleteWithTransactions(
                                            item.transactionCount,
                                          )
                                        : l10n.commonDelete,
                                    icon: const Icon(Icons.delete_outline),
                                    onPressed: item.transactionCount > 0
                                        ? null
                                        : () => widget.onDelete(
                                            item.id,
                                            item.name,
                                          ),
                                  ),
                                ],
                              ),
                      ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _SimpleNameDialog extends StatefulWidget {
  const _SimpleNameDialog({
    required this.title,
    required this.existingItems,
    required this.onSave,
    this.existingId,
    this.initialName,
  });

  final String title;
  final List<MergeReferenceItem> existingItems;
  final Future<int> Function(int? id, String name) onSave;
  final int? existingId;
  final String? initialName;

  @override
  State<_SimpleNameDialog> createState() => _SimpleNameDialogState();
}

class _SimpleNameDialogState extends State<_SimpleNameDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _ctrl = TextEditingController(
    text: widget.initialName ?? '',
  );
  String? _saveError;

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return AlertDialog(
      title: Text(widget.title),
      content: Form(
        key: _formKey,
        child: TextFormField(
          controller: _ctrl,
          decoration: InputDecoration(
            labelText: l10n.incExpNameLabel,
            errorText: _saveError,
          ),
          onChanged: (_) {
            if (_saveError != null) setState(() => _saveError = null);
          },
          validator: (v) {
            final trimmed = (v ?? '').trim();
            if (trimmed.isEmpty) return l10n.settingsValidationRequired;
            final dup = widget.existingItems.any(
              (item) =>
                  item.id != widget.existingId &&
                  item.name.toLowerCase() == trimmed.toLowerCase(),
            );
            if (dup) return l10n.commonDuplicateEntryError;
            return null;
          },
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.commonCancel),
        ),
        FilledButton(
          onPressed: () async {
            if (!(_formKey.currentState?.validate() ?? false)) return;
            try {
              await widget.onSave(widget.existingId, _ctrl.text);
              if (context.mounted) Navigator.of(context).pop();
            } on Exception {
              if (mounted) {
                setState(() => _saveError = l10n.commonDuplicateEntryError);
              }
            }
          },
          child: Text(l10n.commonSave),
        ),
      ],
    );
  }
}
