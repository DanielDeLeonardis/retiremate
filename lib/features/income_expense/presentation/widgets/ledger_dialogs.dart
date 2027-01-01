import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/database/app_database.dart';
import '../../../../core/formatting/au_formatters.dart';
import '../../../../core/time/clock_provider.dart';
import '../../../../core/widgets/au_date_picker_field.dart';
import '../../../../l10n/generated/app_localizations.dart';
import '../../application/income_expense_providers.dart';
import '../../data/income_expense_dao.dart';

/// Full read-only inspection dialog displaying every field of a transaction
/// cleanly without truncation, with direct Edit and Delete actions.
class LedgerTransactionDetailsDialog extends StatelessWidget {
  const LedgerTransactionDetailsDialog({super.key, required this.detail});

  final TransactionDetail detail;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    final txn = detail.transaction;

    Widget row(
      String label,
      String value, {
      Color? valueColor,
      bool bold = false,
    }) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: 150,
              child: Text(
                label,
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              ),
            ),
            Expanded(
              child: SelectableText(
                value,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: valueColor,
                  fontWeight: bold ? FontWeight.w700 : null,
                ),
              ),
            ),
          ],
        ),
      );
    }

    final tags = [
      if (detail.service.isCash) l10n.incExpTagCash,
      if (detail.service.isInvestment) l10n.incExpTagInvestment,
      if (detail.service.isTax) l10n.incExpTagTax,
      if (detail.service.isDiscretionary) l10n.incExpTagDiscretionary,
    ];

    return AlertDialog(
      title: Text(l10n.incExpDetailsTitle),
      content: SizedBox(
        width: 480,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              row(
                l10n.incExpColAmount,
                AuFormatters.formatSignedAud(txn.amount),
                valueColor: txn.amount >= 0 ? scheme.primary : scheme.error,
                bold: true,
              ),
              const Divider(height: 16),
              row(
                l10n.incExpColDatePaid,
                AuFormatters.formatDate(txn.datePaid),
              ),
              row(
                l10n.incExpColDateIssued,
                txn.dateIssued != null
                    ? AuFormatters.formatDate(txn.dateIssued!)
                    : '—',
              ),
              row(
                l10n.incExpColDateApplied,
                AuFormatters.formatDate(detail.dateApplied),
              ),
              row(l10n.incExpColYearMonth, detail.yearMonth),
              row(l10n.incExpColTaxYear, l10n.incExpFyLabel(detail.taxYearEnd)),
              const Divider(height: 16),
              row(l10n.incExpColAccount, detail.account.accountName),
              row(l10n.incExpColAccountNumber, detail.account.accountNumber),
              row(l10n.incExpColSupplier, detail.supplier.name),
              row(l10n.incExpColProvider, detail.provider?.name ?? '—'),
              row(l10n.incExpColService, detail.service.name),
              row(
                l10n.incExpColTags,
                tags.isEmpty ? l10n.incExpNoneOption : tags.join(' • '),
              ),
              row(l10n.incExpColRefNum, txn.referenceNumber ?? '—'),
              row(l10n.incExpColDescription, txn.description ?? '—'),
            ],
          ),
        ),
      ),
      actions: [
        TextButton.icon(
          onPressed: () => Navigator.of(context).pop('delete'),
          icon: const Icon(Icons.delete_outline, size: 18),
          label: Text(l10n.incExpDeleteTransaction),
        ),
        FilledButton.tonalIcon(
          onPressed: () => Navigator.of(context).pop('edit'),
          icon: const Icon(Icons.edit_outlined, size: 18),
          label: Text(l10n.incExpEditTransaction),
        ),
        FilledButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.helpDialogClose),
        ),
      ],
    );
  }
}

/// Add or edit a canonical ledger transaction with `en_AU` calendar date
/// pickers (`TD-44`).
class LedgerTransactionDialog extends ConsumerStatefulWidget {
  const LedgerTransactionDialog({
    super.key,
    required this.accounts,
    required this.suppliers,
    required this.providers,
    required this.services,
    this.existing,
  });

  final TransactionDetail? existing;
  final List<AccountRow> accounts;
  final List<SupplierRow> suppliers;
  final List<ProviderRow> providers;
  final List<ServiceRow> services;

  @override
  ConsumerState<LedgerTransactionDialog> createState() =>
      _LedgerTransactionDialogState();
}

