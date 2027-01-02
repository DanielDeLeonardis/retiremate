import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/formatting/au_formatters.dart';
import '../../../../core/time/clock_provider.dart';
import '../../../../core/widgets/au_date_picker_field.dart';
import '../../../../l10n/generated/app_localizations.dart';
import '../../application/superannuation_providers.dart';
import '../../data/superannuation_dao.dart';
import '../../domain/superannuation_calculator.dart';
import '../../domain/superannuation_models.dart';

class _AllocationDraft {
  _AllocationDraft({required String category, required double pct})
      : categoryCtrl = TextEditingController(text: category),
        pctCtrl = TextEditingController(
          text: pct == pct.roundToDouble()
              ? pct.round().toString()
              : pct.toStringAsFixed(1),
        );

  final TextEditingController categoryCtrl;
  final TextEditingController pctCtrl;

  void dispose() {
    categoryCtrl.dispose();
    pctCtrl.dispose();
  }
}

/// Dialog for recording or updating an effective-dated Superannuation
/// Investment Category strategy (allocations summing to 100%) (`FR-SUP-01`).
class SuperInvestmentDialog extends ConsumerStatefulWidget {
  const SuperInvestmentDialog({
    super.key,
    required this.accountId,
    this.existing,
  });

  final int accountId;
  final SuperInvestmentStrategySnapshot? existing;

  @override
  ConsumerState<SuperInvestmentDialog> createState() =>
      _SuperInvestmentDialogState();
}

