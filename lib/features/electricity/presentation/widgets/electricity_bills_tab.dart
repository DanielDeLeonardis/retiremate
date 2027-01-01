import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/database/app_database.dart';
import '../../../../core/formatting/au_formatters.dart';
import '../../../../core/io/tabular_file_gateway.dart';
import '../../../../core/widgets/confirm_delete_dialog.dart';
import '../../../../l10n/generated/app_localizations.dart';
import '../../application/electricity_providers.dart';
import 'electricity_bill_dialog.dart';

/// Tabular grid Bills tab for the Electricity Usage & Expense Tracker with
/// frozen left columns (`Actions`, `Start Date`, `End Date`), synced vertical
/// scrolling, headline totals promoted into the initial desktop viewport,
/// column sorting, search, and bill note tooltips (`FR-ELC-01`, `FR-ELC-02`,
/// `TD-61`).
class ElectricityBillsTab extends ConsumerStatefulWidget {
  const ElectricityBillsTab({super.key});

  @override
  ConsumerState<ElectricityBillsTab> createState() =>
      _ElectricityBillsTabState();
}

class _ElectricityBillsTabState extends ConsumerState<ElectricityBillsTab> {
  static const double _headerHeight = 44.0;
  static const double _rowHeight = 44.0;
  static const double _hScrollbarReserve = 14.0;

  final ScrollController _hScrollCtrl = ScrollController();
  final ScrollController _leftVScrollCtrl = ScrollController();
  final ScrollController _rightVScrollCtrl = ScrollController();
  final TextEditingController _searchCtrl = TextEditingController();
  bool _syncingVertical = false;

  @override
  void initState() {
    super.initState();
    _searchCtrl.text = ref.read(electricitySearchQueryProvider);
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
    _searchCtrl.dispose();
    super.dispose();
  }

  Future<void> _openBillDialog({ElectricityBillRow? existing}) async {
    final saved = await showDialog<bool>(
      context: context,
      builder: (_) => ElectricityBillDialog(existing: existing),
    );
    if (saved == true && mounted) {
      final l10n = AppLocalizations.of(context);
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(SnackBar(content: Text(l10n.elecBillSaved)));
    }
  }

  Future<void> _deleteBill(ElectricityBillRow bill) async {
    final l10n = AppLocalizations.of(context);
    final label =
        '${AuFormatters.formatDate(bill.startDate)} \u2013 ${AuFormatters.formatDate(bill.endDate)}';
    final confirmed = await showConfirmDeleteDialog(
      context,
      title: l10n.commonConfirmDeleteTitle,
      message: l10n.commonConfirmDeleteMessage(label),
    );
    if (!confirmed) return;
    await ref.read(electricityDaoProvider).deleteBill(bill.id);
    if (mounted) {
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(SnackBar(content: Text(l10n.elecBillDeleted)));
    }
  }