class _LedgerTransactionDialogState
    extends ConsumerState<LedgerTransactionDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _datePaidCtrl;
  late final TextEditingController _dateIssuedCtrl;
  late final TextEditingController _refCtrl;
  late final TextEditingController _descCtrl;
  late final TextEditingController _amountCtrl;
  late int _accountId;
  late int _supplierId;
  int? _providerId;
  late int _serviceId;

  @override
  void initState() {
    super.initState();
    final ex = widget.existing;
    final now = ref.read(clockProvider)();
    _datePaidCtrl = TextEditingController(
      text: AuFormatters.formatDate(ex?.transaction.datePaid ?? now),
    );
    _dateIssuedCtrl = TextEditingController(
      text: ex?.transaction.dateIssued != null
          ? AuFormatters.formatDate(ex!.transaction.dateIssued!)
          : '',
    );
    _refCtrl = TextEditingController(
      text: ex?.transaction.referenceNumber ?? '',
    );
    _descCtrl = TextEditingController(text: ex?.transaction.description ?? '');
    _amountCtrl = TextEditingController(
      text: ex != null ? ex.transaction.amount.toStringAsFixed(2) : '',
    );
    _accountId =
        ex?.account.id ??
        widget.accounts
            .firstWhere((a) => a.isActive, orElse: () => widget.accounts.first)
            .id;
    _supplierId = ex?.supplier.id ?? widget.suppliers.first.id;
    _providerId = ex?.provider?.id;
    _serviceId = ex?.service.id ?? widget.services.first.id;
  }

  @override
  void dispose() {
    _datePaidCtrl.dispose();
    _dateIssuedCtrl.dispose();
    _refCtrl.dispose();
    _descCtrl.dispose();
    _amountCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final now = ref.read(clockProvider)();
    return AlertDialog(
      title: Text(
        widget.existing == null
            ? l10n.incExpAddTransaction
            : l10n.incExpEditTransaction,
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
                AuDatePickerField(
                  fieldKey: const Key('txn_date_paid_field'),
                  controller: _datePaidCtrl,
                  labelText: l10n.incExpFieldDatePaid,
                  initialFallbackDate: now,
                  validator: (v) => AuFormatters.tryParseDate(v ?? '') == null
                      ? l10n.settingsValidationInvalidDate
                      : null,
                ),
                const SizedBox(height: 10),
                AuDatePickerField(
                  fieldKey: const Key('txn_date_issued_field'),
                  controller: _dateIssuedCtrl,
                  labelText: l10n.incExpFieldDateIssued,
                  initialFallbackDate: now,
                  validator: (v) {
                    if (v == null || v.trim().isEmpty) return null;
                    return AuFormatters.tryParseDate(v) == null
                        ? l10n.settingsValidationInvalidDate
                        : null;
                  },
                ),
                const SizedBox(height: 10),
                DropdownButtonFormField<int>(
                  initialValue: _accountId,
                  isExpanded: true,
                  decoration: InputDecoration(
                    labelText: l10n.incExpFieldAccount,
                  ),
                  items: [
                    for (final a in widget.accounts)
                      DropdownMenuItem(
                        value: a.id,
                        child: Text(
                          a.isActive
                              ? a.accountName
                              : '${a.accountName} (${l10n.incExpAccountClosedBadge})',
                        ),
                      ),
                  ],
                  onChanged: (v) {
                    if (v != null) setState(() => _accountId = v);
                  },
                ),
                const SizedBox(height: 10),
                DropdownButtonFormField<int>(
                  initialValue: _supplierId,
                  isExpanded: true,
                  decoration: InputDecoration(
                    labelText: l10n.incExpFieldSupplier,
                  ),
                  items: [
                    for (final s in widget.suppliers)
                      DropdownMenuItem(value: s.id, child: Text(s.name)),
                  ],
                  onChanged: (v) {
                    if (v != null) setState(() => _supplierId = v);
                  },
                ),
                const SizedBox(height: 10),
                DropdownButtonFormField<int?>(
                  initialValue: _providerId,
                  isExpanded: true,
                  decoration: InputDecoration(
                    labelText: l10n.incExpFieldProvider,
                  ),
                  items: [
                    DropdownMenuItem<int?>(
                      value: null,
                      child: Text(l10n.incExpNoneOption),
                    ),
                    for (final p in widget.providers)
                      DropdownMenuItem<int?>(value: p.id, child: Text(p.name)),
                  ],
                  onChanged: (v) => setState(() => _providerId = v),
                ),
                const SizedBox(height: 10),
                DropdownButtonFormField<int>(
                  initialValue: _serviceId,
                  isExpanded: true,
                  decoration: InputDecoration(
                    labelText: l10n.incExpFieldService,
                  ),
                  items: [
                    for (final s in widget.services)
                      DropdownMenuItem(value: s.id, child: Text(s.name)),
                  ],
                  onChanged: (v) {
                    if (v != null) setState(() => _serviceId = v);
                  },
                ),
                const SizedBox(height: 10),
                TextFormField(
                  controller: _refCtrl,
                  decoration: InputDecoration(
                    labelText: l10n.incExpFieldRefNum,
                  ),
                ),
                const SizedBox(height: 10),
                TextFormField(
                  key: const Key('txn_description_field'),
                  controller: _descCtrl,
                  decoration: InputDecoration(
                    labelText: l10n.incExpFieldDescription,
                  ),
                ),
                const SizedBox(height: 10),
                TextFormField(
                  key: const Key('txn_amount_field'),
                  controller: _amountCtrl,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                    signed: true,
                  ),
                  decoration: InputDecoration(
                    labelText: l10n.incExpFieldAmount,
                  ),
                  validator: (v) {
                    final parsed = double.tryParse((v ?? '').trim());
                    if (parsed == null || parsed == 0) {
                      return l10n.incExpValidationAmount;
                    }
                    return null;
                  },
                ),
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
          onPressed: () async {
            if (!(_formKey.currentState?.validate() ?? false)) return;
            final paid = AuFormatters.tryParseDate(_datePaidCtrl.text)!;
            final issued = _dateIssuedCtrl.text.trim().isEmpty
                ? null
                : AuFormatters.tryParseDate(_dateIssuedCtrl.text);
            final amount = double.parse(_amountCtrl.text.trim());
            await ref
                .read(incomeExpenseDaoProvider)
                .saveTransaction(
                  id: widget.existing?.transaction.id,
                  datePaid: paid,
                  dateIssued: issued,
                  accountId: _accountId,
                  supplierId: _supplierId,
                  providerId: _providerId,
                  serviceId: _serviceId,
                  referenceNumber: _refCtrl.text,
                  description: _descCtrl.text,
                  amount: amount,
                  now: ref.read(clockProvider)(),
                );
            if (context.mounted) Navigator.of(context).pop(true);
          },
          child: Text(l10n.commonSave),
        ),
      ],
    );
  }
}

