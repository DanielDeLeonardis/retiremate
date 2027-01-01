import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/export/report_exporters.dart';
import '../../../../core/formatting/au_formatters.dart';
import '../../../../core/interfaces/report_exporter.dart';
import '../../../../core/io/tabular_file_gateway.dart';
import '../../../../core/widgets/help_info_button.dart';
import '../../../../l10n/generated/app_localizations.dart';
import '../../application/electricity_providers.dart';
import '../../domain/electricity_reports.dart';

/// Australian Financial Year Summary table with a frozen `Tax Year` left
/// column, synced vertical scroll, headline totals surfaced upfront, and full
/// CSV/PDF/Excel export (`FR-ELC-02`, `TD-62`).
class ElectricitySummaryTab extends ConsumerStatefulWidget {
  const ElectricitySummaryTab({super.key});

  @override
  ConsumerState<ElectricitySummaryTab> createState() =>
      _ElectricitySummaryTabState();
}

class _ElectricitySummaryTabState extends ConsumerState<ElectricitySummaryTab> {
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

  Future<void> _export(
    ExportFormat format,
    ElectricitySummaryReport report,
  ) async {
    final l10n = AppLocalizations.of(context);
    // Keep all legacy Electricity Summary columns in exported files for exact
    // spreadsheet parity.
    final headers = <String>[
      l10n.elecColTaxYear,
      l10n.elecColDays,
      l10n.elecColPeak,
      l10n.elecColOffPeak,
      if (report.hasShoulderCharges) l10n.elecColShoulder,
      l10n.elecColDailySupply,
      l10n.elecColTotalCharges,
      l10n.elecColSolarExport,
      l10n.elecColBillRelief,
      l10n.elecColCreditNonBillable,
      l10n.elecColReversedCharge,
      l10n.elecColTotalPaid,
      l10n.elecColAvgCostPerDay,
      l10n.elecColAvgChargePerDay,
      l10n.elecColAvgAfterSolarPerDay,
      l10n.elecColAvgSolarPerDay,
    ];

    final req = report.toExportRequest(
      title: l10n.elecSummaryTitle,
      subtitle: l10n.elecExportSubtitle,
      headers: headers,
      fyLabelBuilder: l10n.incExpFyLabel,
      grandTotalLabel: l10n.elecSummaryTotalResult,
    );

    final exporter = ref.read(reportExportersProvider)[format]!;
    final payload = await exporter.export(req);
    final saved = await ref
        .read(tabularFileGatewayProvider)
        .saveExportPayload(payload);
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(
        SnackBar(
          content: Text(
            saved
                ? l10n.incExpExportSaved(payload.fileName)
                : l10n.incExpExportCancelled,
          ),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    final summaryAsync = ref.watch(electricitySummaryReportProvider);

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1400),
          child: summaryAsync.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, _) =>
                Center(child: Text(l10n.commonError(e.toString()))),
            data: (report) {
              if (report.isEmpty) {
                return Center(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Text(
                      l10n.elecNoSummaryData,
                      textAlign: TextAlign.center,
                    ),
                  ),
                );
              }

              // Scrollable columns (Tax Year is frozen on the left). Promote
              // Total Charges, Solar Export, Total Paid & Avg Cost/Day into
              // the initial 1280px viewport and hide all-zero optional credit
              // columns dynamically (`TD-62`).
              final scrollCols = <(String label, double width, bool rightAlign)>[
                (l10n.elecColDays, 82.0, true),
                (l10n.elecColTotalCharges, 112.0, true),
                (l10n.elecColSolarExport, 108.0, true),
                if (report.hasBillRelief) (l10n.elecColBillRelief, 100.0, true),
                (l10n.elecColTotalPaid, 110.0, true),
                (l10n.elecColAvgCostPerDay, 106.0, true),
                (l10n.elecColPeak, 102.0, true),
                (l10n.elecColOffPeak, 102.0, true),
                if (report.hasShoulderCharges)
                  (l10n.elecColShoulder, 98.0, true),
                (l10n.elecColDailySupply, 108.0, true),
                if (report.hasNonBillableCredit)
                  (l10n.elecColCreditNonBillable, 130.0, true),
                if (report.hasReversedCharge)
                  (l10n.elecColReversedCharge, 120.0, true),
                (l10n.elecColAvgChargePerDay, 114.0, true),
                (l10n.elecColAvgAfterSolarPerDay, 134.0, true),
                (l10n.elecColAvgSolarPerDay, 108.0, true),
              ];
              final scrollWidth =
                  scrollCols.fold<double>(0.0, (sum, c) => sum + c.$2) + 12.0;

              final allRows = [...report.rows, report.grandTotal];
              final headerBg =
                  scheme.surfaceContainerHighest.withValues(alpha: 0.65);

              BoxDecoration rowDecoration(bool isTotal) => BoxDecoration(
                    color: isTotal
                        ? scheme.primaryContainer.withValues(alpha: 0.35)
                        : null,
                    border: Border(
                      top: isTotal
                          ? BorderSide(color: scheme.outlineVariant, width: 1.5)
                          : BorderSide.none,
                      bottom: BorderSide(
                        color: scheme.outlineVariant.withValues(alpha: 0.4),
                      ),
                    ),
                  );

              Widget buildFrozenRow(ElectricityFySummaryRow r) {
                final isTotal = r.isGrandTotal;
                final label = isTotal
                    ? l10n.elecSummaryTotalResult
                    : l10n.incExpFyLabel(r.taxYearEnd);
                final style = Theme.of(context).textTheme.bodySmall?.copyWith(
                      fontWeight: isTotal ? FontWeight.w700 : FontWeight.w600,
                    );
                return Container(
                  height: _rowHeight,
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  alignment: Alignment.centerLeft,
                  decoration: rowDecoration(isTotal),
                  child: Text(
                    label,
                    overflow: TextOverflow.ellipsis,
                    style: style,
                  ),
                );
              }

              Widget buildScrollRow(ElectricityFySummaryRow r) {
                final m = r.metrics;
                final isTotal = r.isGrandTotal;
                final values = <({String text, Color? color, bool bold})>[
                  (text: '${r.totalDays}', color: null, bold: isTotal),
                  (
                    text: AuFormatters.formatAud(m.totalCharges),
                    color: null,
                    bold: isTotal,
                  ),
                  (
                    text: AuFormatters.formatAud(r.solarExportAmount),
                    color: r.solarExportAmount < 0 ? scheme.primary : null,
                    bold: isTotal,
                  ),
                  if (report.hasBillRelief)
                    (
                      text: AuFormatters.formatAud(r.billReliefAmount),
                      color: r.billReliefAmount < 0 ? scheme.primary : null,
                      bold: isTotal,
                    ),
                  (
                    text: AuFormatters.formatAud(m.totalPaid),
                    color: m.totalPaid > 0 ? scheme.error : scheme.primary,
                    bold: true,
                  ),
                  (
                    text: AuFormatters.formatAud(m.avgCostPerDay),
                    color: null,
                    bold: isTotal,
                  ),
                  (
                    text: AuFormatters.formatAud(r.peakAmount),
                    color: null,
                    bold: isTotal,
                  ),
                  (
                    text: AuFormatters.formatAud(r.offPeakAmount),
                    color: null,
                    bold: isTotal,
                  ),
                  if (report.hasShoulderCharges)
                    (
                      text: AuFormatters.formatAud(r.shoulderAmount),
                      color: null,
                      bold: isTotal,
                    ),
                  (
                    text: AuFormatters.formatAud(r.dailySupplyAmount),
                    color: null,
                    bold: isTotal,
                  ),
                  if (report.hasNonBillableCredit)
                    (
                      text: AuFormatters.formatAud(r.creditNonBillableAmount),
                      color: null,
                      bold: isTotal,
                    ),
                  if (report.hasReversedCharge)
                    (
                      text: AuFormatters.formatAud(r.reversedChargeAmount),
                      color: null,
                      bold: isTotal,
                    ),
                  (
                    text: AuFormatters.formatAud(m.avgTotalChargePerDay),
                    color: null,
                    bold: isTotal,
                  ),
                  (
                    text: AuFormatters.formatAud(
                      m.avgChargeAfterSolarExportPerDay,
                    ),
                    color: null,
                    bold: isTotal,
                  ),
                  (
                    text: AuFormatters.formatAud(m.avgSolarExportPerDay),
                    color: m.avgSolarExportPerDay < 0 ? scheme.primary : null,
                    bold: isTotal,
                  ),
                ];

                final baseStyle = Theme.of(context).textTheme.bodySmall;

                return Container(
                  height: _rowHeight,
                  padding: const EdgeInsets.only(right: 12),
                  decoration: rowDecoration(isTotal),
                  child: Row(
                    children: [
                      for (var i = 0; i < scrollCols.length; i++)
                        SizedBox(
                          width: scrollCols[i].$2,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 6),
                            child: Text(
                              values[i].text,
                              textAlign: scrollCols[i].$3
                                  ? TextAlign.right
                                  : TextAlign.left,
                              overflow: TextOverflow.ellipsis,
                              style: baseStyle?.copyWith(
                                color: values[i].color ?? baseStyle.color,
                                fontWeight: values[i].bold
                                    ? FontWeight.w700
                                    : FontWeight.w400,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                );
              }

              return Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              l10n.elecSummaryTitle,
                              style: Theme.of(context).textTheme.titleLarge,
                            ),
                          ),
                          HelpInfoButton(
                            helpId: 'electricity_cross_fy_split',
                            termLabel: l10n.elecSummaryTitle,
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 10,
                        runSpacing: 8,
                        children: [
                          OutlinedButton.icon(
                            key: const Key('elec_export_csv_button'),
                            onPressed: () => _export(ExportFormat.csv, report),
                            icon: const Icon(
                              Icons.table_rows_outlined,
                              size: 18,
                            ),
                            label: Text(l10n.incExpExportCsv),
                          ),
                          OutlinedButton.icon(
                            key: const Key('elec_export_pdf_button'),
                            onPressed: () => _export(ExportFormat.pdf, report),
                            icon: const Icon(
                              Icons.picture_as_pdf_outlined,
                              size: 18,
                            ),
                            label: Text(l10n.incExpExportPdf),
                          ),
                          OutlinedButton.icon(
                            key: const Key('elec_export_excel_button'),
                            onPressed: () =>
                                _export(ExportFormat.excel, report),
                            icon: const Icon(Icons.grid_on_outlined, size: 18),
                            label: Text(l10n.incExpExportExcel),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Expanded(
                        child: LayoutBuilder(
                          builder: (context, constraints) {
                            final compact = constraints.maxWidth < 600;
                            final frozenWidth = compact ? 114.0 : 136.0;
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
                                  key: const Key('elec_summary_frozen_pane'),
                                  width: frozenWidth,
                                  child: Column(
                                    children: [
                                      Container(
                                        height: _headerHeight,
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 12,
                                        ),
                                        alignment: Alignment.centerLeft,
                                        decoration: BoxDecoration(
                                          color: headerBg,
                                          borderRadius: const BorderRadius.only(
                                            topLeft: Radius.circular(8),
                                          ),
                                        ),
                                        child: Text(
                                          l10n.elecColTaxYear,
                                          overflow: TextOverflow.ellipsis,
                                          style: headerStyle,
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
                                            itemCount: allRows.length,
                                            itemBuilder: (_, idx) =>
                                                buildFrozenRow(allRows[idx]),
                                          ),
                                        ),
                                      ),
                                      const SizedBox(
                                        height: _hScrollbarReserve,
                                      ),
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
                                    key: const Key('elec_summary_h_scrollbar'),
                                    controller: _hScrollCtrl,
                                    thumbVisibility: true,
                                    notificationPredicate: (n) =>
                                        n.metrics.axis == Axis.horizontal,
                                    child: SingleChildScrollView(
                                      key: const Key('elec_summary_h_scroll'),
                                      controller: _hScrollCtrl,
                                      primary: false,
                                      scrollDirection: Axis.horizontal,
                                      child: SizedBox(
                                        width: rightWidth,
                                        child: Column(
                                          children: [
                                            Container(
                                              height: _headerHeight,
                                              padding: const EdgeInsets.only(
                                                right: 12,
                                              ),
                                              decoration: BoxDecoration(
                                                color: headerBg,
                                                borderRadius:
                                                    const BorderRadius.only(
                                                  topRight: Radius.circular(8),
                                                ),
                                              ),
                                              child: Row(
                                                children: [
                                                  for (final c in scrollCols)
                                                    SizedBox(
                                                      width: c.$2,
                                                      child: Padding(
                                                        padding:
                                                            const EdgeInsets
                                                                .symmetric(
                                                          horizontal: 6,
                                                        ),
                                                        child: Text(
                                                          c.$1,
                                                          textAlign: c.$3
                                                              ? TextAlign.right
                                                              : TextAlign.left,
                                                          overflow: TextOverflow
                                                              .ellipsis,
                                                          style: headerStyle,
                                                        ),
                                                      ),
                                                    ),
                                                ],
                                              ),
                                            ),
                                            Expanded(
                                              child: ListView.builder(
                                                controller: _rightVScrollCtrl,
                                                primary: false,
                                                itemExtent: _rowHeight,
                                                itemCount: allRows.length,
                                                itemBuilder: (_, idx) =>
                                                    buildScrollRow(
                                                  allRows[idx],
                                                ),
                                              ),
                                            ),
                                            const SizedBox(
                                              height: _hScrollbarReserve,
                                            ),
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
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
