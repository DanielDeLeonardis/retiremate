import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/database/app_database.dart';
import '../../../../core/formatting/au_formatters.dart';
import '../../../../l10n/generated/app_localizations.dart';
import '../../application/income_expense_providers.dart';
import '../../data/income_expense_dao.dart';

/// Add or edit a Drop Transaction Rule (`TD-26`).
class DropRuleDialog extends ConsumerStatefulWidget {
  const DropRuleDialog({super.key, this.existing});

  final DropTransactionRuleRow? existing;

  @override
  ConsumerState<DropRuleDialog> createState() => _DropRuleDialogState();
}

class _DropRuleDialogState extends ConsumerState<DropRuleDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _typeCtrl;
  late final TextEditingController _catCtrl;
  late RuleMatchMode _matchMode;
  late bool _isActive;

  @override
  void initState() {
    super.initState();
    final ex = widget.existing;
    _typeCtrl = TextEditingController(text: ex?.transactionTypePattern ?? '');
    _catCtrl = TextEditingController(text: ex?.categoryPattern ?? '');
    _matchMode = RuleMatchMode.values.firstWhere(
      (m) => m.name == ex?.matchMode,
      orElse: () => RuleMatchMode.exact,
    );
    _isActive = ex?.isActive ?? true;
  }

  @override
  void dispose() {
    _typeCtrl.dispose();
    _catCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return AlertDialog(
      title: Text(
        widget.existing == null
            ? l10n.incExpAddDropRule
            : l10n.incExpEditDropRule,
      ),
      content: SizedBox(
        width: 440,
        child: SingleChildScrollView(
          primary: false,
          padding: const EdgeInsets.only(top: 8),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField(
                  key: const Key('drop_rule_type_field'),
                  controller: _typeCtrl,
                  decoration: InputDecoration(
                    labelText: l10n.incExpTransactionTypePattern,
                    isDense: true,
                  ),
                  validator: (v) => (v == null || v.trim().isEmpty)
                      ? l10n.settingsValidationRequired
                      : null,
                ),
                const SizedBox(height: 10),
                TextFormField(
                  key: const Key('drop_rule_category_field'),
                  controller: _catCtrl,
                  decoration: InputDecoration(
                    labelText: l10n.incExpCategoryPattern,
                    isDense: true,
                  ),
                ),
                const SizedBox(height: 10),
                InputDecorator(
                  decoration: InputDecoration(
                    labelText: l10n.incExpMatchModeLabel,
                    isDense: true,
                  ),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<RuleMatchMode>(
                      key: const Key('drop_rule_match_mode_dropdown'),
                      value: _matchMode,
                      isDense: true,
                      isExpanded: true,
                      items: [
                        for (final mode in RuleMatchMode.values)
                          DropdownMenuItem(value: mode, child: Text(mode.name)),
                      ],
                      onChanged: (v) {
                        if (v != null) setState(() => _matchMode = v);
                      },
                    ),
                  ),
                ),
                CheckboxListTile(
                  key: const Key('drop_rule_active_checkbox'),
                  contentPadding: EdgeInsets.zero,
                  dense: true,
                  title: Text(l10n.incExpSplitActiveLabel),
                  value: _isActive,
                  onChanged: (v) => setState(() => _isActive = v ?? true),
                ),
              ],
            ),
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.commonCancel),
        ),
        FilledButton(
          key: const Key('drop_rule_save_button'),
          onPressed: () async {
            if (!(_formKey.currentState?.validate() ?? false)) return;
            await ref
                .read(incomeExpenseDaoProvider)
                .saveDropRule(
                  id: widget.existing?.id,
                  transactionTypePattern: _typeCtrl.text,
                  categoryPattern: _catCtrl.text,
                  matchMode: _matchMode,
                  isActive: _isActive,
                );
            if (context.mounted) Navigator.of(context).pop();
          },
          child: Text(l10n.commonSave),
        ),
      ],
    );
  }
}

/// Add or edit a Transaction Mapping Rule.
class MappingRuleDialog extends ConsumerStatefulWidget {
  const MappingRuleDialog({
    super.key,
    this.existing,
    required this.accounts,
    required this.suppliers,
    required this.providers,
    required this.services,
  });

  final TransactionMappingRuleRow? existing;
  final List<AccountRow> accounts;
  final List<SupplierRow> suppliers;
  final List<ProviderRow> providers;
  final List<ServiceRow> services;

