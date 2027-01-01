import 'package:flutter/material.dart';

import '../../../l10n/generated/app_localizations.dart';
import '../domain/income_expense_reports.dart';

/// Returns the localised column label for [field].
String transactionSortFieldLabel(
  AppLocalizations l10n,
  TransactionSortField field,
) {
  return switch (field) {
    TransactionSortField.dateApplied => l10n.incExpColDateApplied,
    TransactionSortField.datePaid => l10n.incExpColDatePaid,
    TransactionSortField.dateIssued => l10n.incExpColDateIssued,
    TransactionSortField.yearMonth => l10n.incExpColYearMonth,
    TransactionSortField.taxYear => l10n.incExpColTaxYear,
    TransactionSortField.account => l10n.incExpColAccount,
    TransactionSortField.accountNumber => l10n.incExpColAccountNumber,
    TransactionSortField.supplier => l10n.incExpColSupplier,
    TransactionSortField.provider => l10n.incExpColProvider,
    TransactionSortField.service => l10n.incExpColService,
    TransactionSortField.referenceNumber => l10n.incExpColRefNum,
    TransactionSortField.description => l10n.incExpColDescription,
    TransactionSortField.amount => l10n.incExpColAmount,
  };
}

/// Computes the next multi-field sort specification when the user clicks a
/// column header for [field].
///
/// If [field] is already active, toggles its direction in-place while
/// preserving multi-field priority order; otherwise switches to sorting by
/// [field] using its sensible default direction.
List<TransactionSortCriterion> toggleTransactionSortField(
  List<TransactionSortCriterion> current,
  TransactionSortField field,
) {
  final existingIndex = current.indexWhere((c) => c.field == field);
  if (existingIndex != -1) {
    final updated = List<TransactionSortCriterion>.of(current);
    final existing = updated[existingIndex];
    updated[existingIndex] = existing.copyWith(ascending: !existing.ascending);
    return List.unmodifiable(updated);
  }
  return List.unmodifiable([
    TransactionSortCriterion(
      field: field,
      ascending: !defaultDescendingForSortField(field),
    ),
  ]);
}

/// Reusable multi-field ascending/descending sort builder dialog shared by the
/// Transactions Ledger and Tax Report tables.
class TransactionSortDialog extends StatefulWidget {
  const TransactionSortDialog({
    super.key,
    required this.initialCriteria,
    this.availableFields = TransactionSortField.values,
    this.defaultSort = defaultTransactionSort,
  });

  final List<TransactionSortCriterion> initialCriteria;
  final List<TransactionSortField> availableFields;
  final List<TransactionSortCriterion> defaultSort;

  @override
  State<TransactionSortDialog> createState() => _TransactionSortDialogState();
}

class _TransactionSortDialogState extends State<TransactionSortDialog> {
  late List<TransactionSortCriterion> _criteria;

  @override
  void initState() {
    super.initState();
    final allowed = widget.availableFields.toSet();
    final validInitial = [
      for (final c in widget.initialCriteria)
        if (allowed.contains(c.field)) c,
    ];
    _criteria = List<TransactionSortCriterion>.of(
      validInitial.isEmpty ? widget.defaultSort : validInitial,
    );
  }

  List<TransactionSortField> _availableFieldsFor(int index) {
    final usedElsewhere = <TransactionSortField>{
      for (var i = 0; i < _criteria.length; i++)
        if (i != index) _criteria[i].field,
    };
    return [
      for (final f in widget.availableFields)
        if (!usedElsewhere.contains(f)) f,
    ];
  }

  TransactionSortField? _nextUnusedField() {
    final used = _criteria.map((c) => c.field).toSet();
    for (final f in widget.availableFields) {
      if (!used.contains(f)) return f;
    }
    return null;
  }

  void _addLevel() {
    final next = _nextUnusedField();
    if (next == null) return;
    setState(() {
      _criteria.add(
        TransactionSortCriterion(
          field: next,
          ascending: !defaultDescendingForSortField(next),
        ),
      );
    });
  }

