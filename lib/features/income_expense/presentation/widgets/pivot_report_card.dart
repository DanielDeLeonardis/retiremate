import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/formatting/au_formatters.dart';
import '../../../../l10n/generated/app_localizations.dart';
import '../../domain/income_expense_reports.dart';

/// Viewport-bounded pivot report card with a frozen Service / Account left
/// column, synced vertical scroll, pinned header/total rows, and an
/// always-visible horizontal scrollbar (`FR-REV-06`, `TD-34`).
class PivotReportCard extends StatefulWidget {
  const PivotReportCard({
    super.key,
    required this.reportAsync,
    required this.rowHeaderLabel,
  });

  final AsyncValue<PivotTableReport> reportAsync;
  final String rowHeaderLabel;

  @override
  State<PivotReportCard> createState() => _PivotReportCardState();
}

class _PivotReportCardState extends State<PivotReportCard> {
  static const double _headerHeight = 44.0;
  static const double _rowHeight = 42.0;
  static const double _footerHeight = 44.0;
  static const double _hScrollbarReserve = 14.0;
  static const double _valueColWidth = 114.0;
  static const double _totalColWidth = 128.0;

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

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final headerBg = scheme.surfaceContainerHighest.withValues(alpha: 0.45);
    final rowBorderColor = scheme.outlineVariant.withValues(alpha: 0.35);