  @override
  ConsumerState<MappingRuleDialog> createState() => _MappingRuleDialogState();
}

class _MappingRuleDialogState extends ConsumerState<MappingRuleDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _detailsCtrl;
  late final TextEditingController _merchantCtrl;
  late final TextEditingController _accountPatternCtrl;
  late final TextEditingController _descCtrl;
  late final TextEditingController _priorityCtrl;
  int? _accountId;
  late int _supplierId;
  int? _providerId;
  late int _serviceId;
  late bool _isActive;

  @override
  void initState() {
    super.initState();
    final ex = widget.existing;
    _detailsCtrl = TextEditingController(
      text: ex?.transactionDetailsPattern ?? '',
    );
    _merchantCtrl = TextEditingController(text: ex?.merchantNamePattern ?? '');
    _accountPatternCtrl = TextEditingController(
      text: ex?.accountNumberPattern ?? '',
    );
    _descCtrl = TextEditingController(text: ex?.defaultDescription ?? '');
    _priorityCtrl = TextEditingController(text: '${ex?.priority ?? 100}');
    _accountId =
        ex?.accountId != null &&
            widget.accounts.any((a) => a.id == ex!.accountId)
        ? ex!.accountId
        : null;
    _supplierId =
        ex != null && widget.suppliers.any((s) => s.id == ex.supplierId)
        ? ex.supplierId
        : widget.suppliers.first.id;
    _providerId =
        ex?.providerId != null &&
            widget.providers.any((p) => p.id == ex!.providerId)
        ? ex!.providerId
        : null;
    _serviceId = ex != null && widget.services.any((s) => s.id == ex.serviceId)
        ? ex.serviceId
        : widget.services.first.id;
    _isActive = ex?.isActive ?? true;
  }

  @override
  void dispose() {
    _detailsCtrl.dispose();
    _merchantCtrl.dispose();
    _accountPatternCtrl.dispose();
    _descCtrl.dispose();
    _priorityCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return AlertDialog(
      title: Text(
        widget.existing == null
            ? l10n.incExpAddMappingRule
            : l10n.incExpEditMappingRule,
      ),
      content: SizedBox(
        width: 480,
        child: SingleChildScrollView(
          primary: false,
          padding: const EdgeInsets.only(top: 8),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField(
                  key: const Key('mapping_details_field'),
                  controller: _detailsCtrl,
                  decoration: InputDecoration(
                    labelText: l10n.incExpDetailsPattern,
                    isDense: true,
                  ),
                ),
                const SizedBox(height: 10),
                TextFormField(
                  key: const Key('mapping_merchant_field'),
                  controller: _merchantCtrl,
                  decoration: InputDecoration(
                    labelText: l10n.incExpMerchantPattern,
                    isDense: true,
                  ),
                ),
                const SizedBox(height: 10),
                TextFormField(
                  key: const Key('mapping_account_pattern_field'),
                  controller: _accountPatternCtrl,
                  decoration: InputDecoration(
                    labelText: l10n.incExpAccountNumberPattern,
                    isDense: true,
                  ),
                ),
                const SizedBox(height: 10),
                TextFormField(
                  key: const Key('mapping_priority_field'),
                  controller: _priorityCtrl,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: l10n.incExpPriorityLabel,
                    isDense: true,
                  ),
                ),
                const SizedBox(height: 10),
                InputDecorator(
                  decoration: InputDecoration(
                    labelText: l10n.incExpFieldAccountOptional,
                    isDense: true,
                  ),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<int?>(
                      key: const Key('mapping_account_dropdown'),
                      value: _accountId,
                      isDense: true,
                      isExpanded: true,
                      items: [
                        DropdownMenuItem<int?>(
                          value: null,
                          child: Text(l10n.incExpNoneOption),
                        ),
                        for (final a in widget.accounts)
                          DropdownMenuItem<int?>(
                            value: a.id,
                            child: Text(
                              a.accountName,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                      ],
                      onChanged: (v) => setState(() => _accountId = v),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                InputDecorator(
                  decoration: InputDecoration(
                    labelText: l10n.incExpFieldSupplier,
                    isDense: true,
                  ),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<int>(
                      key: const Key('mapping_supplier_dropdown'),
                      value: _supplierId,
                      isDense: true,
                      isExpanded: true,
                      items: [
                        for (final s in widget.suppliers)
                          DropdownMenuItem<int>(
                            value: s.id,
                            child: Text(
                              s.name,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                      ],
                      onChanged: (v) {
                        if (v != null) setState(() => _supplierId = v);
                      },
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                InputDecorator(
                  decoration: InputDecoration(
                    labelText: l10n.incExpFieldProvider,
                    isDense: true,
                  ),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<int?>(
                      key: const Key('mapping_provider_dropdown'),
                      value: _providerId,
                      isDense: true,
                      isExpanded: true,
                      items: [
                        DropdownMenuItem<int?>(
                          value: null,
                          child: Text(l10n.incExpNoneOption),
                        ),
                        for (final p in widget.providers)
                          DropdownMenuItem<int?>(
                            value: p.id,
                            child: Text(
                              p.name,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                      ],
                      onChanged: (v) => setState(() => _providerId = v),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                InputDecorator(
                  decoration: InputDecoration(
                    labelText: l10n.incExpFieldService,
                    isDense: true,
                  ),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<int>(
                      key: const Key('mapping_service_dropdown'),
                      value: _serviceId,
                      isDense: true,
                      isExpanded: true,
                      items: [
                        for (final s in widget.services)
                          DropdownMenuItem<int>(
                            value: s.id,
                            child: Text(
                              s.name,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                      ],
                      onChanged: (v) {
                        if (v != null) setState(() => _serviceId = v);
                      },
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                TextFormField(
                  key: const Key('mapping_desc_field'),
                  controller: _descCtrl,
                  decoration: InputDecoration(
                    labelText: l10n.incExpFieldDescription,
                    isDense: true,
                  ),
                ),
                CheckboxListTile(
                  key: const Key('mapping_active_checkbox'),
                  contentPadding: EdgeInsets.zero,
                  dense: true,
                  title: Text(l10n.incExpSplitActiveLabel),
                  value: _isActive,
                  onChanged: (v) => setState(() => _isActive = v ?? true),
                ),
              ],
            ),
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.commonCancel),
        ),
        FilledButton(
          key: const Key('mapping_rule_save_button'),
          onPressed: () async {
            if (_detailsCtrl.text.trim().isEmpty &&
                _merchantCtrl.text.trim().isEmpty &&
                _accountPatternCtrl.text.trim().isEmpty &&
                _accountId == null) {
              return;
            }
            await ref
                .read(incomeExpenseDaoProvider)
                .saveMappingRule(
                  id: widget.existing?.id,
                  legacyMapId: widget.existing?.legacyMapId,
                  priority: int.tryParse(_priorityCtrl.text.trim()) ?? 100,
                  accountId: _accountId,
                  accountNumberPattern: _accountPatternCtrl.text,
                  transactionDetailsPattern: _detailsCtrl.text,
                  merchantNamePattern: _merchantCtrl.text,
                  supplierId: _supplierId,
                  providerId: _providerId,
                  serviceId: _serviceId,
                  defaultDescription: _descCtrl.text,
                  splitFlag: widget.existing?.splitFlag ?? false,
                  isActive: _isActive,
                );
            if (context.mounted) Navigator.of(context).pop();
          },
          child: Text(l10n.commonSave),
        ),
      ],
    );
  }
}

class _SplitLineDraft {
  _SplitLineDraft({
    this.serviceId,
    this.supplierIdOverride,
    String amountText = '',
    String descriptionText = '',
  }) : amountCtrl = TextEditingController(text: amountText),
       descCtrl = TextEditingController(text: descriptionText);

  int? serviceId;
  int? supplierIdOverride;
  final TextEditingController amountCtrl;
  final TextEditingController descCtrl;

  void dispose() {
    amountCtrl.dispose();
    descCtrl.dispose();
  }
}

/// Add or edit a Transaction Split Rule with dynamic child split lines.
class SplitRuleDialog extends ConsumerStatefulWidget {
  const SplitRuleDialog({
    super.key,
    this.existing,
    required this.mappingRules,
    required this.services,
    required this.suppliers,
  });

  final SplitRuleWithLines? existing;
  final List<TransactionMappingRuleRow> mappingRules;
  final List<ServiceRow> services;
  final List<SupplierRow> suppliers;

  @override
  ConsumerState<SplitRuleDialog> createState() => _SplitRuleDialogState();
}

class _SplitRuleDialogState extends ConsumerState<SplitRuleDialog> {
  final _formKey = GlobalKey<FormState>();
  late int _mappingRuleId;
  late final TextEditingController _matchAmountCtrl;
  late final TextEditingController _toleranceCtrl;
  late bool _isActive;
  late final List<_SplitLineDraft> _lines;

  @override
  void initState() {
    super.initState();
    final existing = widget.existing;
    final hasExistingRule =
        existing != null &&
        widget.mappingRules.any((r) => r.id == existing.rule.mappingRuleId);
    _mappingRuleId = hasExistingRule
        ? existing.rule.mappingRuleId
        : widget.mappingRules.first.id;
    _matchAmountCtrl = TextEditingController(
      text: existing != null
          ? existing.rule.matchAmount.toStringAsFixed(2)
          : '',
    );
    _toleranceCtrl = TextEditingController(
      text: (existing?.rule.tolerance ?? 0.01).toStringAsFixed(2),
    );
    _isActive = existing?.rule.isActive ?? true;

    if (existing != null && existing.lines.isNotEmpty) {
      _lines = [
        for (final line in existing.lines)
          _SplitLineDraft(
            serviceId: line.serviceId,
            supplierIdOverride: line.supplierIdOverride,
            amountText: line.splitAmount != null
                ? line.splitAmount!.toStringAsFixed(2)
                : '',
            descriptionText: line.descriptionOverride ?? '',
          ),
      ];
    } else {
      _lines = [_SplitLineDraft(), _SplitLineDraft()];
    }
  }

  @override
  void dispose() {
    _matchAmountCtrl.dispose();
    _toleranceCtrl.dispose();
    for (final line in _lines) {
      line.dispose();
    }
    super.dispose();
  }

  double get _linesTotal {
    var total = 0.0;
    for (final line in _lines) {
      final v = double.tryParse(line.amountCtrl.text.trim());
      if (v != null) total += v;
    }
    return total;
  }

  void _addLine() {
    final matchAmt = double.tryParse(_matchAmountCtrl.text.trim());
    final remaining = matchAmt != null ? matchAmt - _linesTotal : null;
    final suggestedText = remaining != null && remaining.abs() >= 0.01
        ? remaining.toStringAsFixed(2)
        : '';
    setState(() {
      _lines.add(_SplitLineDraft(amountText: suggestedText));
    });
  }

  void _removeLine(int index) {
    if (_lines.length <= 1) return;
    setState(() {
      final removed = _lines.removeAt(index);
      removed.dispose();
    });
  }

  void _moveLine(int index, int delta) {
    final target = index + delta;
    if (target < 0 || target >= _lines.length) return;
    setState(() {
      final item = _lines.removeAt(index);
      _lines.insert(target, item);
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    final suppById = {for (final s in widget.suppliers) s.id: s.name};
    final svcById = {for (final s in widget.services) s.id: s.name};
    final matchAmt = double.tryParse(_matchAmountCtrl.text.trim());
    final tol = double.tryParse(_toleranceCtrl.text.trim()) ?? 0.01;
    final linesSum = _linesTotal;
    final isBalanced =
        matchAmt != null && (linesSum - matchAmt).abs() <= tol.abs();

    return AlertDialog(
      title: Text(
        widget.existing == null
            ? l10n.incExpAddSplitRule
            : l10n.incExpEditSplitRule,
      ),
      content: SizedBox(
        width: 580,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxHeight: 540),
          child: SingleChildScrollView(
            primary: false,
            padding: const EdgeInsets.only(top: 8),
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  InputDecorator(
                    decoration: InputDecoration(
                      labelText: l10n.incExpSplitParentRule,
                      isDense: true,
                    ),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<int>(
                        key: const Key('split_mapping_rule_dropdown'),
                        value: _mappingRuleId,
                        isDense: true,
                        isExpanded: true,
                        items: [
                          for (final r in widget.mappingRules)
                            DropdownMenuItem<int>(
                              value: r.id,
                              child: Text(
                                '#${r.id} ${suppById[r.supplierId] ?? ''} -> ${svcById[r.serviceId] ?? ''}'
                                '${(r.transactionDetailsPattern ?? r.merchantNamePattern) != null ? ' (${r.transactionDetailsPattern ?? r.merchantNamePattern})' : ''}',
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                        ],
                        onChanged: (v) {
                          if (v != null) setState(() => _mappingRuleId = v);
                        },
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: [
                      SizedBox(
                        width: 260,
                        child: TextFormField(
                          key: const Key('split_match_amount_field'),
                          controller: _matchAmountCtrl,
                          keyboardType: const TextInputType.numberWithOptions(
                            signed: true,
                            decimal: true,
                          ),
                          decoration: InputDecoration(
                            labelText: l10n.incExpSplitMatchAmount,
                            isDense: true,
                          ),
                          onChanged: (_) => setState(() {}),
                          validator: (v) {
                            final parsed = double.tryParse((v ?? '').trim());
                            if (parsed == null || parsed == 0) {
                              return l10n.incExpValidationAmount;
                            }
                            return null;
                          },
                        ),
                      ),
                      SizedBox(
                        width: 150,
                        child: TextFormField(
                          key: const Key('split_tolerance_field'),
                          controller: _toleranceCtrl,
                          keyboardType: const TextInputType.numberWithOptions(
                            decimal: true,
                          ),
                          decoration: InputDecoration(
                            labelText: l10n.incExpSplitTolerance,
                            isDense: true,
                          ),
                          onChanged: (_) => setState(() {}),
                          validator: (v) {
                            final parsed = double.tryParse((v ?? '').trim());
                            if (parsed == null || parsed < 0) {
                              return l10n.incExpValidationNonNegative;
                            }
                            return null;
                          },
                        ),
                      ),
                    ],
                  ),
                  CheckboxListTile(
                    key: const Key('split_active_checkbox'),
                    contentPadding: EdgeInsets.zero,
                    dense: true,
                    title: Text(l10n.incExpSplitActiveLabel),
                    value: _isActive,
                    onChanged: (v) => setState(() => _isActive = v ?? true),
                  ),
                  const Divider(height: 16),
                  Wrap(
                    spacing: 12,
                    runSpacing: 6,
                    alignment: WrapAlignment.spaceBetween,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Text(
                        l10n.incExpSplitLinesHeading,
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Chip(
                        visualDensity: VisualDensity.compact,
                        label: Text(
                          l10n.incExpSplitLinesSum(
                            AuFormatters.formatSignedAud(linesSum),
                          ),
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            color: matchAmt == null
                                ? null
                                : (isBalanced ? scheme.primary : scheme.error),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  for (var i = 0; i < _lines.length; i++)
                    Builder(
                      builder: (context) {
                        final line = _lines[i];
                        return Container(
                          margin: const EdgeInsets.only(bottom: 10),
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: scheme.outlineVariant.withValues(
                                alpha: 0.65,
                              ),
                            ),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      l10n.incExpSplitLineLabel(i + 1),
                                      style: Theme.of(context)
                                          .textTheme
                                          .labelLarge
                                          ?.copyWith(
                                            fontWeight: FontWeight.w700,
                                          ),
                                    ),
                                  ),
                                  IconButton(
                                    key: ValueKey('split_line_up_$i'),
                                    tooltip: l10n.incExpSortMoveUp,
                                    visualDensity: VisualDensity.compact,
                                    icon: const Icon(
                                      Icons.keyboard_arrow_up,
                                      size: 20,
                                    ),
                                    onPressed: i > 0
                                        ? () => _moveLine(i, -1)
                                        : null,
                                  ),
                                  IconButton(
                                    key: ValueKey('split_line_down_$i'),
                                    tooltip: l10n.incExpSortMoveDown,
                                    visualDensity: VisualDensity.compact,
                                    icon: const Icon(
                                      Icons.keyboard_arrow_down,
                                      size: 20,
                                    ),
                                    onPressed: i < _lines.length - 1
                                        ? () => _moveLine(i, 1)
                                        : null,
                                  ),
                                  IconButton(
                                    key: ValueKey('split_line_remove_$i'),
                                    tooltip: l10n.incExpSortRemoveLevel,
                                    visualDensity: VisualDensity.compact,
                                    icon: const Icon(Icons.close, size: 18),
                                    onPressed: _lines.length > 1
                                        ? () => _removeLine(i)
                                        : null,
                                  ),
                                ],
                              ),
                              const SizedBox(height: 6),
                              Wrap(
                                spacing: 10,
                                runSpacing: 10,
                                children: [
                                  SizedBox(
                                    width: 245,
                                    child: InputDecorator(
                                      decoration: InputDecoration(
                                        labelText: l10n.incExpFieldService,
                                        isDense: true,
                                      ),
                                      child: DropdownButtonHideUnderline(
                                        child: DropdownButton<int?>(
                                          key: ValueKey(
                                            'split_line_service_$i',
                                          ),
                                          value:
                                              widget.services.any(
                                                (s) => s.id == line.serviceId,
                                              )
                                              ? line.serviceId
                                              : null,
                                          isDense: true,
                                          isExpanded: true,
                                          items: [
                                            DropdownMenuItem<int?>(
                                              value: null,
                                              child: Text(
                                                l10n.incExpSplitUseRuleDefault,
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                            ),
                                            for (final s in widget.services)
                                              DropdownMenuItem<int?>(
                                                value: s.id,
                                                child: Text(
                                                  s.name,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                ),
                                              ),
                                          ],
                                          onChanged: (v) => setState(
                                            () => line.serviceId = v,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    width: 245,
                                    child: InputDecorator(
                                      decoration: InputDecoration(
                                        labelText: l10n.incExpSplitLineSupplier,
                                        isDense: true,
                                      ),
                                      child: DropdownButtonHideUnderline(
                                        child: DropdownButton<int?>(
                                          key: ValueKey(
                                            'split_line_supplier_$i',
                                          ),
                                          value:
                                              widget.suppliers.any(
                                                (s) =>
                                                    s.id ==
                                                    line.supplierIdOverride,
                                              )
                                              ? line.supplierIdOverride
                                              : null,
                                          isDense: true,
                                          isExpanded: true,
                                          items: [
                                            DropdownMenuItem<int?>(
                                              value: null,
                                              child: Text(
                                                l10n.incExpSplitUseRuleDefault,
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                            ),
                                            for (final s in widget.suppliers)
                                              DropdownMenuItem<int?>(
                                                value: s.id,
                                                child: Text(
                                                  s.name,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                ),
                                              ),
                                          ],
                                          onChanged: (v) => setState(
                                            () => line.supplierIdOverride = v,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    width: 245,
                                    child: TextFormField(
                                      key: ValueKey('split_line_amount_$i'),
                                      controller: line.amountCtrl,
                                      keyboardType:
                                          const TextInputType.numberWithOptions(
                                            signed: true,
                                            decimal: true,
                                          ),
                                      decoration: InputDecoration(
                                        labelText: l10n.incExpSplitLineAmount,
                                        isDense: true,
                                      ),
                                      onChanged: (_) => setState(() {}),
                                      validator: (v) {
                                        final trimmed = (v ?? '').trim();
                                        if (trimmed.isEmpty) return null;
                                        if (double.tryParse(trimmed) == null) {
                                          return l10n.incExpValidationNumber;
                                        }
                                        return null;
                                      },
                                    ),
                                  ),
                                  SizedBox(
                                    width: 245,
                                    child: TextFormField(
                                      key: ValueKey('split_line_desc_$i'),
                                      controller: line.descCtrl,
                                      decoration: InputDecoration(
                                        labelText:
                                            l10n.incExpSplitLineDescription,
                                        isDense: true,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: TextButton.icon(
                      key: const Key('split_add_line_button'),
                      onPressed: _addLine,
                      icon: const Icon(Icons.add, size: 18),
                      label: Text(l10n.incExpSplitAddLine),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.commonCancel),
        ),
        FilledButton(
          key: const Key('split_rule_save_button'),
          onPressed: () async {
            if (!(_formKey.currentState?.validate() ?? false)) return;
            final matchAmount = double.parse(_matchAmountCtrl.text.trim());
            final tolerance = double.parse(_toleranceCtrl.text.trim());
            final lineRecords = [
              for (final line in _lines)
                (
                  serviceId: line.serviceId,
                  supplierIdOverride: line.supplierIdOverride,
                  descriptionOverride: line.descCtrl.text.trim().isEmpty
                      ? null
                      : line.descCtrl.text.trim(),
                  manualReviewOverride: null,
                  splitAmount: line.amountCtrl.text.trim().isEmpty
                      ? null
                      : double.parse(line.amountCtrl.text.trim()),
                ),
            ];
            await ref
                .read(incomeExpenseDaoProvider)
                .saveSplitRuleWithLines(
                  id: widget.existing?.rule.id,
                  mappingRuleId: _mappingRuleId,
                  matchAmount: matchAmount,
                  tolerance: tolerance,
                  isActive: _isActive,
                  lines: lineRecords,
                );
            if (context.mounted) Navigator.of(context).pop();
          },
          child: Text(l10n.commonSave),
        ),
      ],
    );
  }
}
