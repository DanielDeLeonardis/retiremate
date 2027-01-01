import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/formatting/au_formatters.dart';
import '../../../../l10n/generated/app_localizations.dart';
import '../../domain/income_expense_reports.dart';
import '../transaction_sort_dialog.dart';

/// Australian Financial Year Tax Report view displaying **Investment** and
/// **Non-Investment** sections with selectable service summary chips, filtered
/// subtotal indicators, sortable headers, and always-visible horizontal
/// scrollbars (`FR-REV-06`, `TD-34`, `TD-46`).
class TaxReportView extends StatefulWidget {
  const TaxReportView({
    super.key,
    required this.reportAsync,
    required this.sortCriteria,
    required this.onSortFieldTap,
  });

  final AsyncValue<TaxYearReport> reportAsync;
  final List<TransactionSortCriterion> sortCriteria;
  final ValueChanged<TransactionSortField> onSortFieldTap;

  @override
  State<TaxReportView> createState() => _TaxReportViewState();
}

class _TaxReportViewState extends State<TaxReportView> {
  final ScrollController _pageVScrollCtrl = ScrollController();

  @override
  void dispose() {
    _pageVScrollCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return widget.reportAsync.when(
      loading: () => const Align(
        alignment: Alignment.topCenter,
        child: LinearProgressIndicator(),
      ),
      error: (e, _) => Text(l10n.commonError(e.toString())),
      data: (report) {
        return Scrollbar(
          controller: _pageVScrollCtrl,
          thumbVisibility: true,
          notificationPredicate: (n) =>
              n.depth == 0 && n.metrics.axis == Axis.vertical,
          child: SingleChildScrollView(
            controller: _pageVScrollCtrl,
            primary: false,
            padding: const EdgeInsets.only(right: 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _TaxSectionCard(
                  sectionKeyPrefix: 'investment',
                  title: l10n.incExpTaxInvestmentSection,
                  section: report.investmentSection,
                  sortCriteria: widget.sortCriteria,
                  onSortFieldTap: widget.onSortFieldTap,
                ),
                const SizedBox(height: 16),
                _TaxSectionCard(
                  sectionKeyPrefix: 'non_investment',
                  title: l10n.incExpTaxNonInvestmentSection,
                  section: report.nonInvestmentSection,
                  sortCriteria: widget.sortCriteria,
                  onSortFieldTap: widget.onSortFieldTap,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _TaxSectionCard extends StatefulWidget {
  const _TaxSectionCard({
    required this.sectionKeyPrefix,
    required this.title,
    required this.section,
    required this.sortCriteria,
    required this.onSortFieldTap,
  });

  final String sectionKeyPrefix;
  final String title;
  final TaxReportSection section;
  final List<TransactionSortCriterion> sortCriteria;
  final ValueChanged<TransactionSortField> onSortFieldTap;

  @override
  State<_TaxSectionCard> createState() => _TaxSectionCardState();
}

class _TaxSectionCardState extends State<_TaxSectionCard> {
  static const double _headerHeight = 42.0;
  static const double _rowHeight = 42.0;
  static const double _maxBodyHeight = 300.0;
  static const double _hScrollbarReserve = 14.0;

  // Ordered so Date Applied, Account, Supplier, Service, and Amount all fit
  // comfortably inside a 1280px desktop viewport, with Ref # & Description
  // accessible via the always-visible horizontal scrollbar (`TD-46`).
  static const double _colDate = 118.0;
  static const double _colAccount = 145.0;
  static const double _colSupplier = 175.0;
  static const double _colService = 170.0;
  static const double _colAmount = 122.0;
  static const double _colRef = 115.0;
  static const double _colDesc = 280.0;
  static const double _totalTableWidth =
      _colDate +
      _colAccount +
      _colSupplier +
      _colService +
      _colAmount +
      _colRef +
      _colDesc +
      16.0;

  final ScrollController _hScrollCtrl = ScrollController();
  final ScrollController _vScrollCtrl = ScrollController();
  int? _selectedServiceId;

  @override
  void dispose() {
    _hScrollCtrl.dispose();
    _vScrollCtrl.dispose();
    super.dispose();
  }

  Widget _cell(
    String text,
    double width, {
    TextStyle? style,
    Alignment alignment = Alignment.centerLeft,
    bool showTooltip = false,
  }) {
    final child = Text(
      text,
      style: style,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
    );
    return SizedBox(
      width: width,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8),
        child: Align(
          alignment: alignment,
          child: showTooltip && text.trim().isNotEmpty
              ? Tooltip(message: text, child: child)
              : child,
        ),
      ),
    );
  }

  Widget _sortHeaderCell(
    BuildContext context,
    TransactionSortField field,
    double width, {
    required TextStyle? baseStyle,
    bool alignRight = false,
  }) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    final sortIndex = widget.sortCriteria.indexWhere((c) => c.field == field);
    final active = sortIndex != -1;
    final criterion = active ? widget.sortCriteria[sortIndex] : null;
    final labelStyle = active
        ? baseStyle?.copyWith(color: scheme.primary)
        : baseStyle;

    return SizedBox(
      width: width,
      height: _headerHeight,
      child: InkWell(
        key: ValueKey('tax_${widget.sectionKeyPrefix}_sort_col_${field.name}'),
        onTap: () => widget.onSortFieldTap(field),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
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
                if (widget.sortCriteria.length > 1)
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

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final section = widget.section;
    final headerBg = scheme.surfaceContainerHighest.withValues(alpha: 0.45);
    final rowBorderColor = scheme.outlineVariant.withValues(alpha: 0.35);
    final headerStyle = textTheme.labelLarge?.copyWith(
      fontWeight: FontWeight.w700,
    );

    final selectedSummary = _selectedServiceId == null
        ? null
        : section.serviceSummaries
              .where((s) => s.serviceId == _selectedServiceId)
              .firstOrNull;
    final effectiveSelectedServiceId = selectedSummary?.serviceId;
    final visibleTransactions = effectiveSelectedServiceId == null
        ? section.transactions
        : [
            for (final d in section.transactions)
              if (d.service.id == effectiveSelectedServiceId) d,
          ];

    final bodyHeight = math.min(
      visibleTransactions.length * _rowHeight,
      _maxBodyHeight,
    );
    final tableBoxHeight =
        _headerHeight + 1.0 + bodyHeight + _hScrollbarReserve;

    final displayedAmount = selectedSummary?.totalAmount ?? section.totalAmount;
    final amountText = selectedSummary != null
        ? l10n.incExpTaxFilteredTotal(
            AuFormatters.formatAud(selectedSummary.totalAmount),
            AuFormatters.formatAud(section.totalAmount),
          )
        : AuFormatters.formatAud(section.totalAmount);

    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(widget.title, style: textTheme.titleLarge),
                ),
                Text(
                  amountText,
                  key: Key('tax_${widget.sectionKeyPrefix}_header_total'),
                  style: textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: displayedAmount >= 0
                        ? scheme.primary
                        : scheme.error,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            if (section.transactions.isEmpty)
              Text(l10n.incExpTaxNoItems)
            else ...[
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final s in section.serviceSummaries)
                    FilterChip(
                      key: ValueKey(
                        'tax_${widget.sectionKeyPrefix}_service_${s.serviceId}',
                      ),
                      selected: effectiveSelectedServiceId == s.serviceId,
                      onSelected: (selected) {
                        setState(() {
                          _selectedServiceId = selected ? s.serviceId : null;
                        });
                      },
                      label: Text(
                        '${s.serviceName} (${l10n.incExpTaxServiceCount(s.transactionCount)}): '
                        '${AuFormatters.formatAud(s.totalAmount)}',
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 12),
              DecoratedBox(
                decoration: BoxDecoration(
                  border: Border.all(
                    color: scheme.outlineVariant.withValues(alpha: 0.6),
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
                          _totalTableWidth,
                          constraints.maxWidth,
                        );
                        return Scrollbar(
                          key: Key(
                            'tax_${widget.sectionKeyPrefix}_h_scrollbar',
                          ),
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
                              key: Key(
                                'tax_${widget.sectionKeyPrefix}_h_scroll',
                              ),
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
                                      padding: const EdgeInsets.only(right: 16),
                                      child: Row(
                                        children: [
                                          _sortHeaderCell(
                                            context,
                                            TransactionSortField.dateApplied,
                                            _colDate,
                                            baseStyle: headerStyle,
                                          ),
                                          _sortHeaderCell(
                                            context,
                                            TransactionSortField.account,
                                            _colAccount,
                                            baseStyle: headerStyle,
                                          ),
                                          _sortHeaderCell(
                                            context,
                                            TransactionSortField.supplier,
                                            _colSupplier,
                                            baseStyle: headerStyle,
                                          ),
                                          _sortHeaderCell(
                                            context,
                                            TransactionSortField.service,
                                            _colService,
                                            baseStyle: headerStyle,
                                          ),
                                          _sortHeaderCell(
                                            context,
                                            TransactionSortField.amount,
                                            _colAmount,
                                            baseStyle: headerStyle,
                                            alignRight: true,
                                          ),
                                          _sortHeaderCell(
                                            context,
                                            TransactionSortField
                                                .referenceNumber,
                                            _colRef,
                                            baseStyle: headerStyle,
                                          ),
                                          _sortHeaderCell(
                                            context,
                                            TransactionSortField.description,
                                            _colDesc,
                                            baseStyle: headerStyle,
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
                                          controller: _vScrollCtrl,
                                          primary: false,
                                          addSemanticIndexes: false,
                                          itemExtent: _rowHeight,
                                          itemCount: visibleTransactions.length,
                                          itemBuilder: (context, index) {
                                            final d =
                                                visibleTransactions[index];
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
                                                  _cell(
                                                    AuFormatters.formatDate(
                                                      d.dateApplied,
                                                    ),
                                                    _colDate,
                                                  ),
                                                  _cell(
                                                    d.account.accountName,
                                                    _colAccount,
                                                  ),
                                                  _cell(
                                                    d.supplier.name,
                                                    _colSupplier,
                                                    showTooltip: true,
                                                  ),
                                                  _cell(
                                                    d.service.name,
                                                    _colService,
                                                  ),
                                                  _cell(
                                                    AuFormatters.formatAud(
                                                      d.transaction.amount,
                                                    ),
                                                    _colAmount,
                                                    alignment:
                                                        Alignment.centerRight,
                                                    style: TextStyle(
                                                      fontWeight:
                                                          FontWeight.w700,
                                                      color:
                                                          d
                                                                  .transaction
                                                                  .amount >=
                                                              0
                                                          ? scheme.primary
                                                          : scheme.error,
                                                    ),
                                                  ),
                                                  _cell(
                                                    d
                                                            .transaction
                                                            .referenceNumber ??
                                                        '',
                                                    _colRef,
                                                  ),
                                                  _cell(
                                                    d.transaction.description ??
                                                        '',
                                                    _colDesc,
                                                    showTooltip: true,
                                                  ),
                                                ],
                                              ),
                                            );
                                          },
                                        ),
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
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