    return Card(
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      child: widget.reportAsync.when(
        loading: () => const Align(
          alignment: Alignment.topCenter,
          child: LinearProgressIndicator(),
        ),
        error: (e, _) => Padding(
          padding: const EdgeInsets.all(16),
          child: Text(l10n.commonError(e.toString())),
        ),
        data: (report) {
          if (report.rowLabels.isEmpty) {
            return Align(
              alignment: Alignment.topLeft,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Text(l10n.incExpNoReportData),
              ),
            );
          }

          return LayoutBuilder(
            builder: (context, constraints) {
              final compact = constraints.maxWidth < 600;
              final frozenWidth = compact ? 140.0 : 220.0;
              final headerStyle = textTheme.labelLarge?.copyWith(
                fontWeight: FontWeight.w700,
              );
              final totalStyle = textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w700,
              );

              return Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SizedBox(
                    key: const Key('pivot_frozen_column'),
                    width: frozenWidth,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Container(
                          height: _headerHeight,
                          color: headerBg,
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          alignment: Alignment.centerLeft,
                          child: Text(
                            widget.rowHeaderLabel,
                            style: headerStyle,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const Divider(height: 1),
                        Expanded(
                          child: ScrollConfiguration(
                            behavior: ScrollConfiguration.of(
                              context,
                            ).copyWith(scrollbars: false),
                            child: ListView.builder(
                              key: const Key('pivot_frozen_column_list'),
                              controller: _leftVScrollCtrl,
                              primary: false,
                              addSemanticIndexes: false,
                              itemExtent: _rowHeight,
                              itemCount: report.rowLabels.length,
                              itemBuilder: (context, index) {
                                final row = report.rowLabels[index];
                                return Container(
                                  decoration: BoxDecoration(
                                    color: index.isOdd
                                        ? scheme.surfaceContainerLowest
                                        : null,
                                    border: Border(
                                      bottom: BorderSide(color: rowBorderColor),
                                    ),
                                  ),
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                  ),
                                  alignment: Alignment.centerLeft,
                                  child: Text(
                                    row,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                        const Divider(height: 1),
                        Container(
                          height: _footerHeight,
                          color: headerBg,
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          alignment: Alignment.centerLeft,
                          child: Text(
                            l10n.incExpTotalLabel,
                            style: totalStyle,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const SizedBox(height: _hScrollbarReserve),
                      ],
                    ),
                  ),
                  const VerticalDivider(width: 1, thickness: 1),
                  Expanded(
                    child: LayoutBuilder(
                      builder: (context, rightConstraints) {
                        final rawWidth =
                            report.columnKeys.length * _valueColWidth +
                            _totalColWidth +
                            16.0;
                        final tableWidth = math.max(
                          rawWidth,
                          rightConstraints.maxWidth,
                        );

                        return Scrollbar(
                          key: const Key('pivot_horizontal_scrollbar'),
                          controller: _hScrollCtrl,
                          thumbVisibility: true,
                          notificationPredicate: (n) =>
                              n.metrics.axis == Axis.horizontal,
                          child: Scrollbar(
                            controller: _rightVScrollCtrl,
                            thumbVisibility: true,
                            notificationPredicate: (n) =>
                                n.metrics.axis == Axis.vertical,
                            child: SingleChildScrollView(
                              key: const Key('pivot_horizontal_scroll'),
                              controller: _hScrollCtrl,
                              scrollDirection: Axis.horizontal,
                              primary: false,
                              child: SizedBox(
                                width: tableWidth,
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.stretch,
                                  children: [
                                    Container(
                                      height: _headerHeight,
                                      color: headerBg,
                                      padding: const EdgeInsets.only(right: 16),
                                      child: Row(
                                        children: [
                                          for (final col in report.columnKeys)
                                            SizedBox(
                                              width: _valueColWidth,
                                              child: Padding(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                      horizontal: 8,
                                                    ),
                                                child: Align(
                                                  alignment:
                                                      Alignment.centerRight,
                                                  child: Text(
                                                    col,
                                                    style: headerStyle,
                                                    maxLines: 1,
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          SizedBox(
                                            width: _totalColWidth,
                                            child: Padding(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                    horizontal: 8,
                                                  ),
                                              child: Align(
                                                alignment:
                                                    Alignment.centerRight,
                                                child: Text(
                                                  l10n.incExpTotalLabel,
                                                  style: headerStyle,
                                                  maxLines: 1,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    const Divider(height: 1),
                                    Expanded(
                                      child: ScrollConfiguration(
                                        behavior: ScrollConfiguration.of(
                                          context,
                                        ).copyWith(scrollbars: false),
                                        child: ListView.builder(
                                          controller: _rightVScrollCtrl,
                                          primary: false,
                                          addSemanticIndexes: false,
                                          itemExtent: _rowHeight,
                                          itemCount: report.rowLabels.length,
                                          itemBuilder: (context, index) {
                                            final row = report.rowLabels[index];
                                            return Container(
                                              decoration: BoxDecoration(
                                                color: index.isOdd
                                                    ? scheme
                                                          .surfaceContainerLowest
                                                    : null,
                                                border: Border(
                                                  bottom: BorderSide(
                                                    color: rowBorderColor,
                                                  ),
                                                ),
                                              ),
                                              padding: const EdgeInsets.only(
                                                right: 16,
                                              ),
                                              child: Row(
                                                children: [
                                                  for (final col
                                                      in report.columnKeys)
                                                    SizedBox(
                                                      width: _valueColWidth,
                                                      child: Padding(
                                                        padding:
                                                            const EdgeInsets.symmetric(
                                                              horizontal: 8,
                                                            ),
                                                        child: Align(
                                                          alignment: Alignment
                                                              .centerRight,
                                                          child: Text(
                                                            AuFormatters.formatAud(
                                                              report.cellValue(
                                                                row,
                                                                col,
                                                              ),
                                                            ),
                                                            maxLines: 1,
                                                            overflow:
                                                                TextOverflow
                                                                    .ellipsis,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  SizedBox(
                                                    width: _totalColWidth,
                                                    child: Padding(
                                                      padding:
                                                          const EdgeInsets.symmetric(
                                                            horizontal: 8,
                                                          ),
                                                      child: Align(
                                                        alignment: Alignment
                                                            .centerRight,
                                                        child: Text(
                                                          AuFormatters.formatAud(
                                                            report.rowTotals[row] ??
                                                                0,
                                                          ),
                                                          style: totalStyle,
                                                          maxLines: 1,
                                                          overflow: TextOverflow
                                                              .ellipsis,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            );
                                          },
                                        ),
                                      ),
                                    ),
                                    const Divider(height: 1),
                                    Container(
                                      height: _footerHeight,
                                      color: headerBg,
                                      padding: const EdgeInsets.only(right: 16),
                                      child: Row(
                                        children: [
                                          for (final col in report.columnKeys)
                                            SizedBox(
                                              width: _valueColWidth,
                                              child: Padding(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                      horizontal: 8,
                                                    ),
                                                child: Align(
                                                  alignment:
                                                      Alignment.centerRight,
                                                  child: Text(
                                                    AuFormatters.formatAud(
                                                      report.columnTotals[col] ??
                                                          0,
                                                    ),
                                                    style: totalStyle,
                                                    maxLines: 1,
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          SizedBox(
                                            width: _totalColWidth,
                                            child: Padding(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                    horizontal: 8,
                                                  ),
                                              child: Align(
                                                alignment:
                                                    Alignment.centerRight,
                                                child: Text(
                                                  AuFormatters.formatAud(
                                                    report.grandTotal,
                                                  ),
                                                  style: totalStyle?.copyWith(
                                                    color:
                                                        report.grandTotal >= 0
                                                        ? scheme.primary
                                                        : scheme.error,
                                                  ),
                                                  maxLines: 1,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    const SizedBox(height: _hScrollbarReserve),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              );
            },
          );
        },
      ),
    );
  }
}
