import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/export/report_exporters.dart';
import '../../../core/interfaces/report_exporter.dart';
import '../../../core/io/tabular_file_gateway.dart';
import '../../../core/time/clock_provider.dart';
import '../../../core/widgets/help_info_button.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../application/income_expense_providers.dart';
import '../domain/income_expense_reports.dart';
import 'transaction_sort_dialog.dart';
import 'widgets/pivot_report_card.dart';
import 'widgets/tax_report_view.dart';

const List<TransactionSortField> _taxReportSortFields = [
  TransactionSortField.dateApplied,
  TransactionSortField.account,
  TransactionSortField.supplier,
  TransactionSortField.service,
  TransactionSortField.amount,
  TransactionSortField.referenceNumber,
  TransactionSortField.description,
];

enum _ReportKind { month, financialYear, account, tax }

/// Financial Summary Pivot Tables (Month, Financial Year, Account) and
/// Investment vs Non-Investment Tax Report with CSV / PDF / Excel export
/// (`FR-REV-06`).
class ReportsTab extends ConsumerStatefulWidget {
  const ReportsTab({super.key});

  @override
  ConsumerState<ReportsTab> createState() => _ReportsTabState();
}

class _ReportsTabState extends ConsumerState<ReportsTab> {
  _ReportKind _selectedKind = _ReportKind.month;
  int _rangeSyncVersion = 0;
  final MenuController _fyMenuController = MenuController();

  void _toggleFyYear(int year) {
    final current = Set<int>.from(ref.read(effectiveFySummaryYearsProvider));
    if (current.contains(year)) {
      if (current.length <= 1) return;
      current.remove(year);
    } else {
      current.add(year);
    }
    ref.read(fySummarySelectedYearsOverrideProvider.notifier).state =
        Set<int>.unmodifiable(current);
  }

  void _selectLatestSixFyYears() {
    ref.read(fySummarySelectedYearsOverrideProvider.notifier).state = null;
  }

  void _selectAllFyYears(List<int> available) {
    ref.read(fySummarySelectedYearsOverrideProvider.notifier).state =
        Set<int>.unmodifiable(available);
  }

  void _onTaxHeaderSortTap(TransactionSortField field) {
    final current = ref.read(taxReportSortProvider);
    ref.read(taxReportSortProvider.notifier).state = toggleTransactionSortField(
      current,
      field,
    );
  }

  Future<void> _openTaxSortDialog() async {
    final current = ref.read(taxReportSortProvider);
    final chosen = await showDialog<List<TransactionSortCriterion>>(
      context: context,
      builder: (_) => TransactionSortDialog(
        initialCriteria: current,
        availableFields: _taxReportSortFields,
        defaultSort: defaultTaxReportSort,
      ),
    );
    if (chosen == null || !mounted) return;
    ref.read(taxReportSortProvider.notifier).state = List.unmodifiable(
      chosen.isEmpty ? defaultTaxReportSort : chosen,
    );
  }

  ReportPeriodPreset? _matchingPresetForRange(
    ({String startYearMonth, String endYearMonth}) range,
    DateTime now,
  ) {
    for (final preset in ReportPeriodPreset.values) {
      final presetRange = computeMonthRangeForPreset(preset, now);
      if (presetRange.startYearMonth == range.startYearMonth &&
          presetRange.endYearMonth == range.endYearMonth) {
        return preset;
      }
    }
    return null;
  }

  void _applyPeriodPreset(ReportPeriodPreset preset) {
    final now = ref.read(clockProvider)();
    final nextRange = computeMonthRangeForPreset(preset, now);
    ref.read(monthSummaryPresetProvider.notifier).state = preset;
    ref.read(monthSummaryRangeProvider.notifier).state = nextRange;
    setState(() => _rangeSyncVersion++);
  }