/// Bulk reassign selected transactions to another service.
class LedgerBulkMoveServiceDialog extends StatefulWidget {
  const LedgerBulkMoveServiceDialog({super.key, required this.services});

  final List<ServiceRow> services;

  @override
  State<LedgerBulkMoveServiceDialog> createState() =>
      _LedgerBulkMoveServiceDialogState();
}

class _LedgerBulkMoveServiceDialogState
    extends State<LedgerBulkMoveServiceDialog> {
  late ServiceRow _selected = widget.services.first;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return AlertDialog(
      title: Text(l10n.incExpBulkMoveTitle),
      content: DropdownButtonFormField<ServiceRow>(
        initialValue: _selected,
        isExpanded: true,
        items: [
          for (final s in widget.services)
            DropdownMenuItem(value: s, child: Text(s.name)),
        ],
        onChanged: (v) {
          if (v != null) setState(() => _selected = v);
        },
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.commonCancel),
        ),
        FilledButton(
          onPressed: () => Navigator.of(context).pop(_selected),
          child: Text(l10n.commonSave),
        ),
      ],
    );
  }
}

/// Copy transactions from a previous month (or explicit selection) to another
/// year/month.
class LedgerCopyPeriodDialog extends ConsumerStatefulWidget {
  const LedgerCopyPeriodDialog({
    super.key,
    required this.availableMonths,
    this.selectedIds,
  });

  final List<String> availableMonths;
  final List<int>? selectedIds;

  @override
  ConsumerState<LedgerCopyPeriodDialog> createState() =>
      _LedgerCopyPeriodDialogState();
}