  Future<void> _importXlsx() async {
    final gateway = ref.read(tabularFileGatewayProvider);
    final picked = await gateway.pickXlsxFile();
    if (picked == null || !mounted) return;
    final l10n = AppLocalizations.of(context);
    try {
      final summary = await ref
          .read(legacyElectricityImporterProvider)
          .importData(picked.bytes);
      if (!mounted) return;
      final msg = summary.hasIssues
          ? '${l10n.elecImportResult(summary.rowsImported, summary.rowsRead, summary.rowsSkipped)} '
              '(${summary.issues.first.message})'
          : l10n.elecImportResult(
              summary.rowsImported,
              summary.rowsRead,
              summary.rowsSkipped,
            );
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(SnackBar(content: Text(msg)));
    } on Exception catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(SnackBar(content: Text(l10n.commonError(e.toString()))));
    }
  }

  Future<void> _importCsv() async {
    final gateway = ref.read(tabularFileGatewayProvider);
    final files = await gateway.pickCsvFiles();
    if (files.isEmpty || !mounted) return;
    final l10n = AppLocalizations.of(context);
    final importer = ref.read(legacyElectricityImporterProvider);
    var totalRead = 0;
    var totalImported = 0;
    var totalSkipped = 0;
    for (final f in files) {
      final text = utf8.decode(f.bytes, allowMalformed: true);
      final res = await importer.importCsv(text);
      totalRead += res.rowsRead;
      totalImported += res.rowsImported;
      totalSkipped += res.rowsSkipped;
    }
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(
        SnackBar(
          content: Text(
            l10n.elecImportResult(totalImported, totalRead, totalSkipped),
          ),
        ),
      );
  }

  String _sortLabel(AppLocalizations l10n, ElectricityBillSort sort) {
    return switch (sort) {
      ElectricityBillSort.dateDesc => l10n.elecSortDateDesc,
      ElectricityBillSort.dateAsc => l10n.elecSortDateAsc,
      ElectricityBillSort.paidDesc => l10n.elecSortPaidDesc,
      ElectricityBillSort.paidAsc => l10n.elecSortPaidAsc,
      ElectricityBillSort.avgDayDesc => l10n.elecSortAvgDayDesc,
      ElectricityBillSort.chargesDesc => l10n.elecSortChargesDesc,
    };
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    final viewAsync = ref.watch(electricityBillsViewDataProvider);
    final availableFys = ref.watch(electricityAvailableFysProvider);
    final selectedFy = ref.watch(electricitySelectedFyFilterProvider);
    final effectiveFy = availableFys.contains(selectedFy) ? selectedFy : null;
    final sortOrder = ref.watch(electricityBillSortProvider);
    final searchQuery = ref.watch(electricitySearchQueryProvider);

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1400),
          child: viewAsync.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, _) =>
                Center(child: Text(l10n.commonError(e.toString()))),
            data: (data) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Wrap(
                    spacing: 10,
                    runSpacing: 8,
                    children: [
                      _KpiPill(
                        label: l10n.elecKpiBills,
                        value: '${data.totalBillsCount}',
                        color: scheme.onSurface,
                      ),
                      _KpiPill(
                        label: l10n.elecKpiTotalDays,
                        value: '${data.totalDays}',
                        color: scheme.onSurface,
                      ),
                      _KpiPill(
                        label: l10n.elecKpiTotalCharges,
                        value: AuFormatters.formatAud(data.totalCharges),
                        color: scheme.error,
                      ),
                      _KpiPill(
                        label: l10n.elecKpiSolarExport,
                        value: AuFormatters.formatAud(data.totalSolarExport),
                        color: scheme.primary,
                      ),
                      _KpiPill(
                        label: l10n.elecKpiNetPaid,
                        value: AuFormatters.formatAud(data.totalPaid),
                        color: data.totalPaid > 0
                            ? scheme.error
                            : scheme.primary,
                      ),
                      _KpiPill(
                        label: l10n.elecKpiAvgPerDay,
                        value: AuFormatters.formatAud(data.avgCostPerDay),
                        color: scheme.tertiary,
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Wrap(
                        spacing: 10,
                        runSpacing: 8,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          FilledButton.icon(
                            key: const Key('elec_add_bill_button'),
                            onPressed: _openBillDialog,
                            icon: const Icon(Icons.add, size: 18),
                            label: Text(l10n.elecAddBill),
                          ),
                          OutlinedButton.icon(
                            key: const Key('elec_import_xlsx_button'),
                            onPressed: _importXlsx,
                            icon: const Icon(
                              Icons.table_view_outlined,
                              size: 18,
                            ),
                            label: Text(l10n.elecImportXlsx),
                          ),
                          OutlinedButton.icon(
                            key: const Key('elec_import_csv_button'),
                            onPressed: _importCsv,
                            icon: const Icon(
                              Icons.upload_file_outlined,
                              size: 18,
                            ),
                            label: Text(l10n.elecImportCsv),
                          ),
                          if (availableFys.isNotEmpty)
                            SizedBox(
                              width: 195,
                              child: DropdownButtonFormField<int?>(
                                key: ValueKey('elec_fy_filter_$effectiveFy'),
                                initialValue: effectiveFy,
                                isDense: true,
                                isExpanded: true,
                                decoration: InputDecoration(
                                  labelText: l10n.elecColTaxYear,
                                ),
                                items: [
                                  DropdownMenuItem<int?>(
                                    value: null,
                                    child: Text(l10n.elecFilterAllYears),
                                  ),
                                  for (final fy in availableFys)
                                    DropdownMenuItem<int?>(
                                      value: fy,
                                      child: Text(l10n.incExpFyLabel(fy)),
                                    ),
                                ],
                                onChanged: (v) => ref
                                    .read(
                                      electricitySelectedFyFilterProvider
                                          .notifier,
                                    )
                                    .state = v,
                              ),
                            ),
                          SizedBox(
                            width: 215,
                            child: DropdownButtonFormField<ElectricityBillSort>(
                              key: const Key('elec_bills_sort_dropdown'),
                              initialValue: sortOrder,
                              isDense: true,
                              isExpanded: true,
                              decoration: InputDecoration(
                                labelText: l10n.elecSortLabel,
                              ),
                              items: [
                                for (final option in ElectricityBillSort.values)
                                  DropdownMenuItem(
                                    value: option,
                                    child: Text(
                                      _sortLabel(l10n, option),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                              ],
                              onChanged: (v) {
                                if (v != null) {
                                  ref
                                      .read(electricityBillSortProvider.notifier)
                                      .state = v;
                                }
                              },
                            ),
                          ),
                          SizedBox(
                            width: 230,
                            child: TextField(
                              key: const Key('elec_bills_search_field'),
                              controller: _searchCtrl,
                              decoration: InputDecoration(
                                isDense: true,
                                prefixIcon: const Icon(Icons.search, size: 18),
                                hintText: l10n.elecSearchHint,
                                suffixIcon: searchQuery.isNotEmpty
                                    ? IconButton(
                                        key: const Key(
                                          'elec_bills_clear_search',
                                        ),
                                        tooltip: l10n.commonClearSearch,
                                        icon: const Icon(Icons.clear, size: 18),
                                        onPressed: () {
                                          _searchCtrl.clear();
                                          ref
                                              .read(
                                                electricitySearchQueryProvider
                                                    .notifier,
                                              )
                                              .state = '';
                                        },
                                      )
                                    : null,
                              ),
                              onChanged: (v) => ref
                                  .read(electricitySearchQueryProvider.notifier)
                                  .state = v,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Expanded(
                    child: data.gridRows.isEmpty
                        ? Center(
                            child: Padding(
                              padding: const EdgeInsets.all(24),
                              child: Text(
                                l10n.elecNoBills,
                                textAlign: TextAlign.center,
                              ),
                            ),
                          )
                        : _buildBillsGridCard(context, data),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildBillsGridCard(
    BuildContext context,
    ElectricityBillsViewData data,
  ) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    final headerBg = scheme.surfaceContainerHighest.withValues(alpha: 0.65);
    final borderColor = scheme.outlineVariant.withValues(alpha: 0.35);

    // Scrollable columns: headline totals (`Total Paid`, `Avg Cost/Day`) are
    // promoted immediately after `Solar Export` so all core metrics are visible
    // at 1280px desktop, while rarely-populated credit columns appear
    // dynamically whenever non-zero (`TD-61`).
    final scrollCols = <(String label, double width, bool rightAlign)>[
      (l10n.elecColTaxYear, 128.0, false),
      (l10n.elecColDays, 76.0, true),
      (l10n.elecColTotalCharges, 102.0, true),
      (l10n.elecColSolarExport, 96.0, true),
      (l10n.elecColTotalPaid, 102.0, true),
      (l10n.elecColAvgCostPerDay, 100.0, true),
      (l10n.elecColPeak, 90.0, true),
      (l10n.elecColOffPeak, 90.0, true),
      if (data.hasShoulderCharges) (l10n.elecColShoulder, 90.0, true),
      (l10n.elecColDailySupply, 98.0, true),
      (l10n.elecColAfterSolar, 98.0, true),
      if (data.hasBillRelief) (l10n.elecColBillRelief, 94.0, true),
      if (data.hasNonBillableCredit)
        (l10n.elecColCreditNonBillable, 126.0, true),
      if (data.hasReversedCharge) (l10n.elecColReversedCharge, 114.0, true),
      (l10n.elecColAvgChargePerDay, 110.0, true),
      (l10n.elecColAvgAfterSolarPerDay, 130.0, true),
      (l10n.elecColAvgSolarPerDay, 102.0, true),
      if (data.hasRetailerOrPlan) (l10n.elecColPlan, 185.0, false),
      if (data.hasUsageKwh) (l10n.elecColUsage, 200.0, false),
    ];

    final scrollTableWidth =
        scrollCols.fold<double>(0.0, (sum, c) => sum + c.$2) + 12.0;

    Color? rowBg(ElectricityBillGridRow row, int index) {
      if (row.isSegment) {
        return scheme.primaryContainer.withValues(alpha: 0.16);
      }
      return index.isOdd
          ? scheme.surfaceContainerLowest.withValues(alpha: 0.6)
          : null;
    }

    Widget buildFrozenRow(
      ElectricityBillGridRow row,
      int index,
      bool compact,
    ) {
      final isSeg = row.isSegment;
      final bill = row.parent.bill;
      final hasNotes = !isSeg && (bill.notes?.trim().isNotEmpty ?? false);
      final baseStyle = Theme.of(context).textTheme.bodySmall?.copyWith(
            color: isSeg ? scheme.onSurfaceVariant : null,
            fontStyle: isSeg ? FontStyle.italic : null,
            fontWeight: !isSeg ? FontWeight.w700 : FontWeight.w400,
          );

      return Container(
        height: _rowHeight,
        padding: const EdgeInsets.only(left: 8),
        decoration: BoxDecoration(
          color: rowBg(row, index),
          border: Border(bottom: BorderSide(color: borderColor)),
        ),
        child: Row(
          children: [
            SizedBox(
              width: compact ? 74.0 : 104.0,
              child: isSeg
                  ? Center(
                      child: Icon(
                        Icons.subdirectory_arrow_right,
                        size: 16,
                        color: scheme.primary,
                      ),
                    )
                  : Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        IconButton(
                          key: ValueKey('edit_elec_bill_${bill.id}'),
                          tooltip: l10n.elecEditBill,
                          visualDensity: VisualDensity.compact,
                          padding: EdgeInsets.zero,
                          constraints: const BoxConstraints(
                            minWidth: 28,
                            minHeight: 28,
                          ),
                          icon: const Icon(Icons.edit_outlined, size: 16),
                          onPressed: () => _openBillDialog(existing: bill),
                        ),
                        IconButton(
                          key: ValueKey('delete_elec_bill_${bill.id}'),
                          tooltip: l10n.elecDeleteBill,
                          visualDensity: VisualDensity.compact,
                          padding: EdgeInsets.zero,
                          constraints: const BoxConstraints(
                            minWidth: 28,
                            minHeight: 28,
                          ),
                          icon: const Icon(Icons.delete_outline, size: 16),
                          onPressed: () => _deleteBill(bill),
                        ),
                        if (!compact && hasNotes)
                          Tooltip(
                            key: ValueKey('elec_bill_notes_${bill.id}'),
                            message: l10n.elecNotesTooltip(bill.notes!.trim()),
                            child: Padding(
                              padding: const EdgeInsets.only(left: 2),
                              child: Icon(
                                Icons.sticky_note_2_outlined,
                                size: 15,
                                color: scheme.primary,
                              ),
                            ),
                          ),
                      ],
                    ),
            ),
            SizedBox(
              width: 86.0,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: Text(
                  AuFormatters.formatDate(row.startDate),
                  overflow: TextOverflow.ellipsis,
                  style: baseStyle,
                ),
              ),
            ),
            if (!compact)
              SizedBox(
                width: 86.0,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: Text(
                    AuFormatters.formatDate(row.endDate),
                    overflow: TextOverflow.ellipsis,
                    style: baseStyle,
                  ),
                ),
              ),
          ],
        ),
      );
    }

    Widget buildScrollRow(ElectricityBillGridRow row, int index) {
      final isSeg = row.isSegment;
      final bill = row.parent.bill;
      final m = row.metrics;
      final baseStyle = Theme.of(context).textTheme.bodySmall?.copyWith(
            color: isSeg ? scheme.onSurfaceVariant : null,
            fontStyle: isSeg ? FontStyle.italic : null,
          );

      String moneyOrDash(double v, {bool zeroAsDash = false}) {
        if (zeroAsDash && v.abs() < 0.0001) return '\u2014';
        return AuFormatters.formatAud(v);
      }

      String planLabel() {
        if (isSeg) return '';
        if (bill.retailer != null && bill.planName != null) {
          return '${bill.retailer} \u2022 ${bill.planName}';
        }
        return bill.retailer ?? bill.planName ?? '\u2014';
      }

      String usageLabel() {
        if (!m.hasUsageKwh) return '\u2014';
        return l10n.elecUsageBadge(
          m.totalUsageKwh.toStringAsFixed(1),
          (m.solarExportKwh ?? 0.0).toStringAsFixed(1),
        );
      }

      final values = <({String text, Color? color, bool bold})>[
        // Col 0: Tax Year rendered specially below.
        (text: '', color: null, bold: false),
        (text: '${m.days}', color: null, bold: false),
        (text: moneyOrDash(m.totalCharges), color: null, bold: !isSeg),
        (
          text: moneyOrDash(m.solarExportAmount),
          color: m.solarExportAmount < 0 ? scheme.primary : null,
          bold: false,
        ),
        (
          text: moneyOrDash(m.totalPaid),
          color: m.totalPaid > 0 ? scheme.error : scheme.primary,
          bold: !isSeg,
        ),
        (text: moneyOrDash(m.avgCostPerDay), color: null, bold: !isSeg),
        (text: moneyOrDash(m.peakAmount), color: null, bold: false),
        (text: moneyOrDash(m.offPeakAmount), color: null, bold: false),
        if (data.hasShoulderCharges)
          (
            text: moneyOrDash(m.shoulderAmount, zeroAsDash: true),
            color: null,
            bold: false,
          ),
        (text: moneyOrDash(m.dailySupplyAmount), color: null, bold: false),
        (
          text: moneyOrDash(m.totalChargeAfterSolarExport),
          color: null,
          bold: false,
        ),
        if (data.hasBillRelief)
          (
            text: moneyOrDash(m.billReliefAmount, zeroAsDash: true),
            color: m.billReliefAmount < 0 ? scheme.primary : null,
            bold: false,
          ),
        if (data.hasNonBillableCredit)
          (
            text: moneyOrDash(m.creditNonBillableAmount, zeroAsDash: true),
            color: m.creditNonBillableAmount < 0 ? scheme.primary : null,
            bold: false,
          ),
        if (data.hasReversedCharge)
          (
            text: moneyOrDash(m.reversedChargeAmount, zeroAsDash: true),
            color: m.reversedChargeAmount < 0 ? scheme.primary : null,
            bold: false,
          ),
        (text: moneyOrDash(m.avgTotalChargePerDay), color: null, bold: false),
        (
          text: moneyOrDash(m.avgChargeAfterSolarExportPerDay),
          color: null,
          bold: false,
        ),
        (
          text: moneyOrDash(m.avgSolarExportPerDay),
          color: m.avgSolarExportPerDay < 0 ? scheme.primary : null,
          bold: false,
        ),
        if (data.hasRetailerOrPlan)
          (text: planLabel(), color: null, bold: false),
        if (data.hasUsageKwh) (text: usageLabel(), color: null, bold: false),
      ];

      return Container(
        height: _rowHeight,
        padding: const EdgeInsets.only(right: 12),
        decoration: BoxDecoration(
          color: rowBg(row, index),
          border: Border(bottom: BorderSide(color: borderColor)),
        ),
        child: Row(
          children: [
            for (var cIdx = 0; cIdx < scrollCols.length; cIdx++)
              if (cIdx == 0)
                SizedBox(
                  width: scrollCols[cIdx].$2,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 6),
                    child: !isSeg && row.parent.isSplitAcrossFy
                        ? Align(
                            alignment: Alignment.centerLeft,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 7,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: scheme.primaryContainer,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Text(
                                l10n.elecSplitBadge(row.parent.periods.length),
                                overflow: TextOverflow.ellipsis,
                                style: Theme.of(context)
                                    .textTheme
                                    .labelSmall
                                    ?.copyWith(
                                      color: scheme.onPrimaryContainer,
                                      fontWeight: FontWeight.w600,
                                    ),
                              ),
                            ),
                          )
                        : Text(
                            row.taxYearEnd != null
                                ? l10n.incExpFyLabel(row.taxYearEnd!)
                                : '\u2014',
                            overflow: TextOverflow.ellipsis,
                            style: baseStyle,
                          ),
                  ),
                )
              else
                SizedBox(
                  width: scrollCols[cIdx].$2,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 6),
                    child: Text(
                      values[cIdx].text,
                      textAlign: scrollCols[cIdx].$3
                          ? TextAlign.right
                          : TextAlign.left,
                      overflow: TextOverflow.ellipsis,
                      style: baseStyle?.copyWith(
                        color: values[cIdx].color ?? baseStyle.color,
                        fontWeight: values[cIdx].bold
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
      clipBehavior: Clip.antiAlias,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 12, 12, 8),
        child: LayoutBuilder(
          builder: (context, constraints) {
            final compact = constraints.maxWidth < 600;
            final frozenWidth = compact ? 168.0 : 284.0;
            final remainingWidth = math.max(
              0.0,
              constraints.maxWidth - frozenWidth - 1.0,
            );
            final rightWidth = math.max(scrollTableWidth, remainingWidth);
            final headerStyle = Theme.of(context)
                .textTheme
                .labelMedium
                ?.copyWith(fontWeight: FontWeight.w700);

            return Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SizedBox(
                  key: const Key('elec_bills_frozen_pane'),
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
                              width: compact ? 74.0 : 96.0,
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 4,
                                ),
                                child: Text(
                                  l10n.incExpColActions,
                                  overflow: TextOverflow.ellipsis,
                                  style: headerStyle,
                                ),
                              ),
                            ),
                            SizedBox(
                              width: 86.0,
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 4,
                                ),
                                child: Text(
                                  l10n.elecColStartDate,
                                  overflow: TextOverflow.ellipsis,
                                  style: headerStyle,
                                ),
                              ),
                            ),
                            if (!compact)
                              SizedBox(
                                width: 86.0,
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 4,
                                  ),
                                  child: Text(
                                    l10n.elecColEndDate,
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
                            itemCount: data.gridRows.length,
                            itemBuilder: (_, idx) =>
                                buildFrozenRow(data.gridRows[idx], idx, compact),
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
                    key: const Key('elec_bills_h_scrollbar'),
                    controller: _hScrollCtrl,
                    thumbVisibility: true,
                    notificationPredicate: (n) =>
                        n.metrics.axis == Axis.horizontal,
                    child: SingleChildScrollView(
                      key: const Key('elec_bills_h_scroll'),
                      controller: _hScrollCtrl,
                      primary: false,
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
                                  for (final c in scrollCols)
                                    SizedBox(
                                      width: c.$2,
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 6,
                                        ),
                                        child: Text(
                                          c.$1,
                                          textAlign: c.$3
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
                              child: ListView.builder(
                                key: const Key('elec_bills_list'),
                                controller: _rightVScrollCtrl,
                                primary: false,
                                itemExtent: _rowHeight,
                                itemCount: data.gridRows.length,
                                itemBuilder: (_, idx) =>
                                    buildScrollRow(data.gridRows[idx], idx),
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

class _KpiPill extends StatelessWidget {
  const _KpiPill({
    required this.label,
    required this.value,
    required this.color,
  });

  final String label;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: scheme.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: Theme.of(context)
                .textTheme
                .labelSmall
                ?.copyWith(color: scheme.onSurfaceVariant),
          ),
          const SizedBox(height: 2),
          Text(
            value,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: color,
                ),
          ),
        ],
      ),
    );
  }
}
