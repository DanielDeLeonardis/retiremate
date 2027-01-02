import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/database/app_database.dart';
import '../../../../core/export/report_exporters.dart';
import '../../../../core/formatting/au_formatters.dart';
import '../../../../core/interfaces/report_exporter.dart';
import '../../../../core/io/tabular_file_gateway.dart';
import '../../../../core/widgets/confirm_delete_dialog.dart';
import '../../../../l10n/generated/app_localizations.dart';
import '../../application/superannuation_providers.dart';
import '../../data/superannuation_dao.dart';
import '../../domain/superannuation_calculator.dart';
import '../../domain/superannuation_reports.dart';
import 'super_account_dialog.dart';
import 'super_statement_dialog.dart';
import 'super_statements_grid.dart';

/// Superannuation Statement Detail tab with account selector, sort & year
/// filters, XLSX/CSV historical import, rolling-window selector, CSV/PDF/Excel
/// exports, and frozen-column [SuperStatementsGrid] (`FR-SUP-02`, `FR-SUP-03`).
class SuperStatementsTab extends ConsumerStatefulWidget {
  const SuperStatementsTab({super.key});

  @override
  ConsumerState<SuperStatementsTab> createState() => _SuperStatementsTabState();
}

class _SuperStatementsTabState extends ConsumerState<SuperStatementsTab> {
  Future<void> _openAddAccountDialog() async {
    final saved = await showDialog<bool>(
      context: context,
      builder: (_) => const SuperAccountDialog(),
    );
    if (saved == true && mounted) {
      final l10n = AppLocalizations.of(context);
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(SnackBar(content: Text(l10n.superAccountSaved)));
    }
  }

  Future<void> _openStatementDialog(
    SuperAccountBundle bundle, {
    SuperStatementRow? existing,
    double? suggestedOpening,
  }) async {
    final existingDates = {
      for (final s in bundle.statements)
        DateTime(
          s.statementDate.year,
          s.statementDate.month,
          s.statementDate.day,
        ),
    };
    final saved = await showDialog<bool>(
      context: context,
      builder: (_) => SuperStatementDialog(
        accountId: bundle.account.id,
        existing: existing,
        suggestedOpeningBalance: suggestedOpening,
        existingStatementDates: existingDates,
      ),
    );
    if (saved == true && mounted) {
      final l10n = AppLocalizations.of(context);
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(SnackBar(content: Text(l10n.superStatementSaved)));
    }
  }

  Future<void> _deleteStatement(SuperStatementRow stmt) async {
    final l10n = AppLocalizations.of(context);
    final confirmed = await showConfirmDeleteDialog(
      context,
      title: l10n.commonConfirmDeleteTitle,
      message: l10n.commonConfirmDeleteMessage(
        AuFormatters.formatDate(stmt.statementDate),
      ),
    );
    if (!confirmed) return;
    await ref.read(superannuationDaoProvider).deleteStatement(stmt.id);
    if (mounted) {
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(SnackBar(content: Text(l10n.superStatementDeleted)));
    }
  }