class _LedgerCopyPeriodDialogState
    extends ConsumerState<LedgerCopyPeriodDialog> {
  final _formKey = GlobalKey<FormState>();
  late String _sourceMonth = widget.availableMonths.first;
  late final TextEditingController _yearCtrl;
  late final TextEditingController _monthCtrl;

  @override
  void initState() {
    super.initState();
    final now = ref.read(clockProvider)();
    _yearCtrl = TextEditingController(text: now.year.toString());
    _monthCtrl = TextEditingController(text: now.month.toString());
  }

  @override
  void dispose() {
    _yearCtrl.dispose();
    _monthCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return AlertDialog(
      title: Text(l10n.incExpCopyPeriodTitle),
      content: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (widget.selectedIds == null) ...[
              DropdownButtonFormField<String>(
                initialValue: _sourceMonth,
                decoration: InputDecoration(
                  labelText: l10n.incExpCopySourceMonth,
                ),
                items: [
                  for (final m in widget.availableMonths)
                    DropdownMenuItem(value: m, child: Text(m)),
                ],
                onChanged: (v) {
                  if (v != null) setState(() => _sourceMonth = v);
                },
              ),
              const SizedBox(height: 10),
            ],
            TextFormField(
              key: const Key('copy_target_year_field'),
              controller: _yearCtrl,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(labelText: l10n.incExpCopyTargetYear),
              validator: (v) {
                final y = int.tryParse((v ?? '').trim());
                return (y == null || y < 2000 || y > 2100)
                    ? l10n.settingsValidationRequired
                    : null;
              },
            ),
            const SizedBox(height: 10),
            TextFormField(
              key: const Key('copy_target_month_field'),
              controller: _monthCtrl,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: l10n.incExpCopyTargetMonth,
              ),
              validator: (v) {
                final m = int.tryParse((v ?? '').trim());
                return (m == null || m < 1 || m > 12)
                    ? l10n.settingsValidationRequired
                    : null;
              },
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
            final count = await ref
                .read(incomeExpenseDaoProvider)
                .copyTransactionsToMonth(
                  targetYear: int.parse(_yearCtrl.text.trim()),
                  targetMonth: int.parse(_monthCtrl.text.trim()),
                  transactionIds: widget.selectedIds,
                  sourceYearMonth: widget.selectedIds == null
                      ? _sourceMonth
                      : null,
                  now: ref.read(clockProvider)(),
                );
            if (context.mounted) Navigator.of(context).pop(count);
          },
          child: Text(l10n.commonSave),
        ),
      ],
    );
  }
}

/// Multi-select months (`YYYYMM`) filter dialog grouped by calendar year with
/// one-click year toggling, Select All, and Clear actions.
class LedgerMonthMultiSelectDialog extends StatefulWidget {
  const LedgerMonthMultiSelectDialog({
    super.key,
    required this.availableMonths,
    required this.initialSelected,
  });

  final List<String> availableMonths;
  final Set<String> initialSelected;

  @override
  State<LedgerMonthMultiSelectDialog> createState() =>
      _LedgerMonthMultiSelectDialogState();
}

class _LedgerMonthMultiSelectDialogState
    extends State<LedgerMonthMultiSelectDialog> {
  late final Set<String> _selected = Set<String>.from(widget.initialSelected);

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final byYear = <String, List<String>>{};
    for (final ym in widget.availableMonths) {
      final year = ym.length >= 4 ? ym.substring(0, 4) : ym;
      byYear.putIfAbsent(year, () => <String>[]).add(ym);
    }
    final years = byYear.keys.toList()..sort((a, b) => b.compareTo(a));

    return AlertDialog(
      title: Text(l10n.incExpSelectMonthsTitle),
      content: SizedBox(
        width: 480,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Wrap(
                spacing: 8,
                runSpacing: 6,
                children: [
                  TextButton(
                    key: const Key('months_select_all_button'),
                    onPressed: () =>
                        setState(() => _selected.addAll(widget.availableMonths)),
                    child: Text(l10n.incExpSelectAll),
                  ),
                  TextButton(
                    key: const Key('months_clear_button'),
                    onPressed: () => setState(_selected.clear),
                    child: Text(l10n.incExpClearSelection),
                  ),
                ],
              ),
              const Divider(height: 12),
              for (final year in years) ...[
                Builder(
                  builder: (context) {
                    final yearMonths = byYear[year]!;
                    final allYearSelected = yearMonths.every(_selected.contains);
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          InkWell(
                            borderRadius: BorderRadius.circular(6),
                            onTap: () {
                              setState(() {
                                if (allYearSelected) {
                                  _selected.removeAll(yearMonths);
                                } else {
                                  _selected.addAll(yearMonths);
                                }
                              });
                            },
                            child: Padding(
                              padding: const EdgeInsets.symmetric(vertical: 4),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    allYearSelected
                                        ? Icons.check_box
                                        : Icons.check_box_outline_blank,
                                    size: 18,
                                  ),
                                  const SizedBox(width: 6),
                                  Text(
                                    year,
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleSmall
                                        ?.copyWith(fontWeight: FontWeight.w700),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(height: 6),
                          Wrap(
                            spacing: 6,
                            runSpacing: 6,
                            children: [
                              for (final ym in yearMonths)
                                FilterChip(
                                  visualDensity: VisualDensity.compact,
                                  label: Text(ym),
                                  selected: _selected.contains(ym),
                                  onSelected: (checked) {
                                    setState(() {
                                      if (checked) {
                                        _selected.add(ym);
                                      } else {
                                        _selected.remove(ym);
                                      }
                                    });
                                  },
                                ),
                            ],
                          ),
                        ],
                      ),
                    );
                  },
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
          key: const Key('months_apply_button'),
          onPressed: () => Navigator.of(context).pop(Set<String>.from(_selected)),
          child: Text(l10n.incExpApplyFilter),
        ),
      ],
    );
  }
}