class _SuperInvestmentDialogState extends ConsumerState<SuperInvestmentDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _effectiveDateCtrl;
  late final List<_AllocationDraft> _rows;
  String? _totalError;

  @override
  void initState() {
    super.initState();
    final now = ref.read(clockProvider)();
    final ex = widget.existing;
    _effectiveDateCtrl = TextEditingController(
      text: AuFormatters.formatDate(ex?.effectiveDate ?? now),
    );
    if (ex != null && ex.allocations.isNotEmpty) {
      _rows = [
        for (final a in ex.allocations)
          _AllocationDraft(category: a.categoryName, pct: a.allocationPct),
      ];
    } else {
      _rows = [_AllocationDraft(category: 'Growth', pct: 100)];
    }
  }

  @override
  void dispose() {
    _effectiveDateCtrl.dispose();
    for (final r in _rows) {
      r.dispose();
    }
    super.dispose();
  }

  double get _totalPct => _rows.fold<double>(
        0.0,
        (sum, r) => sum + (double.tryParse(r.pctCtrl.text.trim()) ?? 0.0),
      );

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    final total = _totalPct;
    final isValidTotal = SuperannuationCalculator.isAllocationTotalValid([
      for (final r in _rows) double.tryParse(r.pctCtrl.text.trim()) ?? 0.0,
    ]);

    return AlertDialog(
      title: Text(l10n.superStrategyManage),
      content: SizedBox(
        width: 500,
        child: SingleChildScrollView(
          primary: false,
          padding: const EdgeInsets.only(top: 8),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                AuDatePickerField(
                  fieldKey: const Key('super_strategy_date_field'),
                  controller: _effectiveDateCtrl,
                  labelText: l10n.superStrategyEffectiveDate,
                  isDense: true,
                  validator: (v) =>
                      AuFormatters.tryParseDate(v ?? '') == null
                          ? l10n.settingsValidationInvalidDate
                          : null,
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    for (final preset in kSuperInvestmentCategories)
                      ActionChip(
                        visualDensity: VisualDensity.compact,
                        label: Text(preset),
                        onPressed: () {
                          setState(() {
                            final alreadyExists = _rows.any(
                              (r) =>
                                  r.categoryCtrl.text.trim().toLowerCase() ==
                                  preset.toLowerCase(),
                            );
                            if (_rows.length == 1) {
                              _rows.first.categoryCtrl.text = preset;
                              _rows.first.pctCtrl.text = '100';
                            } else if (!alreadyExists) {
                              final rem = (100.0 - _totalPct).clamp(0.0, 100.0);
                              _rows.add(
                                _AllocationDraft(category: preset, pct: rem),
                              );
                            }
                            _totalError = null;
                          });
                        },
                      ),
                  ],
                ),
                const SizedBox(height: 12),
                for (var i = 0; i < _rows.length; i++)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Row(
                      children: [
                        Expanded(
                          flex: 3,
                          child: TextFormField(
                            key: ValueKey('super_strategy_cat_$i'),
                            controller: _rows[i].categoryCtrl,
                            decoration: InputDecoration(
                              labelText: l10n.superStrategyCategoryLabel,
                              isDense: true,
                            ),
                            validator: (v) {
                              final trimmed = v?.trim() ?? '';
                              if (trimmed.isEmpty) {
                                return l10n.settingsValidationRequired;
                              }
                              final lower = trimmed.toLowerCase();
                              final dupes = _rows.where(
                                (r) =>
                                    r.categoryCtrl.text.trim().toLowerCase() ==
                                    lower,
                              );
                              if (dupes.length > 1) {
                                return l10n.superStrategyDuplicateCategory;
                              }
                              return null;
                            },
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          flex: 2,
                          child: TextFormField(
                            key: ValueKey('super_strategy_pct_$i'),
                            controller: _rows[i].pctCtrl,
                            keyboardType: const TextInputType.numberWithOptions(
                              decimal: true,
                            ),
                            decoration: InputDecoration(
                              labelText: l10n.superStrategyPctLabel,
                              isDense: true,
                            ),
                            onChanged: (_) =>
                                setState(() => _totalError = null),
                            validator: (v) {
                              final p = double.tryParse(v?.trim() ?? '');
                              if (p == null || p <= 0 || p > 100) {
                                return l10n.elecValidationInvalidNumber;
                              }
                              return null;
                            },
                          ),
                        ),
                        if (_rows.length > 1)
                          IconButton(
                            tooltip: l10n.commonDelete,
                            icon: const Icon(Icons.remove_circle_outline),
                            onPressed: () {
                              setState(() {
                                _rows.removeAt(i).dispose();
                                _totalError = null;
                              });
                            },
                          ),
                      ],
                    ),
                  ),
                Align(
                  alignment: Alignment.centerLeft,
                  child: TextButton.icon(
                    key: const Key('super_strategy_add_row'),
                    onPressed: () {
                      setState(() {
                        final rem = (100.0 - _totalPct).clamp(0.0, 100.0);
                        _rows.add(
                          _AllocationDraft(category: 'Balanced', pct: rem),
                        );
                      });
                    },
                    icon: const Icon(Icons.add, size: 18),
                    label: Text(l10n.superStrategyAddRow),
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  l10n.superStrategyTotalLabel(total.toStringAsFixed(1)),
                  key: const Key('super_strategy_total_text'),
                  style: Theme.of(context).textTheme.labelLarge?.copyWith(
                        color: isValidTotal ? scheme.primary : scheme.error,
                      ),
                ),
                if (_totalError != null) ...[
                  const SizedBox(height: 4),
                  Text(
                    _totalError!,
                    style: Theme.of(context)
                        .textTheme
                        .bodySmall
                        ?.copyWith(color: scheme.error),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: Text(l10n.commonCancel),
        ),
        FilledButton(
          key: const Key('super_strategy_save_button'),
          onPressed: () async {
            if (!(_formKey.currentState?.validate() ?? false)) return;
            final pcts = [
              for (final r in _rows) double.parse(r.pctCtrl.text.trim()),
            ];
            if (!SuperannuationCalculator.isAllocationTotalValid(pcts)) {
              setState(
                () => _totalError = l10n.superStrategyValidationTotal,
              );
              return;
            }
            final effDate =
                AuFormatters.tryParseDate(_effectiveDateCtrl.text)!;
            await ref.read(superannuationDaoProvider).saveInvestmentStrategy(
              accountId: widget.accountId,
              effectiveDate: effDate,
              allocations: [
                for (var i = 0; i < _rows.length; i++)
                  SuperInvestmentAllocationInput(
                    categoryName: _rows[i].categoryCtrl.text,
                    allocationPct: pcts[i],
                  ),
              ],
            );
            if (context.mounted) Navigator.of(context).pop(true);
          },
          child: Text(l10n.commonSave),
        ),
      ],
    );
  }
}
