import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/app_database.dart';
import '../../../core/formatting/au_formatters.dart';
import '../../../core/interfaces/bank_statement_parser.dart';
import '../../../core/time/clock_provider.dart';
import '../../../core/widgets/au_date_picker_field.dart';
import '../../../core/widgets/confirm_delete_dialog.dart';
import '../../../core/widgets/help_info_button.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../application/income_expense_file_gateway.dart';
import '../application/income_expense_providers.dart';
import '../domain/legacy_ref_data_importer.dart';
import 'widgets/staged_review_section.dart';

/// Interactive NAB CSV Bank Statement Import, Staging Review, Rule Re-Run,
/// Period Commit, and Historical Importer workspace (`FR-REV-02`, `FR-REV-03`,
/// `FR-REV-05`).
class ImportReviewTab extends ConsumerStatefulWidget {
  const ImportReviewTab({super.key});

  @override
  ConsumerState<ImportReviewTab> createState() => _ImportReviewTabState();
}

class _ImportReviewTabState extends ConsumerState<ImportReviewTab> {
  final TextEditingController _startCtrl = TextEditingController();
  final TextEditingController _endCtrl = TextEditingController();
  final TextEditingController _searchCtrl = TextEditingController();
  int? _selectedPeriodId;
  String? _lastNabBanner;
  String? _lastLegacyBanner;

  @override
  void initState() {
    super.initState();
    unawaited(_initSuggestedPeriod());
  }

  Future<void> _initSuggestedPeriod() async {
    final now = ref.read(clockProvider)();
    final suggested = await ref
        .read(bankStatementServiceProvider)
        .suggestNextPeriod(now: now);
    if (!mounted) return;
    setState(() {
      _startCtrl.text = AuFormatters.formatDate(suggested.startDate);
      _endCtrl.text = AuFormatters.formatDate(suggested.endDate);
    });
  }

  @override
  void dispose() {
    _startCtrl.dispose();
    _endCtrl.dispose();
    _searchCtrl.dispose();
    super.dispose();
  }

  Future<void> _importNabCsvs() async {
    final l10n = AppLocalizations.of(context);
    final start = AuFormatters.tryParseDate(_startCtrl.text);
    final end = AuFormatters.tryParseDate(_endCtrl.text);
    if (start == null || end == null || end.isBefore(start)) {
      _showSnack(l10n.settingsValidationInvalidDate);
      return;
    }

    final files = await ref
        .read(incomeExpenseFileGatewayProvider)
        .pickCsvFiles();
    if (files.isEmpty || !mounted) return;

    final parser = ref.read(bankStatementParserProvider);
    final allRaw = <RawBankTransaction>[];
    try {
      for (final file in files) {
        allRaw.addAll(parser.parse(file.asUtf8String));
      }
      final summary = await ref
          .read(bankStatementServiceProvider)
          .stageStatements(
            startDate: start,
            endDate: end,
            rawTransactions: allRaw,
            now: ref.read(clockProvider)(),
          );
      if (!mounted) return;
      final countsSummary = l10n.incExpImportCompleted(
        summary.pipelineResult.stagedRows.length,
        allRaw.length,
        allRaw.length - summary.pipelineResult.rowsInWindowCount,
      );
      final fileNames = files.map((f) => f.name).join(', ');
      final banner = l10n.incExpNabFilesLoaded(
        files.length,
        fileNames,
        countsSummary,
      );
      setState(() {
        _selectedPeriodId = summary.period.id;
        _lastNabBanner = banner;
      });
      _showSnack(banner);
    } on Exception catch (e) {
      if (mounted) _showSnack(l10n.commonError(e.toString()));
    } on StateError catch (e) {
      if (mounted) _showSnack(l10n.commonError(e.message));
    }
  }

  Future<void> _rerunPeriod(int periodId) async {
    final l10n = AppLocalizations.of(context);
    await ref
        .read(bankStatementServiceProvider)
        .rerunPeriod(periodId, now: ref.read(clockProvider)());
    if (!mounted) return;
    _showSnack(l10n.incExpRerunSuccess);
  }