  void _updateStartMonth(String start) {
    final current = ref.read(monthSummaryRangeProvider);
    final adjustedEnd = start.compareTo(current.endYearMonth) > 0
        ? start
        : current.endYearMonth;
    final nextRange = (startYearMonth: start, endYearMonth: adjustedEnd);
    ref.read(monthSummaryRangeProvider.notifier).state = nextRange;
    ref.read(monthSummaryPresetProvider.notifier).state =
        _matchingPresetForRange(nextRange, ref.read(clockProvider)());
    if (adjustedEnd != current.endYearMonth) {
      setState(() => _rangeSyncVersion++);
    }
  }

  void _updateEndMonth(String end) {
    final current = ref.read(monthSummaryRangeProvider);
    final adjustedStart = end.compareTo(current.startYearMonth) < 0
        ? end
        : current.startYearMonth;
    final nextRange = (startYearMonth: adjustedStart, endYearMonth: end);
    ref.read(monthSummaryRangeProvider.notifier).state = nextRange;
    ref.read(monthSummaryPresetProvider.notifier).state =
        _matchingPresetForRange(nextRange, ref.read(clockProvider)());
    if (adjustedStart != current.startYearMonth) {
      setState(() => _rangeSyncVersion++);
    }
  }

  Future<void> _exportReport(
    ExportFormat format,
    ReportExportRequest request,
  ) async {
    final l10n = AppLocalizations.of(context);
    final exporter = ref.read(reportExportersProvider)[format]!;
    final payload = await exporter.export(request);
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
    final tagFilter = ref.watch(reportTagFilterProvider);
    final availableYears = ref.watch(availableTaxYearsProvider);
    final selectedTaxYear = ref.watch(selectedTaxYearProvider);
    final effectiveTaxYear = availableYears.contains(selectedTaxYear)
        ? selectedTaxYear
        : availableYears.first;

    final monthAsync = ref.watch(monthSummaryReportProvider);
    final fyAsync = ref.watch(fySummaryReportProvider);
    final accountAsync = ref.watch(accountSummaryReportProvider);
    final taxAsync = ref.watch(taxYearReportProvider);
    final taxSortCriteria = ref.watch(taxReportSortProvider);
    final monthPreset = ref.watch(monthSummaryPresetProvider);
    final monthRange = ref.watch(monthSummaryRangeProvider);
    final availableReportMonths = ref.watch(availableReportMonthsProvider);
    final availableFyYears = ref.watch(availableFySummaryYearsProvider);
    final selectedFyYears = ref.watch(effectiveFySummaryYearsProvider);
    final sortedSelectedFyAsc = selectedFyYears.toList()..sort();
    final fySubtitle = sortedSelectedFyAsc
        .map(l10n.incExpFyLabel)
        .join(', ');

    ReportExportRequest? currentExportRequest() {
      switch (_selectedKind) {
        case _ReportKind.month:
          return monthAsync.valueOrNull?.toExportRequest(
            title: l10n.incExpReportMonthSummary,
            subtitle:
                '${monthRange.startYearMonth} – ${monthRange.endYearMonth}',
            rowHeaderLabel: l10n.incExpColService,
            totalHeaderLabel: l10n.incExpTotalLabel,
          );
        case _ReportKind.financialYear:
          return fyAsync.valueOrNull?.toExportRequest(
            title: l10n.incExpReportFySummary,
            subtitle: fySubtitle,
            rowHeaderLabel: l10n.incExpColService,
            totalHeaderLabel: l10n.incExpTotalLabel,
          );
        case _ReportKind.account:
          return accountAsync.valueOrNull?.toExportRequest(
            title: l10n.incExpReportAccountSummary,
            subtitle:
                '${monthRange.startYearMonth} – ${monthRange.endYearMonth}',
            rowHeaderLabel: l10n.incExpColAccount,
            totalHeaderLabel: l10n.incExpTotalLabel,
          );
        case _ReportKind.tax:
          final r = taxAsync.valueOrNull;
          if (r == null) return null;
          final fyLabel = l10n.incExpFyLabel(r.taxYearEnd);
          return r.toExportRequest(
            title: '${l10n.incExpReportTax} $fyLabel',
            subtitle: l10n.incExpTaxExportSubtitle(fyLabel),
            investmentLabel: l10n.incExpTaxInvestmentSection,
            nonInvestmentLabel: l10n.incExpTaxNonInvestmentSection,
            headers: [
              l10n.incExpTaxExportSection,
              l10n.incExpColDateApplied,
              l10n.incExpColAccount,
              l10n.incExpColSupplier,
              l10n.incExpColProvider,
              l10n.incExpColService,
              l10n.incExpColRefNum,
              l10n.incExpColDescription,
              l10n.incExpColAmount,
            ],
            subtotalLabelBuilder: l10n.incExpTaxExportSubtotal,
            grandTotalLabel: l10n.incExpTaxExportGrandTotal,
          );
      }
    }

    final exportReq = currentExportRequest();

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1280),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Card(
                margin: EdgeInsets.zero,
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Wrap(
                        spacing: 12,
                        runSpacing: 10,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          SegmentedButton<_ReportKind>(
                            key: const Key('report_kind_selector'),
                            segments: [
                              ButtonSegment(
                                value: _ReportKind.month,
                                label: Text(l10n.incExpReportMonthSummary),
                              ),
                              ButtonSegment(
                                value: _ReportKind.financialYear,
                                label: Text(l10n.incExpReportFySummary),
                              ),
                              ButtonSegment(
                                value: _ReportKind.account,
                                label: Text(l10n.incExpReportAccountSummary),
                              ),
                              ButtonSegment(
                                value: _ReportKind.tax,
                                label: Text(l10n.incExpReportTax),
                              ),
                            ],
                            selected: {_selectedKind},
                            onSelectionChanged: (sel) =>
                                setState(() => _selectedKind = sel.first),
                          ),
                          HelpInfoButton(
                            helpId: 'ato_tax_deductions',
                            termLabel: l10n.incExpReportTax,
                          ),
                        ],
                      ),
                      if (_selectedKind == _ReportKind.month ||
                          _selectedKind == _ReportKind.account) ...[
                        const SizedBox(height: 12),
                        Wrap(
                          spacing: 12,
                          runSpacing: 10,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: [
                            SegmentedButton<ReportPeriodPreset>(
                              key: const Key('month_summary_preset_toggle'),
                              emptySelectionAllowed: true,
                              segments: [
                                ButtonSegment(
                                  value:
                                      ReportPeriodPreset.currentFinancialYear,
                                  label: Text(l10n.incExpPresetCurrentFy),
                                ),
                                ButtonSegment(
                                  value: ReportPeriodPreset.currentCalendarYear,
                                  label: Text(l10n.incExpPresetCurrentCalendar),
                                ),
                              ],
                              selected: monthPreset == null
                                  ? const <ReportPeriodPreset>{}
                                  : {monthPreset},
                              onSelectionChanged: (sel) {
                                if (sel.isNotEmpty) {
                                  _applyPeriodPreset(sel.first);
                                }
                              },
                            ),
                            SizedBox(
                              width: 155,
                              child: DropdownButtonFormField<String>(
                                key: ValueKey(
                                  'month_start_$_rangeSyncVersion',
                                ),
                                initialValue: monthRange.startYearMonth,
                                isDense: true,
                                isExpanded: true,
                                decoration: InputDecoration(
                                  labelText: l10n.incExpMonthStartLabel,
                                ),
                                items: [
                                  for (final m in availableReportMonths)
                                    DropdownMenuItem(value: m, child: Text(m)),
                                ],
                                onChanged: (v) {
                                  if (v != null) _updateStartMonth(v);
                                },
                              ),
                            ),
                            SizedBox(
                              width: 155,
                              child: DropdownButtonFormField<String>(
                                key: ValueKey('month_end_$_rangeSyncVersion'),
                                initialValue: monthRange.endYearMonth,
                                isDense: true,
                                isExpanded: true,
                                decoration: InputDecoration(
                                  labelText: l10n.incExpMonthEndLabel,
                                ),
                                items: [
                                  for (final m in availableReportMonths)
                                    DropdownMenuItem(value: m, child: Text(m)),
                                ],
                                onChanged: (v) {
                                  if (v != null) _updateEndMonth(v);
                                },
                              ),
                            ),
                          ],
                        ),
                      ],
                      if (_selectedKind == _ReportKind.financialYear) ...[
                        const SizedBox(height: 12),
                        Wrap(
                          spacing: 12,
                          runSpacing: 10,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: [
                            _FinancialYearMultiSelectDropdown(
                              controller: _fyMenuController,
                              availableYears: availableFyYears,
                              selectedYears: selectedFyYears,
                              onToggleYear: _toggleFyYear,
                              onSelectLatestSix: _selectLatestSixFyYears,
                              onSelectAll: () =>
                                  _selectAllFyYears(availableFyYears),
                            ),
                          ],
                        ),
                      ],
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 10,
                        runSpacing: 8,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          if (_selectedKind != _ReportKind.tax) ...[
                            FilterChip(
                              label: Text(l10n.incExpTagCash),
                              selected: tagFilter.onlyCash,
                              onSelected: (v) =>
                                  ref
                                      .read(reportTagFilterProvider.notifier)
                                      .state = tagFilter.copyWith(onlyCash: v),
                            ),
                            FilterChip(
                              label: Text(l10n.incExpTagInvestment),
                              selected: tagFilter.onlyInvestment,
                              onSelected: (v) =>
                                  ref
                                      .read(reportTagFilterProvider.notifier)
                                      .state = tagFilter.copyWith(
                                    onlyInvestment: v,
                                  ),
                            ),
                            FilterChip(
                              label: Text(l10n.incExpTagTax),
                              selected: tagFilter.onlyTax,
                              onSelected: (v) =>
                                  ref
                                      .read(reportTagFilterProvider.notifier)
                                      .state = tagFilter.copyWith(
                                    onlyTax: v,
                                  ),
                            ),
                            FilterChip(
                              label: Text(l10n.incExpTagDiscretionary),
                              selected: tagFilter.onlyDiscretionary,
                              onSelected: (v) =>
                                  ref
                                      .read(reportTagFilterProvider.notifier)
                                      .state = tagFilter.copyWith(
                                    onlyDiscretionary: v,
                                  ),
                            ),
                          ] else ...[
                            SizedBox(
                              width: 220,
                              child: DropdownButtonFormField<int>(
                                key: const ValueKey('tax_fy_dropdown'),
                                initialValue: effectiveTaxYear,
                                isDense: true,
                                isExpanded: true,
                                decoration: InputDecoration(
                                  labelText: l10n.incExpTaxYearLabel,
                                ),
                                items: [
                                  for (final y in availableYears)
                                    DropdownMenuItem(
                                      value: y,
                                      child: Text(l10n.incExpFyLabel(y)),
                                    ),
                                ],
                                onChanged: (v) {
                                  if (v != null) {
                                    ref
                                            .read(
                                              selectedTaxYearProvider.notifier,
                                            )
                                            .state =
                                        v;
                                  }
                                },
                              ),
                            ),
                            OutlinedButton.icon(
                              key: const Key('tax_sort_button'),
                              onPressed: _openTaxSortDialog,
                              icon: const Icon(Icons.sort, size: 18),
                              label: Text(
                                taxSortCriteria.length > 1
                                    ? l10n.incExpSortButtonCount(
                                        taxSortCriteria.length,
                                      )
                                    : l10n.incExpSortButton,
                              ),
                            ),
                          ],
                          OutlinedButton.icon(
                            key: const Key('export_csv_button'),
                            onPressed: exportReq == null
                                ? null
                                : () => _exportReport(
                                    ExportFormat.csv,
                                    exportReq,
                                  ),
                            icon: const Icon(
                              Icons.table_chart_outlined,
                              size: 18,
                            ),
                            label: Text(l10n.incExpExportCsv),
                          ),
                          OutlinedButton.icon(
                            key: const Key('export_pdf_button'),
                            onPressed: exportReq == null
                                ? null
                                : () => _exportReport(
                                    ExportFormat.pdf,
                                    exportReq,
                                  ),
                            icon: const Icon(
                              Icons.picture_as_pdf_outlined,
                              size: 18,
                            ),
                            label: Text(l10n.incExpExportPdf),
                          ),
                          OutlinedButton.icon(
                            key: const Key('export_excel_button'),
                            onPressed: exportReq == null
                                ? null
                                : () => _exportReport(
                                    ExportFormat.excel,
                                    exportReq,
                                  ),
                            icon: const Icon(Icons.grid_on_outlined, size: 18),
                            label: Text(l10n.incExpExportExcel),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Expanded(
                child: switch (_selectedKind) {
                  _ReportKind.month => PivotReportCard(
                    key: const ValueKey('pivot_month'),
                    reportAsync: monthAsync,
                    rowHeaderLabel: l10n.incExpColService,
                  ),
                  _ReportKind.financialYear => PivotReportCard(
                    key: const ValueKey('pivot_fy'),
                    reportAsync: fyAsync,
                    rowHeaderLabel: l10n.incExpColService,
                  ),
                  _ReportKind.account => PivotReportCard(
                    key: const ValueKey('pivot_account'),
                    reportAsync: accountAsync,
                    rowHeaderLabel: l10n.incExpColAccount,
                  ),
                  _ReportKind.tax => TaxReportView(
                    reportAsync: taxAsync,
                    sortCriteria: taxSortCriteria,
                    onSortFieldTap: _onTaxHeaderSortTap,
                  ),
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FinancialYearMultiSelectDropdown extends StatelessWidget {
  const _FinancialYearMultiSelectDropdown({
    required this.controller,
    required this.availableYears,
    required this.selectedYears,
    required this.onToggleYear,
    required this.onSelectLatestSix,
    required this.onSelectAll,
  });

  final MenuController controller;
  final List<int> availableYears;
  final Set<int> selectedYears;
  final ValueChanged<int> onToggleYear;
  final VoidCallback onSelectLatestSix;
  final VoidCallback onSelectAll;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final summaryText = selectedYears.length == 1
        ? l10n.incExpFyLabel(selectedYears.first)
        : l10n.incExpFySelectedCount(selectedYears.length);

    return MenuAnchor(
      controller: controller,
      menuChildren: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextButton(
                key: const Key('fy_dropdown_latest_six'),
                onPressed: onSelectLatestSix,
                child: Text(l10n.incExpFyLatestSix),
              ),
              TextButton(
                key: const Key('fy_dropdown_select_all'),
                onPressed: onSelectAll,
                child: Text(l10n.incExpSelectAll),
              ),
              TextButton(
                key: const Key('fy_dropdown_done'),
                onPressed: controller.close,
                child: Text(l10n.commonDone),
              ),
            ],
          ),
        ),
        const Divider(height: 1),
        ConstrainedBox(
          constraints: const BoxConstraints(maxHeight: 280, minWidth: 260),
          child: SingleChildScrollView(
            primary: false,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (final year in availableYears)
                  Builder(
                    builder: (context) {
                      final isSelected = selectedYears.contains(year);
                      final canToggle = !isSelected || selectedYears.length > 1;
                      return InkWell(
                        key: ValueKey('fy_option_$year'),
                        onTap: canToggle ? () => onToggleYear(year) : null,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 4,
                          ),
                          child: Row(
                            children: [
                              Checkbox(
                                value: isSelected,
                                onChanged: canToggle
                                    ? (_) => onToggleYear(year)
                                    : null,
                                visualDensity: VisualDensity.compact,
                              ),
                              const SizedBox(width: 6),
                              Text(l10n.incExpFyLabel(year)),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
              ],
            ),
          ),
        ),
      ],
      builder: (context, menuCtrl, child) {
        return SizedBox(
          width: 240,
          child: InkWell(
            key: const Key('fy_years_dropdown'),
            borderRadius: BorderRadius.circular(8),
            onTap: () {
              if (menuCtrl.isOpen) {
                menuCtrl.close();
              } else {
                menuCtrl.open();
              }
            },
            child: InputDecorator(
              decoration: InputDecoration(
                labelText: l10n.incExpFyFilterLabel,
                isDense: true,
                suffixIcon: const Icon(Icons.arrow_drop_down),
              ),
              child: Text(summaryText, overflow: TextOverflow.ellipsis),
            ),
          ),
        );
      },
    );
  }
}
