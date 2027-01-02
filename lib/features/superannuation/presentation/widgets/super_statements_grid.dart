import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../../core/database/app_database.dart';
import '../../../../core/formatting/au_formatters.dart';
import '../../../../l10n/generated/app_localizations.dart';
import '../../domain/superannuation_calculator.dart';

/// Frozen-column tabular grid for Superannuation statements keeping `Actions`
/// and `Statement Date` pinned on the left while detail columns scroll
/// horizontally with synced vertical scrolling (`FR-SUP-02`, `TD-74`, `TD-78`).
class SuperStatementsGrid extends StatefulWidget {
  const SuperStatementsGrid({
    super.key,
    required this.displayRows,
    required this.onEditStatement,
    required this.onDeleteStatement,
  });

  final List<SuperComputedStatement> displayRows;
  final ValueChanged<SuperStatementRow> onEditStatement;
  final ValueChanged<SuperStatementRow> onDeleteStatement;

  @override
  State<SuperStatementsGrid> createState() => _SuperStatementsGridState();
}

class _SuperStatementsGridState extends State<SuperStatementsGrid> {
  static const double _headerHeight = 44.0;
  static const double _rowHeight = 44.0;
  static const double _hScrollbarReserve = 14.0;

  final ScrollController _hScrollCtrl = ScrollController();
  final ScrollController _leftVScrollCtrl = ScrollController();
  final ScrollController _rightVScrollCtrl = ScrollController();
  bool _syncingVertical = false;

  @override
  void initState() {
    super.initState();
    _leftVScrollCtrl.addListener(_syncRightFromLeft);
    _rightVScrollCtrl.addListener(_syncLeftFromRight);
  }

  void _syncRightFromLeft() {
    if (_syncingVertical || !_rightVScrollCtrl.hasClients) return;
    _syncingVertical = true;
    final max = _rightVScrollCtrl.position.maxScrollExtent;
    _rightVScrollCtrl.jumpTo(_leftVScrollCtrl.offset.clamp(0.0, max));
    _syncingVertical = false;
  }

  void _syncLeftFromRight() {
    if (_syncingVertical || !_leftVScrollCtrl.hasClients) return;
    _syncingVertical = true;
    final max = _leftVScrollCtrl.position.maxScrollExtent;
    _leftVScrollCtrl.jumpTo(_rightVScrollCtrl.offset.clamp(0.0, max));
    _syncingVertical = false;
  }

  @override
  void dispose() {
    _leftVScrollCtrl.removeListener(_syncRightFromLeft);
    _rightVScrollCtrl.removeListener(_syncLeftFromRight);
    _hScrollCtrl.dispose();
    _leftVScrollCtrl.dispose();
    _rightVScrollCtrl.dispose();
    super.dispose();
  }

  static String _fmtMoney(double? v, {bool zeroAsDash = false}) {
    if (v == null || (zeroAsDash && v.abs() < 0.005)) return '\u2014';
    return AuFormatters.formatAud(v);
  }

  static String _fmtPct(double? v) =>
      v == null ? '\u2014' : '${v.toStringAsFixed(2)}%';