  Future<void> _importXlsx(int accountId) async {
    final picked = await ref.read(tabularFileGatewayProvider).pickXlsxFile();
    if (picked == null || !mounted) return;
    final l10n = AppLocalizations.of(context);
    try {
      final res = await ref
          .read(legacySuperImporterProvider(accountId))
          .importData(picked.bytes);
      if (!mounted) return;
      final msg = res.hasIssues
          ? '${l10n.superImportResult(res.rowsImported, res.rowsRead, res.rowsSkipped)} '
              '(${res.issues.first.message})'
          : l10n.superImportResult(
              res.rowsImported,
              res.rowsRead,
              res.rowsSkipped,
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

  Future<void> _importCsv(int accountId) async {
    final files = await ref.read(tabularFileGatewayProvider).pickCsvFiles();
    if (files.isEmpty || !mounted) return;
    final l10n = AppLocalizations.of(context);
    final importer = ref.read(legacySuperImporterProvider(accountId));
    var read = 0;
    var imported = 0;
    var skipped = 0;
    for (final f in files) {
      final text = utf8.decode(f.bytes, allowMalformed: true);
      final res = await importer.importCsv(text);
      read += res.rowsRead;
      imported += res.rowsImported;
      skipped += res.rowsSkipped;
    }
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(
        SnackBar(
          content: Text(l10n.superImportResult(imported, read, skipped)),
        ),
      );
  }

  Future<void> _export(
    ExportFormat format,
    SuperAccountBundle bundle,
    List<SuperComputedStatement> statements,
  ) async {
    final l10n = AppLocalizations.of(context);
    final headers = <String>[
      l10n.superColDate,
      l10n.superColSalary,
      l10n.superColSalaryPct,
      l10n.superColOpening,
      l10n.superColPaymentsIn,
      l10n.superColPaymentsOut,
      l10n.superColInsurance,
      l10n.superColFixedCosts,
      l10n.superColNetTax,
      l10n.superColEarnings,
      l10n.superColClosing,
      l10n.superColWithdrawal,
      l10n.superColBeforeCosts,
      l10n.superColAfterCosts,
      l10n.superColBalPct,
      l10n.superColCumulIn,
      l10n.superColCumulEarnings,
      l10n.superColDeathBenefit,
      l10n.superColTpdBenefit,
      l10n.superColIncomeProtection,
    ];
    final req = SuperannuationReportBuilder.buildStatementExport(
      title: l10n.superExportTitle,
      subtitle: l10n.superExportSubtitle(
        bundle.account.fundName,
        bundle.account.accountName,
      ),
      headers: headers,
      statements: statements,
    );
    final payload = await ref.read(reportExportersProvider)[format]!.export(req);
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
    final bundles =
        ref.watch(superAccountBundlesProvider).valueOrNull ?? const [];
    final bundle = ref.watch(effectiveSuperAccountBundleProvider);
    final computed = ref.watch(selectedSuperComputedStatementsProvider);
    final displayRows = ref.watch(selectedSuperDisplayStatementsProvider);
    final availableYears = ref.watch(selectedSuperAvailableYearsProvider);
    final selectedYear = ref.watch(superStatementsYearFilterProvider);
    final sortDesc = ref.watch(superStatementsSortDescProvider);
    final rollingWindow = ref.watch(superRollingWindowProvider);

    if (bundle == null) {
      return Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 540),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      l10n.superNoAccounts,
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      l10n.superEmptyImportHint,
                      textAlign: TextAlign.center,
                      style: Theme.of(context)
                          .textTheme
                          .bodySmall
                          ?.copyWith(color: scheme.onSurfaceVariant),
                    ),
                    const SizedBox(height: 14),
                    FilledButton.icon(
                      key: const Key('super_stmt_empty_add_account'),
                      onPressed: _openAddAccountDialog,
                      icon: const Icon(Icons.add, size: 18),
                      label: Text(l10n.superAddAccount),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
    }

    final validYear =
        selectedYear != null && availableYears.contains(selectedYear)
            ? selectedYear
            : null;
    final suggestedOpening =
        computed.isEmpty ? null : computed.last.effectiveWithdrawalBenefit;

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1400),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Wrap(
                    spacing: 10,
                    runSpacing: 8,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      SizedBox(
                        width: 240,
                        child: DropdownButtonFormField<int>(
                          key: ValueKey('super_stmt_acc_${bundle.account.id}'),
                          initialValue: bundle.account.id,
                          isDense: true,
                          isExpanded: true,
                          decoration: InputDecoration(
                            labelText: l10n.superSelectAccountLabel,
                          ),
                          items: [
                            for (final b in bundles)
                              DropdownMenuItem(
                                value: b.account.id,
                                child: Text(
                                  '${b.account.fundName} (${b.account.accountName})',
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                          ],
                          onChanged: (v) {
                            if (v != null) {
                              ref
                                  .read(selectedSuperAccountIdProvider.notifier)
                                  .state = v;
                              ref
                                  .read(
                                    superStatementsYearFilterProvider.notifier,
                                  )
                                  .state = null;
                            }
                          },
                        ),
                      ),
                      FilledButton.icon(
                        key: const Key('super_add_stmt_button'),
                        onPressed: () => _openStatementDialog(
                          bundle,
                          suggestedOpening: suggestedOpening,
                        ),
                        icon: const Icon(Icons.add, size: 18),
                        label: Text(l10n.superAddStatement),
                      ),
                      OutlinedButton.icon(
                        key: const Key('super_import_xlsx_button'),
                        onPressed: () => _importXlsx(bundle.account.id),
                        icon: const Icon(Icons.table_view_outlined, size: 18),
                        label: Text(l10n.superImportXlsx),
                      ),
                      OutlinedButton.icon(
                        key: const Key('super_import_csv_button'),
                        onPressed: () => _importCsv(bundle.account.id),
                        icon: const Icon(Icons.upload_file_outlined, size: 18),
                        label: Text(l10n.superImportCsv),
                      ),
                      SizedBox(
                        width: 145,
                        child: DropdownButtonFormField<int>(
                          key: const Key('super_rolling_dropdown'),
                          initialValue: rollingWindow,
                          isDense: true,
                          isExpanded: true,
                          decoration: InputDecoration(
                            labelText: l10n.superRollingWindowLabel,
                          ),
                          items: [
                            for (final n in const [3, 5, 10])
                              DropdownMenuItem(
                                value: n,
                                child: Text(l10n.superRollingYearsOption(n)),
                              ),
                          ],
                          onChanged: (v) {
                            if (v != null) {
                              ref
                                  .read(superRollingWindowProvider.notifier)
                                  .state = v;
                            }
                          },
                        ),
                      ),
                      if (availableYears.length > 1)
                        SizedBox(
                          width: 130,
                          child: DropdownButtonFormField<int?>(
                            key: const Key('super_stmt_year_dropdown'),
                            initialValue: validYear,
                            isDense: true,
                            isExpanded: true,
                            decoration: InputDecoration(
                              labelText: l10n.superStmtAllYears,
                            ),
                            items: [
                              DropdownMenuItem<int?>(
                                value: null,
                                child: Text(l10n.superStmtAllYears),
                              ),
                              for (final y in availableYears)
                                DropdownMenuItem<int?>(
                                  value: y,
                                  child: Text('$y'),
                                ),
                            ],
                            onChanged: (v) => ref
                                .read(
                                  superStatementsYearFilterProvider.notifier,
                                )
                                .state = v,
                          ),
                        ),
                      OutlinedButton.icon(
                        key: const Key('super_stmt_sort_button'),
                        onPressed: () => ref
                            .read(superStatementsSortDescProvider.notifier)
                            .state = !sortDesc,
                        icon: Icon(
                          sortDesc ? Icons.arrow_downward : Icons.arrow_upward,
                          size: 16,
                        ),
                        label: Text(
                          sortDesc
                              ? l10n.superStmtSortNewest
                              : l10n.superStmtSortOldest,
                        ),
                      ),
                      OutlinedButton.icon(
                        key: const Key('super_export_csv_button'),
                        onPressed: computed.isEmpty
                            ? null
                            : () => _export(ExportFormat.csv, bundle, computed),
                        icon: const Icon(Icons.table_rows_outlined, size: 18),
                        label: Text(l10n.incExpExportCsv),
                      ),
                      OutlinedButton.icon(
                        key: const Key('super_export_pdf_button'),
                        onPressed: computed.isEmpty
                            ? null
                            : () => _export(ExportFormat.pdf, bundle, computed),
                        icon: const Icon(
                          Icons.picture_as_pdf_outlined,
                          size: 18,
                        ),
                        label: Text(l10n.incExpExportPdf),
                      ),
                      OutlinedButton.icon(
                        key: const Key('super_export_excel_button'),
                        onPressed: computed.isEmpty
                            ? null
                            : () =>
                                _export(ExportFormat.excel, bundle, computed),
                        icon: const Icon(Icons.grid_on_outlined, size: 18),
                        label: Text(l10n.incExpExportExcel),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Expanded(
                child: displayRows.isEmpty
                    ? Center(
                        child: Padding(
                          padding: const EdgeInsets.all(24),
                          child: Text(
                            l10n.superNoStatementsYet,
                            textAlign: TextAlign.center,
                          ),
                        ),
                      )
                    : SuperStatementsGrid(
                        displayRows: displayRows,
                        onEditStatement: (s) =>
                            _openStatementDialog(bundle, existing: s),
                        onDeleteStatement: _deleteStatement,
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