  void _moveLevel(int index, int delta) {
    final target = index + delta;
    if (target < 0 || target >= _criteria.length) return;
    setState(() {
      final item = _criteria.removeAt(index);
      _criteria.insert(target, item);
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    final canAddMore = _nextUnusedField() != null;

    return AlertDialog(
      title: Text(l10n.incExpSortDialogTitle),
      content: SizedBox(
        width: 560,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxHeight: 420),
          child: SingleChildScrollView(
            primary: false,
            padding: const EdgeInsets.only(top: 6),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (var i = 0; i < _criteria.length; i++)
                  Builder(
                    builder: (context) {
                      final item = _criteria[i];
                      final options = _availableFieldsFor(i);
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: scheme.outlineVariant.withValues(
                                alpha: 0.6,
                              ),
                            ),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            crossAxisAlignment: WrapCrossAlignment.center,
                            children: [
                              SizedBox(
                                width: 72,
                                child: Text(
                                  '${i + 1}. ${i == 0 ? l10n.incExpSortLevelLabel : l10n.incExpSortThenByLabel}',
                                  style: Theme.of(context).textTheme.labelMedium
                                      ?.copyWith(fontWeight: FontWeight.w700),
                                ),
                              ),
                              SizedBox(
                                width: 175,
                                child: InputDecorator(
                                  decoration: const InputDecoration(
                                    isDense: true,
                                    contentPadding: EdgeInsets.symmetric(
                                      horizontal: 10,
                                      vertical: 4,
                                    ),
                                  ),
                                  child: DropdownButtonHideUnderline(
                                    child: DropdownButton<TransactionSortField>(
                                      key: ValueKey('sort_level_field_$i'),
                                      value: item.field,
                                      isDense: true,
                                      isExpanded: true,
                                      items: [
                                        for (final f in options)
                                          DropdownMenuItem(
                                            value: f,
                                            child: Text(
                                              transactionSortFieldLabel(
                                                l10n,
                                                f,
                                              ),
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                          ),
                                      ],
                                      onChanged: (v) {
                                        if (v == null) return;
                                        setState(() {
                                          _criteria[i] = item.copyWith(
                                            field: v,
                                          );
                                        });
                                      },
                                    ),
                                  ),
                                ),
                              ),
                              OutlinedButton.icon(
                                key: ValueKey('sort_level_dir_$i'),
                                onPressed: () {
                                  setState(() {
                                    _criteria[i] = item.copyWith(
                                      ascending: !item.ascending,
                                    );
                                  });
                                },
                                icon: Icon(
                                  item.ascending
                                      ? Icons.arrow_upward
                                      : Icons.arrow_downward,
                                  size: 16,
                                ),
                                label: Text(
                                  item.ascending
                                      ? l10n.incExpSortAscending
                                      : l10n.incExpSortDescending,
                                ),
                              ),
                              Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  IconButton(
                                    key: ValueKey('sort_level_up_$i'),
                                    tooltip: l10n.incExpSortMoveUp,
                                    visualDensity: VisualDensity.compact,
                                    icon: const Icon(
                                      Icons.keyboard_arrow_up,
                                      size: 20,
                                    ),
                                    onPressed: i > 0
                                        ? () => _moveLevel(i, -1)
                                        : null,
                                  ),
                                  IconButton(
                                    key: ValueKey('sort_level_down_$i'),
                                    tooltip: l10n.incExpSortMoveDown,
                                    visualDensity: VisualDensity.compact,
                                    icon: const Icon(
                                      Icons.keyboard_arrow_down,
                                      size: 20,
                                    ),
                                    onPressed: i < _criteria.length - 1
                                        ? () => _moveLevel(i, 1)
                                        : null,
                                  ),
                                  IconButton(
                                    key: ValueKey('sort_level_remove_$i'),
                                    tooltip: l10n.incExpSortRemoveLevel,
                                    visualDensity: VisualDensity.compact,
                                    icon: const Icon(Icons.close, size: 18),
                                    onPressed: _criteria.length > 1
                                        ? () => setState(
                                            () => _criteria.removeAt(i),
                                          )
                                        : null,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                Align(
                  alignment: Alignment.centerLeft,
                  child: TextButton.icon(
                    key: const Key('sort_add_level_button'),
                    onPressed: canAddMore ? _addLevel : null,
                    icon: const Icon(Icons.add, size: 18),
                    label: Text(l10n.incExpSortAddLevel),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      actions: [
        TextButton(
          key: const Key('sort_reset_button'),
          onPressed: () {
            setState(() {
              _criteria = List<TransactionSortCriterion>.of(widget.defaultSort);
            });
          },
          child: Text(l10n.incExpSortReset),
        ),
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.commonCancel),
        ),
        FilledButton(
          key: const Key('sort_apply_button'),
          onPressed: () => Navigator.of(
            context,
          ).pop(List<TransactionSortCriterion>.unmodifiable(_criteria)),
          child: Text(l10n.incExpApplyFilter),
        ),
      ],
    );
  }
}
