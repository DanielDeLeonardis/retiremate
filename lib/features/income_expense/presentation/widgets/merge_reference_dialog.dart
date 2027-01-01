import 'package:flutter/material.dart';

import '../../../../l10n/generated/app_localizations.dart';
import '../../data/income_expense_dao.dart';

/// Descriptor for an item participating in a reference merge operation
/// (Service, Account, Supplier, or Provider).
class MergeReferenceItem {
  const MergeReferenceItem({
    required this.id,
    required this.name,
    required this.transactionCount,
    this.subtitle,
    this.locked = false,
  });

  final int id;
  final String name;
  final int transactionCount;
  final String? subtitle;
  final bool locked;
}

/// Opens [MergeReferenceDialog] and executes [onMerge] atomically when
/// confirmed, displaying a localised summary snackbar.
Future<void> openMergeReferenceDialog({
  required BuildContext context,
  required String entityLabel,
  required List<MergeReferenceItem> items,
  required Future<MergeReferenceResult> Function(
    List<int> sourceIds,
    int targetId,
  )
  onMerge,
}) async {
  final choice =
      await showDialog<({int targetId, List<int> sourceIds, String targetName})>(
        context: context,
        builder: (_) =>
            MergeReferenceDialog(entityLabel: entityLabel, items: items),
      );
  if (choice == null || !context.mounted) return;
  final result = await onMerge(choice.sourceIds, choice.targetId);
  if (!context.mounted) return;
  final l10n = AppLocalizations.of(context);
  ScaffoldMessenger.of(context)
    ..clearSnackBars()
    ..showSnackBar(
      SnackBar(
        content: Text(
          l10n.incExpMergeSuccess(
            result.mergedSourceCount,
            choice.targetName,
            result.updatedTransactionsCount,
          ),
        ),
      ),
    );
}

/// Dialog enabling users to merge one or more duplicate Services, Accounts,
/// Suppliers, or Providers into a single kept target.
class MergeReferenceDialog extends StatefulWidget {
  const MergeReferenceDialog({
    super.key,
    required this.entityLabel,
    required this.items,
  });

  final String entityLabel;
  final List<MergeReferenceItem> items;

  @override
  State<MergeReferenceDialog> createState() => _MergeReferenceDialogState();
}

class _MergeReferenceDialogState extends State<MergeReferenceDialog> {
  late int _targetId;
  final Set<int> _selectedSourceIds = <int>{};
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    final firstNonLocked = widget.items.firstWhere(
      (i) => !i.locked,
      orElse: () => widget.items.first,
    );
    _targetId = firstNonLocked.id;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    final targetItem = widget.items.firstWhere((i) => i.id == _targetId);
    final allSources = [
      for (final item in widget.items)
        if (!item.locked && item.id != _targetId) item,
    ];
    final q = _searchQuery.trim().toLowerCase();
    final visibleSources = q.isEmpty
        ? allSources
        : [
            for (final item in allSources)
              if (item.name.toLowerCase().contains(q) ||
                  (item.subtitle?.toLowerCase().contains(q) ?? false))
                item,
          ];
    final reassignedTxns = allSources
        .where((i) => _selectedSourceIds.contains(i.id))
        .fold<int>(0, (sum, i) => sum + i.transactionCount);

    return AlertDialog(
      title: Text(l10n.incExpMergeTitle(widget.entityLabel)),
      content: SizedBox(
        width: 480,
        child: Padding(
          padding: const EdgeInsets.only(top: 8),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              InputDecorator(
                decoration: InputDecoration(
                  labelText: l10n.incExpMergeTargetLabel,
                  isDense: true,
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<int>(
                    key: const Key('merge_target_dropdown'),
                    value: _targetId,
                    isDense: true,
                    isExpanded: true,
                    items: [
                      for (final item in widget.items)
                        DropdownMenuItem<int>(
                          value: item.id,
                          child: Text(
                            '${item.name}'
                            '${item.subtitle != null ? ' (${item.subtitle})' : ''}'
                            ' — ${l10n.incExpTransactionCount(item.transactionCount)}',
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                    ],
                    onChanged: (v) {
                      if (v == null) return;
                      setState(() {
                        _targetId = v;
                        _selectedSourceIds.remove(v);
                      });
                    },
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Text(
                l10n.incExpMergeSourcesLabel,
                style: Theme.of(
                  context,
                ).textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 6),
              TextField(
                key: const Key('merge_search_field'),
                decoration: InputDecoration(
                  isDense: true,
                  prefixIcon: const Icon(Icons.search, size: 18),
                  hintText: l10n.incExpMergeSearchHint,
                ),
                onChanged: (v) => setState(() => _searchQuery = v),
              ),
              const SizedBox(height: 8),
              ConstrainedBox(
                constraints: const BoxConstraints(maxHeight: 240),
                child: visibleSources.isEmpty
                    ? Padding(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        child: Text(l10n.incExpMergeEmptySources),
                      )
                    : SingleChildScrollView(
                        primary: false,
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            for (final item in visibleSources)
                              CheckboxListTile(
                                key: ValueKey('merge_source_${item.id}'),
                                dense: true,
                                contentPadding: EdgeInsets.zero,
                                title: Text(item.name),
                                subtitle: Text(
                                  item.subtitle != null
                                      ? '${item.subtitle} • ${l10n.incExpTransactionCount(item.transactionCount)}'
                                      : l10n.incExpTransactionCount(
                                          item.transactionCount,
                                        ),
                                ),
                                value: _selectedSourceIds.contains(item.id),
                                onChanged: (checked) {
                                  setState(() {
                                    if (checked ?? false) {
                                      _selectedSourceIds.add(item.id);
                                    } else {
                                      _selectedSourceIds.remove(item.id);
                                    }
                                  });
                                },
                              ),
                          ],
                        ),
                      ),
              ),
              if (_selectedSourceIds.isNotEmpty) ...[
                const SizedBox(height: 10),
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: scheme.secondaryContainer.withValues(alpha: 0.45),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    l10n.incExpMergePreview(
                      _selectedSourceIds.length,
                      targetItem.name,
                      reassignedTxns,
                    ),
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ),
              ],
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
          key: const Key('confirm_merge_button'),
          onPressed: _selectedSourceIds.isEmpty
              ? null
              : () => Navigator.of(context).pop((
                  targetId: _targetId,
                  sourceIds: _selectedSourceIds.toList(),
                  targetName: targetItem.name,
                )),
          child: Text(l10n.incExpMergeButton),
        ),
      ],
    );
  }
}