  Future<void> _discardPeriod(int periodId) async {
    final l10n = AppLocalizations.of(context);
    final confirmed = await showConfirmDeleteDialog(
      context,
      title: l10n.incExpDiscardPeriodButton,
      message: l10n.incExpDiscardPeriodConfirm,
      confirmLabel: l10n.incExpDiscardPeriodButton,
    );
    if (!confirmed || !mounted) return;
    await ref.read(incomeExpenseDaoProvider).deleteProcessingPeriod(periodId);
    if (!mounted) return;
    setState(() => _selectedPeriodId = null);
    _showSnack(l10n.incExpDiscardPeriodSuccess);
  }

  Future<void> _commitPeriod(int periodId, StagedReviewViewData viewData) async {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogCtx) => AlertDialog(
        title: Text(l10n.incExpCommitConfirmTitle),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.incExpCommitConfirmMessage(
                viewData.finalCount,
                viewData.droppedCount,
              ),
            ),
            if (viewData.unmappedCount > 0) ...[
              const SizedBox(height: 10),
              Text(
                l10n.incExpCommitConfirmUnmapped(viewData.unmappedCount),
                style: TextStyle(
                  color: scheme.error,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogCtx).pop(false),
            child: Text(l10n.commonCancel),
          ),
          FilledButton(
            key: const Key('confirm_commit_button'),
            onPressed: () => Navigator.of(dialogCtx).pop(true),
            child: Text(l10n.incExpCommitPeriod),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;

    try {
      final committed = await ref
          .read(bankStatementServiceProvider)
          .commitPeriod(periodId, now: ref.read(clockProvider)());
      if (!mounted) return;
      _showSnack(l10n.incExpCommitSuccess(committed));
      await _initSuggestedPeriod();
    } on Exception catch (e) {
      if (mounted) _showSnack(l10n.commonError(e.toString()));
    }
  }

  Future<void> _importExpensesXlsx() async {
    final l10n = AppLocalizations.of(context);
    final file = await ref
        .read(incomeExpenseFileGatewayProvider)
        .pickXlsxFile();
    if (file == null || !mounted) return;

    try {
      final summary = await ref
          .read(legacyExpensesImporterProvider)
          .importData(file.bytes);
      if (!mounted) return;
      final baseMsg = l10n.incExpImportCompleted(
        summary.rowsImported,
        summary.rowsRead,
        summary.rowsSkipped,
      );
      final splitNote = summary.autoCreatedServices.isEmpty
          ? null
          : l10n.incExpAutoSplitNotice(summary.autoCreatedServices.join(', '));
      final banner = splitNote == null ? baseMsg : '$baseMsg $splitNote';
      setState(() => _lastLegacyBanner = banner);
      _showSnack(banner);
    } on Exception catch (e) {
      if (mounted) _showSnack(l10n.commonError(e.toString()));
    }
  }

  Future<void> _importRefDataCsvs() async {
    final l10n = AppLocalizations.of(context);
    final files = await ref
        .read(incomeExpenseFileGatewayProvider)
        .pickCsvFiles();
    if (files.isEmpty || !mounted) return;

    String? accountCsv;
    String? dateCsv;
    String? dropCsv;
    String? mapCsv;
    String? splitCsv;
    final matchedNames = <String>[];
    final unrecognisedNames = <String>[];

    for (final f in files) {
      final lower = f.name.toLowerCase();
      if (lower.contains('account_mapping')) {
        accountCsv = f.asUtf8String;
        matchedNames.add(f.name);
      } else if (lower.contains('date_processed')) {
        dateCsv = f.asUtf8String;
        matchedNames.add(f.name);
      } else if (lower.contains('drop_transaction')) {
        dropCsv = f.asUtf8String;
        matchedNames.add(f.name);
      } else if (lower.contains('split_mapping')) {
        splitCsv = f.asUtf8String;
        matchedNames.add(f.name);
      } else if (lower.contains('transaction_mapping')) {
        mapCsv = f.asUtf8String;
        matchedNames.add(f.name);
      } else {
        unrecognisedNames.add(f.name);
      }
    }

    final summary = await ref
        .read(legacyRefDataImporterProvider)
        .importData(
          RefDataCsvBundle(
            accountMappingCsv: accountCsv,
            dateProcessedCsv: dateCsv,
            dropTransactionMappingCsv: dropCsv,
            transactionMappingCsv: mapCsv,
            transactionSplitMappingCsv: splitCsv,
          ),
        );
    if (!mounted) return;
    final parts = <String>[
      l10n.incExpImportCompleted(
        summary.rowsImported,
        summary.rowsRead,
        summary.rowsSkipped,
      ),
      if (matchedNames.isNotEmpty)
        l10n.incExpRefDataRecognised(matchedNames.join(', ')),
      if (unrecognisedNames.isNotEmpty)
        l10n.incExpRefDataUnrecognised(unrecognisedNames.join(', ')),
    ];
    final msg = parts.join(' • ');
    setState(() => _lastLegacyBanner = msg);
    _showSnack(msg);
  }

  Future<void> _quickCreateMappingRule(StagedTransactionRow row) async {
    final dao = ref.read(incomeExpenseDaoProvider);
    await dao.ensureUnknownReferences();
    final suppliers = await dao.getAllSuppliers();
    final services = await dao.getAllServices();
    if (!mounted) return;

    final created = await showDialog<bool>(
      context: context,
      builder: (_) => QuickMappingRuleDialog(
        stagedRow: row,
        suppliers: suppliers,
        services: services,
      ),
    );
    if (created == true && mounted) {
      await _rerunPeriod(row.periodId);
    }
  }

  Future<void> _editStagedRow(StagedTransactionRow row) async {
    final dao = ref.read(incomeExpenseDaoProvider);
    await dao.ensureUnknownReferences();
    final accounts = await dao.getAllAccounts();
    final suppliers = await dao.getAllSuppliers();
    final providers = await dao.getAllProviders();
    final services = await dao.getAllServices();
    if (!mounted) return;

    await showDialog<bool>(
      context: context,
      builder: (_) => EditStagedTransactionDialog(
        row: row,
        accounts: accounts,
        suppliers: suppliers,
        providers: providers,
        services: services,
      ),
    );
  }

  void _showSnack(String msg) {
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(SnackBar(content: Text(msg)));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final now = ref.watch(clockProvider)();
    final periodsAsync = ref.watch(processingPeriodsProvider);
    final accounts = ref.watch(accountsProvider).valueOrNull ?? const [];
    final suppliers = ref.watch(suppliersProvider).valueOrNull ?? const [];
    final services = ref.watch(servicesProvider).valueOrNull ?? const [];

    final acctById = {for (final a in accounts) a.id: a.accountName};
    final suppById = {for (final s in suppliers) s.id: s.name};
    final svcById = {for (final s in services) s.id: s.name};

    final periods = periodsAsync.valueOrNull ?? const <ProcessingPeriodRow>[];
    final activePeriodId =
        _selectedPeriodId ?? (periods.isNotEmpty ? periods.first.id : null);
    ProcessingPeriodRow? activePeriod;
    for (final p in periods) {
      if (p.id == activePeriodId) {
        activePeriod = p;
        break;
      }
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1280),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Card 1: Monthly NAB CSV Statement Workflow (Steps 1 -> 2 -> 3)
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  l10n.incExpImportStatementsTitle,
                                  style: textTheme.titleLarge,
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  l10n.incExpImportStatementsSubtitle,
                                  style: textTheme.bodySmall?.copyWith(
                                    color: scheme.onSurfaceVariant,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          HelpInfoButton(
                            helpId: 'bank_statement_etl',
                            termLabel: l10n.incExpImportStatementsTitle,
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      ImportStepHeader(
                        stepNumber: '1',
                        title: l10n.incExpStep1Title,
                        hint: l10n.incExpStep1Hint,
                      ),
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 12,
                        runSpacing: 10,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          SizedBox(
                            width: 215,
                            child: AuDatePickerField(
                              fieldKey: const Key('import_period_start_field'),
                              controller: _startCtrl,
                              labelText: l10n.incExpPeriodStart,
                              initialFallbackDate: now,
                              isDense: true,
                            ),
                          ),
                          SizedBox(
                            width: 215,
                            child: AuDatePickerField(
                              fieldKey: const Key('import_period_end_field'),
                              controller: _endCtrl,
                              labelText: l10n.incExpPeriodEnd,
                              initialFallbackDate: now,
                              isDense: true,
                            ),
                          ),
                          FilledButton.icon(
                            key: const Key('import_nab_csv_button'),
                            onPressed: _importNabCsvs,
                            icon: const Icon(Icons.upload_file_outlined),
                            label: Text(l10n.incExpPickNabCsv),
                          ),
                        ],
                      ),
                      if (_lastNabBanner != null) ...[
                        const SizedBox(height: 12),
                        Container(
                          key: const Key('nab_import_status_banner'),
                          width: double.infinity,
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: scheme.primaryContainer.withValues(
                              alpha: 0.45,
                            ),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(_lastNabBanner!),
                        ),
                      ],
                      const Divider(height: 28),
                      ImportStepHeader(
                        stepNumber: '2',
                        title: l10n.incExpStep2Title,
                        hint: l10n.incExpStep2Hint,
                      ),
                      const SizedBox(height: 12),
                      if (activePeriod == null)
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: scheme.surfaceContainerLowest,
                            border: Border.all(
                              color: scheme.outlineVariant.withValues(
                                alpha: 0.5,
                              ),
                            ),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            l10n.incExpNoStagedPeriod,
                            style: textTheme.bodyMedium?.copyWith(
                              color: scheme.onSurfaceVariant,
                            ),
                          ),
                        )
                      else
                        StagedPeriodReviewSection(
                          periods: periods,
                          activePeriod: activePeriod,
                          searchCtrl: _searchCtrl,
                          acctById: acctById,
                          suppById: suppById,
                          svcById: svcById,
                          onSelectPeriod: (id) =>
                              setState(() => _selectedPeriodId = id),
                          onQuickCreateRule: _quickCreateMappingRule,
                          onEditStagedRow: _editStagedRow,
                          onRerunPeriod: () => _rerunPeriod(activePeriod!.id),
                          onDiscardPeriod: () =>
                              _discardPeriod(activePeriod!.id),
                          onCommitPeriod: (viewData) =>
                              _commitPeriod(activePeriod!.id, viewData),
                        ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              // Card 2: One-Off Historical & Legacy Spreadsheet / CSV Migration
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.incExpLegacyImportTitle,
                        style: textTheme.titleLarge,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        l10n.incExpLegacyImportSubtitle,
                        style: textTheme.bodySmall?.copyWith(
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: 14),
                      LayoutBuilder(
                        builder: (context, constraints) {
                          final wide = constraints.maxWidth >= 720;
                          final expensesOption = _LegacyOptionTile(
                            icon: Icons.table_view_outlined,
                            title: l10n.incExpImportExpensesXlsx,
                            description: l10n.incExpLegacyExpensesHint,
                            action: OutlinedButton.icon(
                              key: const Key('import_expenses_xlsx_button'),
                              onPressed: _importExpensesXlsx,
                              icon: const Icon(Icons.table_view_outlined),
                              label: Text(l10n.incExpImportExpensesXlsx),
                            ),
                          );
                          final refDataOption = _LegacyOptionTile(
                            icon: Icons.dataset_outlined,
                            title: l10n.incExpImportRefDataCsv,
                            description: l10n.incExpLegacyRefDataHint,
                            action: OutlinedButton.icon(
                              key: const Key('import_ref_data_csv_button'),
                              onPressed: _importRefDataCsvs,
                              icon: const Icon(Icons.dataset_outlined),
                              label: Text(l10n.incExpImportRefDataCsv),
                            ),
                          );
                          if (wide) {
                            return IntrinsicHeight(
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  Expanded(child: expensesOption),
                                  const SizedBox(width: 12),
                                  Expanded(child: refDataOption),
                                ],
                              ),
                            );
                          }
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              expensesOption,
                              const SizedBox(height: 12),
                              refDataOption,
                            ],
                          );
                        },
                      ),
                      if (_lastLegacyBanner != null) ...[
                        const SizedBox(height: 12),
                        Container(
                          key: const Key('legacy_import_status_banner'),
                          width: double.infinity,
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: scheme.secondaryContainer.withValues(
                              alpha: 0.45,
                            ),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(_lastLegacyBanner!),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _LegacyOptionTile extends StatelessWidget {
  const _LegacyOptionTile({
    required this.icon,
    required this.title,
    required this.description,
    required this.action,
  });

  final IconData icon;
  final String title;
  final String description;
  final Widget action;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        border: Border.all(color: scheme.outlineVariant.withValues(alpha: 0.6)),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 20, color: scheme.primary),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  title,
                  style: textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            description,
            style: textTheme.bodySmall?.copyWith(
              color: scheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 12),
          action,
        ],
      ),
    );
  }
}
