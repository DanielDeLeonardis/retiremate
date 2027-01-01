import 'package:flutter/material.dart';

import '../../../../core/formatting/au_formatters.dart';
import '../../../../l10n/generated/app_localizations.dart';
import '../../data/income_expense_dao.dart';
import '../../domain/income_expense_reports.dart';
import '../transaction_sort_dialog.dart';

/// Fixed column widths for the virtualised spreadsheet ledger (`TD-59`).
///
/// The first 8 columns (~1,018 px) fit completely inside a standard 1280 px
/// desktop viewport with zero horizontal scrolling, while dragging the visible
/// horizontal scrollbar exposes all remaining historical fields.
abstract final class LedgerCols {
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

/// Interactive sortable header row for the virtualised Transactions Ledger.
class LedgerHeaderRow extends StatelessWidget {
  const LedgerHeaderRow({
    super.key,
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
            width: LedgerCols.checkbox,
            child: Checkbox(
              value: allSelected,
              onChanged: (v) => onToggleAll(v ?? false),
            ),
          ),
          sortCell(TransactionSortField.dateApplied, LedgerCols.dateApplied),
          sortCell(TransactionSortField.account, LedgerCols.account),
          sortCell(TransactionSortField.supplier, LedgerCols.supplier),
          sortCell(TransactionSortField.service, LedgerCols.service),
          sortCell(TransactionSortField.description, LedgerCols.description),
          sortCell(
            TransactionSortField.amount,
            LedgerCols.amount,
            alignRight: true,
          ),
          staticCell(
            l10n.incExpColActions,
            LedgerCols.actions,
            align: TextAlign.center,
          ),
          sortCell(TransactionSortField.datePaid, LedgerCols.datePaid),
          sortCell(TransactionSortField.dateIssued, LedgerCols.dateIssued),
          sortCell(TransactionSortField.yearMonth, LedgerCols.yearMonth),
          sortCell(TransactionSortField.taxYear, LedgerCols.taxYear),
          sortCell(
            TransactionSortField.accountNumber,
            LedgerCols.accountNumber,
          ),
          sortCell(TransactionSortField.provider, LedgerCols.provider),
          sortCell(TransactionSortField.referenceNumber, LedgerCols.refNum),
        ],
      ),
    );
  }
}

/// Virtualised ledger row with hover tooltips on truncated `Supplier` and
/// `Description` cells (`TD-65`).
class LedgerVirtualRow extends StatelessWidget {
  const LedgerVirtualRow({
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
      bool showTooltip = false,
    }) {
      final textWidget = Text(
        text,
        style: style ?? bodyStyle,
        textAlign: align,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      );
      return SizedBox(
        width: width,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 6),
          child: showTooltip && text.trim().isNotEmpty
              ? Tooltip(message: text, child: textWidget)
              : textWidget,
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
                    width: LedgerCols.checkbox,
                    child: Checkbox(
                      value: isSelected,
                      onChanged: (v) => onToggleSelected(v ?? false),
                    ),
                  ),
                  textCell(
                    AuFormatters.formatDate(detail.dateApplied),
                    LedgerCols.dateApplied,
                  ),
                  textCell(
                    detail.account.accountName,
                    LedgerCols.account,
                  ),
                  textCell(
                    detail.supplier.name,
                    LedgerCols.supplier,
                    showTooltip: true,
                  ),
                  SizedBox(
                    width: LedgerCols.service,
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
                  textCell(desc, LedgerCols.description, showTooltip: true),
                  textCell(
                    AuFormatters.formatSignedAud(txn.amount),
                    LedgerCols.amount,
                    align: TextAlign.right,
                    style: bodyStyle?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: txn.amount >= 0 ? scheme.primary : scheme.error,
                    ),
                  ),
                  SizedBox(
                    width: LedgerCols.actions,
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
                    LedgerCols.datePaid,
                  ),
                  textCell(
                    txn.dateIssued != null
                        ? AuFormatters.formatDate(txn.dateIssued!)
                        : '\u2014',
                    LedgerCols.dateIssued,
                  ),
                  textCell(detail.yearMonth, LedgerCols.yearMonth),
                  textCell(detail.taxYearLabel, LedgerCols.taxYear),
                  textCell(
                    detail.account.accountNumber,
                    LedgerCols.accountNumber,
                  ),
                  textCell(
                    detail.provider?.name ?? '\u2014',
                    LedgerCols.provider,
                  ),
                  textCell(
                    txn.referenceNumber ?? '\u2014',
                    LedgerCols.refNum,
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

/// Compact KPI pill chip rendered on narrow viewports in the Transactions Ledger.
class CompactKpiChip extends StatelessWidget {
  const CompactKpiChip({
    super.key,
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

/// Desktop KPI summary card rendered above the Transactions Ledger.
class SummaryKpiCard extends StatelessWidget {
  const SummaryKpiCard({
    super.key,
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
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: color,
                      fontWeight: FontWeight.w700,
                    ),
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