  static String? _combinedNotes(SuperStatementRow s) {
    final parts = <String>[
      if (s.notes != null && s.notes!.trim().isNotEmpty) s.notes!.trim(),
      if (s.incomeProtectionNotes != null &&
          s.incomeProtectionNotes!.trim().isNotEmpty)
        s.incomeProtectionNotes!.trim(),
    ];
    return parts.isEmpty ? null : parts.join(' • ');
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;

    final scrollCols = <(String label, double width, bool rightAlign)>[
      (l10n.superColOpening, 112.0, true),
      (l10n.superColPaymentsIn, 106.0, true),
      (l10n.superColEarnings, 108.0, true),
      (l10n.superColClosing, 118.0, true),
      (l10n.superColBeforeCosts, 104.0, true),
      (l10n.superColAfterCosts, 102.0, true),
      (l10n.superColSalary, 104.0, true),
      (l10n.superColPaymentsOut, 106.0, true),
      (l10n.superColInsurance, 96.0, true),
      (l10n.superColFixedCosts, 96.0, true),
      (l10n.superColNetTax, 96.0, true),
      (l10n.superColWithdrawal, 114.0, true),
      (l10n.superColBalPct, 90.0, true),
      (l10n.superColAvgPct, 90.0, true),
      (l10n.superColRollingPct, 102.0, true),
      (l10n.superColCagr, 82.0, true),
      (l10n.superColSalaryPct, 96.0, true),
      (l10n.superColCumulIn, 110.0, true),
      (l10n.superColCumulEarnings, 118.0, true),
      (l10n.superColDeathBenefit, 114.0, true),
      (l10n.superColTpdBenefit, 110.0, true),
      (l10n.superColIncomeProtection, 108.0, true),
    ];
    final scrollWidth =
        scrollCols.fold<double>(0.0, (sum, c) => sum + c.$2) + 12.0;

    final headerBg = scheme.surfaceContainerHighest.withValues(alpha: 0.65);
    final borderColor = scheme.outlineVariant.withValues(alpha: 0.35);

    Widget buildFrozenRow(SuperComputedStatement c, int index) {
      final s = c.statement;
      final notes = _combinedNotes(s);
      final bg = index.isOdd
          ? scheme.surfaceContainerLowest.withValues(alpha: 0.6)
          : null;
      return Container(
        height: _rowHeight,
        padding: const EdgeInsets.only(left: 8),
        decoration: BoxDecoration(
          color: bg,
          border: Border(bottom: BorderSide(color: borderColor)),
        ),
        child: Row(
          children: [
            SizedBox(
              width: 112.0,
              child: Row(
                children: [
                  IconButton(
                    key: ValueKey('edit_super_stmt_${s.id}'),
                    tooltip: l10n.superEditStatement,
                    visualDensity: VisualDensity.compact,
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(
                      minWidth: 28,
                      minHeight: 28,
                    ),
                    icon: const Icon(Icons.edit_outlined, size: 16),
                    onPressed: () => widget.onEditStatement(s),
                  ),
                  IconButton(
                    key: ValueKey('delete_super_stmt_${s.id}'),
                    tooltip: l10n.superDeleteStatement,
                    visualDensity: VisualDensity.compact,
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(
                      minWidth: 28,
                      minHeight: 28,
                    ),
                    icon: const Icon(Icons.delete_outline, size: 16),
                    onPressed: () => widget.onDeleteStatement(s),
                  ),
                  if (c.hasReconciliationWarning)
                    Tooltip(
                      key: ValueKey('super_stmt_warn_${s.id}'),
                      message: l10n.superReconciliationWarning(
                        AuFormatters.formatSignedAud(c.reconciliationVariance),
                      ),
                      child: Icon(
                        Icons.warning_amber_rounded,
                        size: 16,
                        color: scheme.error,
                      ),
                    ),
                  if (notes != null)
                    Padding(
                      padding: const EdgeInsets.only(left: 2),
                      child: Tooltip(
                        key: ValueKey('super_stmt_notes_${s.id}'),
                        message: notes,
                        child: Icon(
                          Icons.notes_outlined,
                          size: 15,
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                    ),
                ],
              ),
            ),
            SizedBox(
              width: 114.0,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: Text(
                  AuFormatters.formatDate(s.statementDate),
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context)
                      .textTheme
                      .bodySmall
                      ?.copyWith(fontWeight: FontWeight.w700),
                ),
              ),
            ),
          ],
        ),
      );
    }

    Widget buildScrollRow(SuperComputedStatement c, int index) {
      final s = c.statement;
      final bg = index.isOdd
          ? scheme.surfaceContainerLowest.withValues(alpha: 0.6)
          : null;
      final baseStyle = Theme.of(context).textTheme.bodySmall;

      final cells = <({String text, Color? color, bool bold})>[
        (text: _fmtMoney(s.openingBalance), color: null, bold: false),
        (
          text: _fmtMoney(s.paymentsIn),
          color: s.paymentsIn > 0 ? scheme.primary : null,
          bold: false,
        ),
        (
          text: _fmtMoney(s.investmentEarnings),
          color: s.investmentEarnings >= 0 ? scheme.primary : scheme.error,
          bold: false,
        ),
        (
          text: _fmtMoney(c.computedClosingBalance),
          color: scheme.primary,
          bold: true,
        ),
        (
          text: _fmtPct(c.returnBeforeCostsPct),
          color: (c.returnBeforeCostsPct ?? 0) >= 0
              ? scheme.primary
              : scheme.error,
          bold: false,
        ),
        (
          text: _fmtPct(c.returnAfterCostsPct),
          color: (c.returnAfterCostsPct ?? 0) >= 0
              ? scheme.primary
              : scheme.error,
          bold: true,
        ),
        (text: _fmtMoney(s.salaryAmount), color: null, bold: false),
        (
          text: _fmtMoney(s.paymentsOut, zeroAsDash: true),
          color: s.paymentsOut < 0 ? scheme.error : null,
          bold: false,
        ),
        (
          text: _fmtMoney(s.insurancePremiums, zeroAsDash: true),
          color: s.insurancePremiums < 0 ? scheme.error : null,
          bold: false,
        ),
        (
          text: _fmtMoney(s.fixedCosts, zeroAsDash: true),
          color: s.fixedCosts < 0 ? scheme.error : null,
          bold: false,
        ),
        (
          text: _fmtMoney(s.netTax, zeroAsDash: true),
          color: s.netTax < 0 ? scheme.error : null,
          bold: false,
        ),
        (
          text: _fmtMoney(c.effectiveWithdrawalBenefit),
          color: null,
          bold: false,
        ),
        (text: _fmtPct(c.withdrawalPctIncrease), color: null, bold: false),
        (
          text: _fmtPct(c.withdrawalAllTimeAvgPctIncrease),
          color: null,
          bold: false,
        ),
        (
          text: _fmtPct(c.withdrawalRollingAvgPctIncrease),
          color: null,
          bold: false,
        ),
        (text: _fmtPct(c.withdrawalCagrPct), color: null, bold: false),
        (text: _fmtPct(c.salaryPctIncrease), color: null, bold: false),
        (text: _fmtMoney(c.cumulativePaymentsIn), color: null, bold: false),
        (
          text: _fmtMoney(c.cumulativeInvestmentEarnings),
          color: null,
          bold: false,
        ),
        (text: _fmtMoney(s.deathBenefit), color: null, bold: false),
        (text: _fmtMoney(s.tpdBenefit), color: null, bold: false),
        (text: _fmtMoney(s.incomeProtectionBenefit), color: null, bold: false),
      ];

      return Container(
        height: _rowHeight,
        padding: const EdgeInsets.only(right: 12),
        decoration: BoxDecoration(
          color: bg,
          border: Border(bottom: BorderSide(color: borderColor)),
        ),
        child: Row(
          children: [
            for (var i = 0; i < scrollCols.length; i++)
              SizedBox(
                width: scrollCols[i].$2,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 6),
                  child: Text(
                    cells[i].text,
                    textAlign:
                        scrollCols[i].$3 ? TextAlign.right : TextAlign.left,
                    overflow: TextOverflow.ellipsis,
                    style: baseStyle?.copyWith(
                      color: cells[i].color ?? baseStyle.color,
                      fontWeight:
                          cells[i].bold ? FontWeight.w700 : FontWeight.w400,
                    ),
                  ),
                ),
              ),
          ],
        ),
      );
    }

    return Card(
      clipBehavior: Clip.antiAlias,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 12, 12, 8),
        child: LayoutBuilder(
          builder: (context, constraints) {
            const frozenWidth = 234.0;
            final remaining = math.max(
              0.0,
              constraints.maxWidth - frozenWidth - 1.0,
            );
            final rightWidth = math.max(scrollWidth, remaining);
            final headerStyle = Theme.of(context)
                .textTheme
                .labelMedium
                ?.copyWith(fontWeight: FontWeight.w700);

            return Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SizedBox(
                  key: const Key('super_stmt_frozen_pane'),
                  width: frozenWidth,
                  child: Column(
                    children: [
                      Container(
                        height: _headerHeight,
                        padding: const EdgeInsets.only(left: 8),
                        decoration: BoxDecoration(
                          color: headerBg,
                          borderRadius: const BorderRadius.only(
                            topLeft: Radius.circular(8),
                          ),
                        ),
                        child: Row(
                          children: [
                            SizedBox(
                              width: 112.0,
                              child: Text(
                                l10n.incExpColActions,
                                overflow: TextOverflow.ellipsis,
                                style: headerStyle,
                              ),
                            ),
                            SizedBox(
                              width: 114.0,
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 4,
                                ),
                                child: Text(
                                  l10n.superColDate,
                                  overflow: TextOverflow.ellipsis,
                                  style: headerStyle,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Expanded(
                        child: ScrollConfiguration(
                          behavior: ScrollConfiguration.of(
                            context,
                          ).copyWith(scrollbars: false),
                          child: ListView.builder(
                            controller: _leftVScrollCtrl,
                            primary: false,
                            itemExtent: _rowHeight,
                            itemCount: widget.displayRows.length,
                            itemBuilder: (_, idx) => buildFrozenRow(
                              widget.displayRows[idx],
                              idx,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: _hScrollbarReserve),
                    ],
                  ),
                ),
                VerticalDivider(
                  width: 1,
                  thickness: 1,
                  color: scheme.outlineVariant,
                ),
                Expanded(
                  child: Scrollbar(
                    key: const Key('super_stmt_h_scrollbar'),
                    controller: _hScrollCtrl,
                    thumbVisibility: true,
                    notificationPredicate: (n) =>
                        n.metrics.axis == Axis.horizontal,
                    child: SingleChildScrollView(
                      key: const Key('super_stmt_h_scroll'),
                      controller: _hScrollCtrl,
                      scrollDirection: Axis.horizontal,
                      child: SizedBox(
                        width: rightWidth,
                        child: Column(
                          children: [
                            Container(
                              height: _headerHeight,
                              padding: const EdgeInsets.only(right: 12),
                              decoration: BoxDecoration(
                                color: headerBg,
                                borderRadius: const BorderRadius.only(
                                  topRight: Radius.circular(8),
                                ),
                              ),
                              child: Row(
                                children: [
                                  for (final col in scrollCols)
                                    SizedBox(
                                      width: col.$2,
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 6,
                                        ),
                                        child: Text(
                                          col.$1,
                                          textAlign: col.$3
                                              ? TextAlign.right
                                              : TextAlign.left,
                                          overflow: TextOverflow.ellipsis,
                                          style: headerStyle,
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                            ),
                            Expanded(
                              child: Scrollbar(
                                controller: _rightVScrollCtrl,
                                thumbVisibility: true,
                                notificationPredicate: (n) =>
                                    n.metrics.axis == Axis.vertical,
                                child: ListView.builder(
                                  controller: _rightVScrollCtrl,
                                  primary: false,
                                  itemExtent: _rowHeight,
                                  itemCount: widget.displayRows.length,
                                  itemBuilder: (_, idx) => buildScrollRow(
                                    widget.displayRows[idx],
                                    idx,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: _hScrollbarReserve),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
