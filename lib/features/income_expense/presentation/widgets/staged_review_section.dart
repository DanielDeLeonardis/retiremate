import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/database/app_database.dart';
import '../../../../core/formatting/au_formatters.dart';
import '../../../../l10n/generated/app_localizations.dart';
import '../../application/income_expense_providers.dart';

/// Step badge header shared across the Import & Review workflow.
class ImportStepHeader extends StatelessWidget {
  const ImportStepHeader({
    super.key,
    required this.stepNumber,
    required this.title,
    required this.hint,
  });

  final String stepNumber;
  final String title;
  final String hint;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CircleAvatar(
          radius: 13,
          backgroundColor: scheme.primary,
          foregroundColor: scheme.onPrimary,
          child: Text(
            stepNumber,
            style: textTheme.labelMedium?.copyWith(
              color: scheme.onPrimary,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                hint,
                style: textTheme.bodySmall?.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// Virtualised Step 2 & Step 3 staging review section backed by memoised
/// [stagedReviewViewDataProvider] (`TD-30`, `TD-31`, `TD-32`, `TD-37`, `TD-45`).
class StagedPeriodReviewSection extends ConsumerStatefulWidget {
  const StagedPeriodReviewSection({
    super.key,
    required this.periods,
    required this.activePeriod,
    required this.searchCtrl,
    required this.acctById,
    required this.suppById,
    required this.svcById,
    required this.onSelectPeriod,
    required this.onQuickCreateRule,
    required this.onEditStagedRow,
    required this.onRerunPeriod,
    required this.onDiscardPeriod,
    required this.onCommitPeriod,
  });

  final List<ProcessingPeriodRow> periods;
  final ProcessingPeriodRow activePeriod;
  final TextEditingController searchCtrl;
  final Map<int, String> acctById;
  final Map<int, String> suppById;
  final Map<int, String> svcById;
  final ValueChanged<int> onSelectPeriod;
  final ValueChanged<StagedTransactionRow> onQuickCreateRule;
  final ValueChanged<StagedTransactionRow> onEditStagedRow;
  final VoidCallback onRerunPeriod;
  final VoidCallback onDiscardPeriod;
  final void Function(StagedReviewViewData viewData) onCommitPeriod;

  @override
  ConsumerState<StagedPeriodReviewSection> createState() =>
      _StagedPeriodReviewSectionState();
}

class _StagedPeriodReviewSectionState
    extends ConsumerState<StagedPeriodReviewSection> {
  static const double _headerHeight = 42.0;
  static const double _rowHeight = 46.0;
  static const double _maxBodyHeight = 360.0;
  static const double _hScrollbarReserve = 14.0;

  static const double _colDate = 96.0;
  static const double _colAccount = 135.0;
  static const double _colDesc = 230.0;
  static const double _colSupplier = 145.0;
  static const double _colService = 150.0;
  static const double _colStatus = 128.0;
  static const double _colAmount = 110.0;
  static const double _colActions = 228.0;
  static const double _totalWidth =
      _colDate +
      _colAccount +
      _colDesc +
      _colSupplier +
      _colService +
      _colStatus +
      _colAmount +
      _colActions +
      16.0;

  final ScrollController _hScrollCtrl = ScrollController();
  final ScrollController _vScrollCtrl = ScrollController();

  @override
  void dispose() {
    _hScrollCtrl.dispose();
    _vScrollCtrl.dispose();
    super.dispose();
  }

  Map<String, double> _parseEomBalances(String? rawJson) {
    if (rawJson == null || rawJson.trim().isEmpty) return const {};
    try {
      final decoded = jsonDecode(rawJson);
      if (decoded is! Map) return const {};
      final result = <String, double>{};
      for (final entry in decoded.entries) {
        final v = entry.value;
        if (v is num) {
          result[entry.key.toString()] = v.toDouble();
        }
      }
      return result;
    } on FormatException {
      return const {};
    }
  }

  Widget _cell(
    String text,
    double width, {
    TextStyle? style,
    Alignment alignment = Alignment.centerLeft,
  }) {
    return SizedBox(
      width: width,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 6),
        child: Align(
          alignment: alignment,
          child: Text(
            text,
            style: style,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final reviewFilter = ref.watch(stagedReviewFilterProvider);
    final viewAsync = ref.watch(
      stagedReviewViewDataProvider(widget.activePeriod.id),
    );
    final isFinalised =
        widget.activePeriod.status == ProcessingPeriodStatus.finalised.name;
    final eomBalances = _parseEomBalances(widget.activePeriod.eomBalancesJson);
    final headerBg = scheme.surfaceContainerHighest.withValues(alpha: 0.45);
    final rowBorderColor = scheme.outlineVariant.withValues(alpha: 0.35);
    final headerStyle = textTheme.labelMedium?.copyWith(
      fontWeight: FontWeight.w700,
    );

    final filterDescription = switch (reviewFilter) {
      StagedReviewFilter.allFinal => l10n.incExpFilterDescAll,
      StagedReviewFilter.unmapped => l10n.incExpFilterDescUnmapped,
      StagedReviewFilter.dropped => l10n.incExpFilterDescDropped,
    };

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.incExpStagedPeriodsLabel,
          style: textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 6),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            for (final p in widget.periods)
              ChoiceChip(
                selected: p.id == widget.activePeriod.id,
                label: Text(
                  '${AuFormatters.formatDate(p.startDate)} – '
                  '${AuFormatters.formatDate(p.endDate)} '
                  '(${p.status == ProcessingPeriodStatus.finalised.name ? l10n.incExpPeriodStatusFinalised : l10n.incExpPeriodStatusInReview})',
                ),
                onSelected: (_) => widget.onSelectPeriod(p.id),
              ),
          ],
        ),
        if (eomBalances.isNotEmpty) ...[
          const SizedBox(height: 12),
          Text(
            l10n.incExpEomBalancesHeading,
            style: textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 6),
          Wrap(
            key: const Key('staged_eom_balances_strip'),
            spacing: 8,
            runSpacing: 6,
            children: [
              for (final entry in eomBalances.entries)
                Chip(
                  visualDensity: VisualDensity.compact,
                  avatar: const Icon(Icons.account_balance_outlined, size: 16),
                  label: Text(
                    '${entry.key}: ${AuFormatters.formatAud(entry.value)}',
                  ),
                ),
            ],
          ),
        ],
        const SizedBox(height: 12),
        viewAsync.when(
          loading: () => const LinearProgressIndicator(),
          error: (e, _) => Text(l10n.commonError(e.toString())),
          data: (viewData) {
            final filtered = viewData.filteredRows;
            final bodyHeight = math.min(
              filtered.length * _rowHeight,
              _maxBodyHeight,
            );
            final tableBoxHeight =
                _headerHeight + 1.0 + bodyHeight + _hScrollbarReserve;

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    ChoiceChip(
                      label: Text(
                        '${l10n.incExpReviewFilterAll} (${viewData.finalCount})',
                      ),
                      selected: reviewFilter == StagedReviewFilter.allFinal,
                      onSelected: (_) =>
                          ref.read(stagedReviewFilterProvider.notifier).state =
                              StagedReviewFilter.allFinal,
                    ),
                    ChoiceChip(
                      label: Text(
                        '${l10n.incExpReviewFilterUnmapped} (${viewData.unmappedCount})',
                      ),
                      selected: reviewFilter == StagedReviewFilter.unmapped,
                      onSelected: (_) =>
                          ref.read(stagedReviewFilterProvider.notifier).state =
                              StagedReviewFilter.unmapped,
                    ),
                    ChoiceChip(
                      label: Text(
                        '${l10n.incExpReviewFilterDropped} (${viewData.droppedCount})',
                      ),
                      selected: reviewFilter == StagedReviewFilter.dropped,
                      onSelected: (_) =>
                          ref.read(stagedReviewFilterProvider.notifier).state =
                              StagedReviewFilter.dropped,
                    ),
                    SizedBox(
                      width: 240,
                      child: TextField(
                        controller: widget.searchCtrl,
                        decoration: InputDecoration(
                          isDense: true,
                          prefixIcon: const Icon(Icons.search, size: 18),
                          labelText: l10n.incExpFilterSearchHint,
                        ),
                        onChanged: (v) =>
                            ref.read(stagedReviewQueryProvider.notifier).state =
                                v,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  filterDescription,
                  key: const Key('review_filter_description'),
                  style: textTheme.bodySmall?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 10),
                if (filtered.isEmpty)
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: scheme.surfaceContainerLowest,
                      border: Border.all(
                        color: scheme.outlineVariant.withValues(alpha: 0.5),
                      ),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      l10n.incExpNoRowsInFilter,
                      style: textTheme.bodyMedium?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  )
                else
                  DecoratedBox(
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: scheme.outlineVariant.withValues(alpha: 0.55),
                      ),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: SizedBox(
                        height: tableBoxHeight,
                        child: LayoutBuilder(
                          builder: (context, constraints) {
                            final effectiveWidth = math.max(
                              _totalWidth,
                              constraints.maxWidth,
                            );
                            return Scrollbar(
                              controller: _hScrollCtrl,
                              thumbVisibility: true,
                              notificationPredicate: (n) =>
                                  n.metrics.axis == Axis.horizontal,
                              child: Scrollbar(
                                controller: _vScrollCtrl,
                                thumbVisibility: true,
                                notificationPredicate: (n) =>
                                    n.metrics.axis == Axis.vertical,
                                child: SingleChildScrollView(
                                  controller: _hScrollCtrl,
                                  scrollDirection: Axis.horizontal,
                                  primary: false,
                                  child: SizedBox(
                                    width: effectiveWidth,
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.stretch,
                                      children: [
                                        Container(
                                          height: _headerHeight,
                                          color: headerBg,
                                          padding: const EdgeInsets.only(
                                            right: 16,
                                          ),
                                          child: Row(
                                            children: [
                                              _cell(
                                                l10n.incExpColDatePaid,
                                                _colDate,
                                                style: headerStyle,
                                              ),
                                              _cell(
                                                l10n.incExpColAccount,
                                                _colAccount,
                                                style: headerStyle,
                                              ),
                                              _cell(
                                                l10n.incExpColDescription,
                                                _colDesc,
                                                style: headerStyle,
                                              ),
                                              _cell(
                                                l10n.incExpColSupplier,
                                                _colSupplier,
                                                style: headerStyle,
                                              ),
                                              _cell(
                                                l10n.incExpColService,
                                                _colService,
                                                style: headerStyle,
                                              ),
                                              _cell(
                                                l10n.incExpColTags,
                                                _colStatus,
                                                style: headerStyle,
                                              ),
                                              _cell(
                                                l10n.incExpColAmount,
                                                _colAmount,
                                                style: headerStyle,
                                                alignment:
                                                    Alignment.centerRight,
                                              ),
                                              _cell(
                                                l10n.incExpColActions,
                                                _colActions,
                                                style: headerStyle,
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
                                              key: const Key(
                                                'virtualised_staged_list',
                                              ),
                                              controller: _vScrollCtrl,
                                              primary: false,
                                              addSemanticIndexes: false,
                                              itemExtent: _rowHeight,
                                              itemCount: filtered.length,
                                              itemBuilder: (context, index) {
                                                final r = filtered[index];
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
                                                  padding:
                                                      const EdgeInsets.only(
                                                        right: 16,
                                                      ),
                                                  child: Row(
                                                    children: [
                                                      _cell(
                                                        AuFormatters.formatDate(
                                                          r.datePaid,
                                                        ),
                                                        _colDate,
                                                      ),
                                                      _cell(
                                                        widget.acctById[r
                                                                .accountId] ??
                                                            r.rawAccountNumber,
                                                        _colAccount,
                                                      ),
                                                      _cell(
                                                        r.description ??
                                                            r
                                                                .transactionDetails,
                                                        _colDesc,
                                                      ),
                                                      _cell(
                                                        widget.suppById[r
                                                                .supplierId] ??
                                                            (r.merchantName ??
                                                                ''),
                                                        _colSupplier,
                                                      ),
                                                      _cell(
                                                        widget.svcById[r
                                                                .serviceId] ??
                                                            '',
                                                        _colService,
                                                      ),
                                                      SizedBox(
                                                        width: _colStatus,
                                                        child: Padding(
                                                          padding:
                                                              const EdgeInsets.symmetric(
                                                                horizontal: 6,
                                                              ),
                                                          child: FittedBox(
                                                            fit: BoxFit
                                                                .scaleDown,
                                                            alignment: Alignment
                                                                .centerLeft,
                                                            child: Row(
                                                              mainAxisSize:
                                                                  MainAxisSize
                                                                      .min,
                                                              children: [
                                                                if (r.isDropped)
                                                                  Chip(
                                                                    visualDensity:
                                                                        VisualDensity
                                                                            .compact,
                                                                    label: Text(
                                                                      l10n.incExpStatusDropped,
                                                                    ),
                                                                  )
                                                                else if (r
                                                                    .isUnmapped)
                                                                  Chip(
                                                                    visualDensity:
                                                                        VisualDensity
                                                                            .compact,
                                                                    backgroundColor:
                                                                        scheme
                                                                            .errorContainer,
                                                                    label: Text(
                                                                      l10n.incExpStatusUnmapped,
                                                                    ),
                                                                  )
                                                                else
                                                                  Chip(
                                                                    visualDensity:
                                                                        VisualDensity
                                                                            .compact,
                                                                    label: Text(
                                                                      l10n.incExpStatusReady,
                                                                    ),
                                                                  ),
                                                                if (r
                                                                    .isSplitChild) ...[
                                                                  const SizedBox(
                                                                    width: 4,
                                                                  ),
                                                                  Chip(
                                                                    visualDensity:
                                                                        VisualDensity
                                                                            .compact,
                                                                    label: Text(
                                                                      l10n.incExpStatusSplit,
                                                                    ),
                                                                  ),
                                                                ],
                                                              ],
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                      _cell(
                                                        AuFormatters.formatSignedAud(
                                                          r.amount,
                                                        ),
                                                        _colAmount,
                                                        alignment: Alignment
                                                            .centerRight,
                                                        style: TextStyle(
                                                          fontWeight:
                                                              FontWeight.w700,
                                                          color: r.amount >= 0
                                                              ? scheme.primary
                                                              : scheme.error,
                                                        ),
                                                      ),
                                                      SizedBox(
                                                        width: _colActions,
                                                        child: Row(
                                                          children: [
                                                            if (!isFinalised &&
                                                                !r.isDropped)
                                                              IconButton(
                                                                key: ValueKey(
                                                                  'edit_staged_${r.id}',
                                                                ),
                                                                tooltip: l10n
                                                                    .incExpEditStagedTitle,
                                                                visualDensity:
                                                                    VisualDensity
                                                                        .compact,
                                                                icon: const Icon(
                                                                  Icons
                                                                      .edit_outlined,
                                                                  size: 18,
                                                                ),
                                                                onPressed: () =>
                                                                    widget
                                                                        .onEditStagedRow(
                                                                          r,
                                                                        ),
                                                              ),
                                                            if (!isFinalised &&
                                                                r.isUnmapped &&
                                                                !r.isDropped)
                                                              TextButton(
                                                                onPressed: () =>
                                                                    widget
                                                                        .onQuickCreateRule(
                                                                          r,
                                                                        ),
                                                                child: Text(
                                                                  l10n.incExpQuickCreateRule,
                                                                ),
                                                              ),
                                                          ],
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                );
                                              },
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
                            );
                          },
                        ),
                      ),
                    ),
                  ),
                const Divider(height: 36),
                ImportStepHeader(
                  stepNumber: '3',
                  title: l10n.incExpStep3Title,
                  hint: isFinalised
                      ? l10n.incExpStep3FinalisedHint
                      : l10n.incExpStep3ReadyHint(
                          viewData.finalCount,
                          viewData.droppedCount,
                        ),
                ),
                const SizedBox(height: 18),
                if (!isFinalised && viewData.unmappedCount > 0) ...[
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: scheme.errorContainer.withValues(alpha: 0.45),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      l10n.incExpStep3UnmappedWarning(viewData.unmappedCount),
                      style: textTheme.bodySmall?.copyWith(
                        color: scheme.onErrorContainer,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                ],
                Wrap(
                  spacing: 12,
                  runSpacing: 10,
                  children: [
                    FilledButton.tonalIcon(
                      key: const Key('rerun_period_button'),
                      onPressed: isFinalised ? null : widget.onRerunPeriod,
                      icon: const Icon(Icons.refresh),
                      label: Text(l10n.incExpRerunPeriod),
                    ),
                    FilledButton.icon(
                      key: const Key('commit_period_button'),
                      onPressed: isFinalised
                          ? null
                          : () => widget.onCommitPeriod(viewData),
                      icon: const Icon(Icons.check_circle_outline),
                      label: Text(l10n.incExpCommitPeriod),
                    ),
                    OutlinedButton.icon(
                      key: const Key('discard_period_button'),
                      onPressed: isFinalised ? null : widget.onDiscardPeriod,
                      icon: const Icon(Icons.delete_outline),
                      label: Text(l10n.incExpDiscardPeriodButton),
                    ),
                  ],
                ),
              ],
            );
          },
        ),
      ],
    );
  }
}

/// Dialog allowing one-off edits to an individual staged transaction before
/// committing the period (`TD-31`).
class EditStagedTransactionDialog extends ConsumerStatefulWidget {
  const EditStagedTransactionDialog({
    super.key,
    required this.row,
    required this.accounts,
    required this.suppliers,
    required this.providers,
    required this.services,
  });

  final StagedTransactionRow row;
  final List<AccountRow> accounts;
  final List<SupplierRow> suppliers;
  final List<ProviderRow> providers;
  final List<ServiceRow> services;

  @override
  ConsumerState<EditStagedTransactionDialog> createState() =>
      _EditStagedTransactionDialogState();
}

class _EditStagedTransactionDialogState
    extends ConsumerState<EditStagedTransactionDialog> {
  final _formKey = GlobalKey<FormState>();
  late int _accountId;
  late int _supplierId;
  int? _providerId;
  late int _serviceId;
  late final TextEditingController _descCtrl;
  late final TextEditingController _refCtrl;
  late final TextEditingController _amountCtrl;

  @override
  void initState() {
    super.initState();
    final r = widget.row;
    _accountId =
        r.accountId != null && widget.accounts.any((a) => a.id == r.accountId)
        ? r.accountId!
        : widget.accounts.first.id;
    _supplierId =
        r.supplierId != null &&
            widget.suppliers.any((s) => s.id == r.supplierId)
        ? r.supplierId!
        : widget.suppliers.first.id;
    _providerId =
        r.providerId != null &&
            widget.providers.any((p) => p.id == r.providerId)
        ? r.providerId
        : null;
    _serviceId =
        r.serviceId != null && widget.services.any((s) => s.id == r.serviceId)
        ? r.serviceId!
        : widget.services.first.id;
    _descCtrl = TextEditingController(
      text: r.description ?? r.transactionDetails,
    );
    _refCtrl = TextEditingController(text: r.referenceNumber ?? '');
    _amountCtrl = TextEditingController(text: r.amount.toStringAsFixed(2));
  }

  @override
  void dispose() {
    _descCtrl.dispose();
    _refCtrl.dispose();
    _amountCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return AlertDialog(
      title: Text(l10n.incExpEditStagedTitle),
      content: SizedBox(
        width: 460,
        child: SingleChildScrollView(
          primary: false,
          padding: const EdgeInsets.only(top: 8),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                InputDecorator(
                  decoration: InputDecoration(
                    labelText: l10n.incExpFieldAccount,
                    isDense: true,
                  ),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<int>(
                      value: _accountId,
                      isDense: true,
                      isExpanded: true,
                      items: [
                        for (final a in widget.accounts)
                          DropdownMenuItem<int>(
                            value: a.id,
                            child: Text(
                              a.accountName,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                      ],
                      onChanged: (v) {
                        if (v != null) setState(() => _accountId = v);
                      },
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
                  key: const Key('staged_desc_field'),
                  controller: _descCtrl,
                  decoration: InputDecoration(
                    labelText: l10n.incExpFieldDescription,
                    isDense: true,
                  ),
                ),
                const SizedBox(height: 10),
                TextFormField(
                  controller: _refCtrl,
                  decoration: InputDecoration(
                    labelText: l10n.incExpFieldRefNum,
                    isDense: true,
                  ),
                ),
                const SizedBox(height: 10),
                TextFormField(
                  key: const Key('staged_amount_field'),
                  controller: _amountCtrl,
                  keyboardType: const TextInputType.numberWithOptions(
                    signed: true,
                    decimal: true,
                  ),
                  decoration: InputDecoration(
                    labelText: l10n.incExpFieldAmount,
                    isDense: true,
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
          key: const Key('staged_edit_save_button'),
          onPressed: () async {
            if (!(_formKey.currentState?.validate() ?? false)) return;
            await ref
                .read(incomeExpenseDaoProvider)
                .updateStagedTransaction(
                  id: widget.row.id,
                  accountId: _accountId,
                  supplierId: _supplierId,
                  providerId: _providerId,
                  serviceId: _serviceId,
                  description: _descCtrl.text.trim().isEmpty
                      ? null
                      : _descCtrl.text.trim(),
                  referenceNumber: _refCtrl.text.trim().isEmpty
                      ? null
                      : _refCtrl.text.trim(),
                  amount: double.parse(_amountCtrl.text.trim()),
                  isUnmapped: false,
                );
            if (context.mounted) Navigator.of(context).pop(true);
          },
          child: Text(l10n.commonSave),
        ),
      ],
    );
  }
}

/// Quick mapping-rule creation dialog launched directly from an unmapped staged
/// row.
class QuickMappingRuleDialog extends ConsumerStatefulWidget {
  const QuickMappingRuleDialog({
    super.key,
    required this.stagedRow,
    required this.suppliers,
    required this.services,
  });

  final StagedTransactionRow stagedRow;
  final List<SupplierRow> suppliers;
  final List<ServiceRow> services;

  @override
  ConsumerState<QuickMappingRuleDialog> createState() =>
      _QuickMappingRuleDialogState();
}

class _QuickMappingRuleDialogState
    extends ConsumerState<QuickMappingRuleDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _detailsCtrl;
  late int _supplierId;
  late int _serviceId;

  @override
  void initState() {
    super.initState();
    _detailsCtrl = TextEditingController(
      text: widget.stagedRow.merchantName?.isNotEmpty == true
          ? widget.stagedRow.merchantName!
          : widget.stagedRow.transactionDetails,
    );
    _supplierId = widget.suppliers.first.id;
    _serviceId = widget.services.first.id;
  }

  @override
  void dispose() {
    _detailsCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return AlertDialog(
      title: Text(l10n.incExpAddMappingRule),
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
                  controller: _detailsCtrl,
                  decoration: InputDecoration(
                    labelText: l10n.incExpDetailsPattern,
                    isDense: true,
                  ),
                  validator: (v) => (v == null || v.trim().isEmpty)
                      ? l10n.settingsValidationRequired
                      : null,
                ),
                const SizedBox(height: 10),
                InputDecorator(
                  decoration: InputDecoration(
                    labelText: l10n.incExpFieldSupplier,
                    isDense: true,
                  ),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<int>(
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
                    labelText: l10n.incExpFieldService,
                    isDense: true,
                  ),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<int>(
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
            await ref
                .read(incomeExpenseDaoProvider)
                .saveMappingRule(
                  transactionDetailsPattern: _detailsCtrl.text,
                  supplierId: _supplierId,
                  serviceId: _serviceId,
                );
            if (context.mounted) Navigator.of(context).pop(true);
          },
          child: Text(l10n.commonSave),
        ),
      ],
    );
  }
}
