import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/database/app_database.dart';
import '../../../../core/formatting/au_formatters.dart';
import '../../../../core/time/clock_provider.dart';
import '../../../../core/widgets/au_date_picker_field.dart';
import '../../../../l10n/generated/app_localizations.dart';
import '../../application/superannuation_providers.dart';
import '../../domain/superannuation_calculator.dart';
import '../../domain/superannuation_models.dart';

/// Add or Edit dialog for a periodic Superannuation Statement with live
/// Closing Balance, Return % Before/After Costs preview, Withdrawal Benefit
/// reconciliation warning, optional contribution breakdown, and insurance
/// cover fields (`FR-SUP-02`).
class SuperStatementDialog extends ConsumerStatefulWidget {
  const SuperStatementDialog({
    super.key,
    required this.accountId,
    this.existing,
    this.suggestedOpeningBalance,
    this.existingStatementDates = const <DateTime>{},
  });

  final int accountId;
  final SuperStatementRow? existing;
  final double? suggestedOpeningBalance;

  /// Existing statement dates on this account (used for non-blocking duplicate
  /// date warnings, `TD-72`).
  final Set<DateTime> existingStatementDates;

  @override
  ConsumerState<SuperStatementDialog> createState() =>
      _SuperStatementDialogState();
}

class _SuperStatementDialogState extends ConsumerState<SuperStatementDialog> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _dateCtrl;
  late final TextEditingController _salaryCtrl;
  late final TextEditingController _openingCtrl;
  late final TextEditingController _paymentsInCtrl;
  late final TextEditingController _sgCtrl;
  late final TextEditingController _salSacCtrl;
  late final TextEditingController _persConcCtrl;
  late final TextEditingController _persNonConcCtrl;
  late final TextEditingController _downsizerCtrl;
  late final TextEditingController _govCoCtrl;
  late final TextEditingController _paymentsOutCtrl;
  late final TextEditingController _insuranceCtrl;
  late final TextEditingController _fixedCostsCtrl;
  late final TextEditingController _netTaxCtrl;
  late final TextEditingController _earningsCtrl;
  late final TextEditingController _withdrawalCtrl;
  late final TextEditingController _deathBenCtrl;
  late final TextEditingController _tpdBenCtrl;
  late final TextEditingController _deathInsCtrl;
  late final TextEditingController _tpdInsCtrl;
  late final TextEditingController _ipBenCtrl;
  late final TextEditingController _ipNotesCtrl;
  late final TextEditingController _notesCtrl;

  List<TextEditingController> get _previewControllers => [
        _dateCtrl,
        _openingCtrl,
        _paymentsInCtrl,
        _sgCtrl,
        _salSacCtrl,
        _persConcCtrl,
        _persNonConcCtrl,
        _downsizerCtrl,
        _govCoCtrl,
        _paymentsOutCtrl,
        _insuranceCtrl,
        _fixedCostsCtrl,
        _netTaxCtrl,
        _earningsCtrl,
        _withdrawalCtrl,
      ];

  @override
  void initState() {
    super.initState();
    final ex = widget.existing;
    final now = ref.read(clockProvider)();

    String fmt(double? v, {bool blankIfZero = false}) {
      if (v == null || (blankIfZero && v == 0)) return '';
      return v.toStringAsFixed(2);
    }

    _dateCtrl = TextEditingController(
      text: AuFormatters.formatDate(ex?.statementDate ?? now),
    );
    _salaryCtrl = TextEditingController(text: fmt(ex?.salaryAmount));
    _openingCtrl = TextEditingController(
      text: ex != null
          ? fmt(ex.openingBalance)
          : fmt(widget.suggestedOpeningBalance),
    );
    _paymentsInCtrl = TextEditingController(
      text: ex != null ? fmt(ex.paymentsIn) : '',
    );
    _sgCtrl = TextEditingController(text: fmt(ex?.employerSgIn));
    _salSacCtrl = TextEditingController(text: fmt(ex?.salarySacrificeIn));
    _persConcCtrl =
        TextEditingController(text: fmt(ex?.personalConcessionalIn));
    _persNonConcCtrl =
        TextEditingController(text: fmt(ex?.personalNonConcessionalIn));
    _downsizerCtrl = TextEditingController(text: fmt(ex?.downsizerIn));
    _govCoCtrl = TextEditingController(text: fmt(ex?.govCoContributionIn));
    _paymentsOutCtrl = TextEditingController(
      text: ex != null ? fmt(ex.paymentsOut, blankIfZero: true) : '',
    );
    _insuranceCtrl = TextEditingController(
      text: ex != null ? fmt(ex.insurancePremiums, blankIfZero: true) : '',
    );
    _fixedCostsCtrl = TextEditingController(
      text: ex != null ? fmt(ex.fixedCosts, blankIfZero: true) : '',
    );
    _netTaxCtrl = TextEditingController(
      text: ex != null ? fmt(ex.netTax, blankIfZero: true) : '',
    );
    _earningsCtrl = TextEditingController(
      text: ex != null ? fmt(ex.investmentEarnings) : '',
    );
    _withdrawalCtrl = TextEditingController(text: fmt(ex?.withdrawalBenefit));
    _deathBenCtrl = TextEditingController(text: fmt(ex?.deathBenefit));
    _tpdBenCtrl = TextEditingController(text: fmt(ex?.tpdBenefit));
    _deathInsCtrl = TextEditingController(text: fmt(ex?.deathInsuredAmount));
    _tpdInsCtrl = TextEditingController(text: fmt(ex?.tpdInsuredAmount));
    _ipBenCtrl = TextEditingController(text: fmt(ex?.incomeProtectionBenefit));
    _ipNotesCtrl = TextEditingController(text: ex?.incomeProtectionNotes ?? '');
    _notesCtrl = TextEditingController(text: ex?.notes ?? '');

    for (final c in _previewControllers) {
      c.addListener(_onPreviewChanged);
    }
  }

  void _onPreviewChanged() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    for (final c in _previewControllers) {
      c.removeListener(_onPreviewChanged);
    }
    _dateCtrl.dispose();
    _salaryCtrl.dispose();
    _openingCtrl.dispose();
    _paymentsInCtrl.dispose();
    _sgCtrl.dispose();
    _salSacCtrl.dispose();
    _persConcCtrl.dispose();
    _persNonConcCtrl.dispose();
    _downsizerCtrl.dispose();
    _govCoCtrl.dispose();
    _paymentsOutCtrl.dispose();
    _insuranceCtrl.dispose();
    _fixedCostsCtrl.dispose();
    _netTaxCtrl.dispose();
    _earningsCtrl.dispose();
    _withdrawalCtrl.dispose();
    _deathBenCtrl.dispose();
    _tpdBenCtrl.dispose();
    _deathInsCtrl.dispose();
    _tpdInsCtrl.dispose();
    _ipBenCtrl.dispose();
    _ipNotesCtrl.dispose();
    _notesCtrl.dispose();
    super.dispose();
  }

  double _parseOrZero(TextEditingController c) {
    final t = c.text.trim();
    if (t.isEmpty) return 0.0;
    return double.tryParse(t) ?? 0.0;
  }

  double? _parseOpt(TextEditingController c) {
    final t = c.text.trim();
    if (t.isEmpty) return null;
    final parsed = double.tryParse(t);
    return parsed == null ? null : SuperannuationCalculator.roundCents(parsed);
  }

  Widget _numField({
    Key? fieldKey,
    required TextEditingController controller,
    required String label,
    required AppLocalizations l10n,
    bool allowNegative = false,
    bool requiredField = false,
  }) {
    return SizedBox(
      width: 225,
      child: TextFormField(
        key: fieldKey,
        controller: controller,
        keyboardType: TextInputType.numberWithOptions(
          signed: allowNegative,
          decimal: true,
        ),
        decoration: InputDecoration(labelText: label, isDense: true),
        validator: (raw) {
          final t = raw?.trim() ?? '';
          if (t.isEmpty) {
            return requiredField ? l10n.settingsValidationRequired : null;
          }
          final p = double.tryParse(t);
          if (p == null) return l10n.elecValidationInvalidNumber;
          if (!allowNegative && p < 0) return l10n.elecValidationNonNegative;
          return null;
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;

    final opening = SuperannuationCalculator.roundCents(
      _parseOrZero(_openingCtrl),
    );
    final pIn = SuperannuationCalculator.roundCents(
      _parseOrZero(_paymentsInCtrl),
    );
    final pOut = SuperannuationCalculator.normaliseOutflow(
      _parseOrZero(_paymentsOutCtrl),
    );
    final ins = SuperannuationCalculator.normaliseOutflow(
      _parseOrZero(_insuranceCtrl),
    );
    final fixed = SuperannuationCalculator.normaliseOutflow(
      _parseOrZero(_fixedCostsCtrl),
    );
    final tax = SuperannuationCalculator.roundCents(_parseOrZero(_netTaxCtrl));
    final earn = SuperannuationCalculator.roundCents(
      _parseOrZero(_earningsCtrl),
    );
    final computedClosing = SuperannuationCalculator.computeClosingBalance(
      openingBalance: opening,
      paymentsIn: pIn,
      paymentsOut: pOut,
      insurancePremiums: ins,
      fixedCosts: fixed,
      netTax: tax,
      investmentEarnings: earn,
    );
    final retBefore = SuperannuationCalculator.computeReturnBeforeCostsPct(
      openingBalance: opening,
      investmentEarnings: earn,
    );
    final retAfter = SuperannuationCalculator.computeReturnAfterCostsPct(
      openingBalance: opening,
      insurancePremiums: ins,
      fixedCosts: fixed,
      netTax: tax,
      investmentEarnings: earn,
    );
    final reportedWithdrawal = _parseOpt(_withdrawalCtrl);
    final variance = reportedWithdrawal == null
        ? 0.0
        : SuperannuationCalculator.roundCents(
            computedClosing - reportedWithdrawal,
          );

    final parsedDate = AuFormatters.tryParseDate(_dateCtrl.text);
    final existingDay = widget.existing == null
        ? null
        : DateTime(
            widget.existing!.statementDate.year,
            widget.existing!.statementDate.month,
            widget.existing!.statementDate.day,
          );
    final isDuplicateDate = parsedDate != null &&
        (existingDay == null ||
            DateTime(parsedDate.year, parsedDate.month, parsedDate.day) !=
                existingDay) &&
        widget.existingStatementDates.any(
          (d) =>
              d.year == parsedDate.year &&
              d.month == parsedDate.month &&
              d.day == parsedDate.day,
        );

    final breakdownVals = [
      _parseOpt(_sgCtrl),
      _parseOpt(_salSacCtrl),
      _parseOpt(_persConcCtrl),
      _parseOpt(_persNonConcCtrl),
      _parseOpt(_downsizerCtrl),
      _parseOpt(_govCoCtrl),
    ];
    final hasBreakdown = breakdownVals.any((v) => v != null && v > 0);
    final breakdownSum = SuperannuationCalculator.roundCents(
      breakdownVals.fold<double>(0.0, (sum, v) => sum + (v ?? 0.0)),
    );
    final breakdownDiffers =
        hasBreakdown && (breakdownSum - pIn).abs() > 0.01;

    return AlertDialog(
      title: Text(
        widget.existing == null
            ? l10n.superAddStatement
            : l10n.superEditStatement,
      ),
      content: SizedBox(
        width: 540,
        child: SingleChildScrollView(
          primary: false,
          padding: const EdgeInsets.only(top: 8),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.superSectionCoreBalances,
                  style: Theme.of(context).textTheme.titleSmall,
                ),
                const SizedBox(height: 2),
                Text(
                  l10n.superOutflowHelper,
                  style: Theme.of(context)
                      .textTheme
                      .bodySmall
                      ?.copyWith(color: scheme.onSurfaceVariant),
                ),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 12,
                  runSpacing: 10,
                  children: [
                    SizedBox(
                      width: 225,
                      child: AuDatePickerField(
                        fieldKey: const Key('super_stmt_date_field'),
                        controller: _dateCtrl,
                        labelText: l10n.superStatementDateField,
                        isDense: true,
                        validator: (v) =>
                            AuFormatters.tryParseDate(v ?? '') == null
                                ? l10n.settingsValidationInvalidDate
                                : null,
                      ),
                    ),
                    _numField(
                      fieldKey: const Key('super_stmt_salary_field'),
                      controller: _salaryCtrl,
                      label: l10n.superFieldSalary,
                      l10n: l10n,
                    ),
                    _numField(
                      fieldKey: const Key('super_stmt_opening_field'),
                      controller: _openingCtrl,
                      label: l10n.superFieldOpening,
                      l10n: l10n,
                      requiredField: true,
                    ),
                    _numField(
                      fieldKey: const Key('super_stmt_in_field'),
                      controller: _paymentsInCtrl,
                      label: l10n.superFieldPaymentsIn,
                      l10n: l10n,
                    ),
                    _numField(
                      fieldKey: const Key('super_stmt_out_field'),
                      controller: _paymentsOutCtrl,
                      label: l10n.superFieldPaymentsOut,
                      l10n: l10n,
                      allowNegative: true,
                    ),
                    _numField(
                      fieldKey: const Key('super_stmt_ins_field'),
                      controller: _insuranceCtrl,
                      label: l10n.superFieldInsurance,
                      l10n: l10n,
                      allowNegative: true,
                    ),
                    _numField(
                      fieldKey: const Key('super_stmt_fixed_field'),
                      controller: _fixedCostsCtrl,
                      label: l10n.superFieldFixedCosts,
                      l10n: l10n,
                      allowNegative: true,
                    ),
                    _numField(
                      fieldKey: const Key('super_stmt_tax_field'),
                      controller: _netTaxCtrl,
                      label: l10n.superFieldNetTax,
                      l10n: l10n,
                      allowNegative: true,
                    ),
                    _numField(
                      fieldKey: const Key('super_stmt_earnings_field'),
                      controller: _earningsCtrl,
                      label: l10n.superFieldEarnings,
                      l10n: l10n,
                      allowNegative: true,
                    ),
                    _numField(
                      fieldKey: const Key('super_stmt_withdrawal_field'),
                      controller: _withdrawalCtrl,
                      label: l10n.superFieldWithdrawal,
                      l10n: l10n,
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Container(
                  key: const Key('super_stmt_live_preview'),
                  width: double.infinity,
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: scheme.surfaceContainerHighest.withValues(
                      alpha: 0.45,
                    ),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    l10n.superLiveClosingPreview(
                      AuFormatters.formatAud(computedClosing),
                      retBefore == null
                          ? '\u2014'
                          : '${retBefore.toStringAsFixed(2)}%',
                      retAfter == null
                          ? '\u2014'
                          : '${retAfter.toStringAsFixed(2)}%',
                    ),
                    style: Theme.of(context)
                        .textTheme
                        .bodySmall
                        ?.copyWith(fontWeight: FontWeight.w600),
                  ),
                ),
                if (isDuplicateDate) ...[
                  const SizedBox(height: 8),
                  Container(
                    key: const Key('super_stmt_duplicate_date_warning'),
                    width: double.infinity,
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: scheme.tertiaryContainer.withValues(alpha: 0.55),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      l10n.superStmtDuplicateDateWarning(
                        AuFormatters.formatDate(parsedDate),
                      ),
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: scheme.onTertiaryContainer,
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                  ),
                ],
                if (variance.abs() > 0.01) ...[
                  const SizedBox(height: 8),
                  Container(
                    key: const Key('super_stmt_variance_warning'),
                    width: double.infinity,
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: scheme.tertiaryContainer.withValues(alpha: 0.55),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      l10n.superReconciliationWarning(
                        AuFormatters.formatSignedAud(variance),
                      ),
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: scheme.onTertiaryContainer,
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                  ),
                ],
                const SizedBox(height: 10),
                ExpansionTile(
                  tilePadding: EdgeInsets.zero,
                  title: Text(
                    l10n.superSectionContributions,
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Wrap(
                        spacing: 12,
                        runSpacing: 10,
                        children: [
                          _numField(
                            fieldKey: const Key('super_stmt_sg_field'),
                            controller: _sgCtrl,
                            label: l10n.superFieldEmployerSg,
                            l10n: l10n,
                          ),
                          _numField(
                            controller: _salSacCtrl,
                            label: l10n.superFieldSalSac,
                            l10n: l10n,
                          ),
                          _numField(
                            controller: _persConcCtrl,
                            label: l10n.superFieldPersConc,
                            l10n: l10n,
                          ),
                          _numField(
                            controller: _persNonConcCtrl,
                            label: l10n.superFieldPersNonConc,
                            l10n: l10n,
                          ),
                          _numField(
                            controller: _downsizerCtrl,
                            label: l10n.superFieldDownsizer,
                            l10n: l10n,
                          ),
                          _numField(
                            controller: _govCoCtrl,
                            label: l10n.superFieldGovCo,
                            l10n: l10n,
                          ),
                        ],
                      ),
                    ),
                    if (breakdownDiffers)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: Container(
                          key: const Key('super_stmt_breakdown_banner'),
                          width: double.infinity,
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: scheme.secondaryContainer.withValues(
                              alpha: 0.45,
                            ),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Wrap(
                            spacing: 10,
                            runSpacing: 6,
                            crossAxisAlignment: WrapCrossAlignment.center,
                            children: [
                              Text(
                                l10n.superStmtBreakdownMismatch(
                                  AuFormatters.formatAud(breakdownSum),
                                  AuFormatters.formatAud(pIn),
                                ),
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                              TextButton(
                                key: const Key(
                                  'super_stmt_apply_breakdown_button',
                                ),
                                onPressed: () {
                                  _paymentsInCtrl.text =
                                      breakdownSum.toStringAsFixed(2);
                                },
                                child: Text(
                                  l10n.superStmtApplyBreakdown(
                                    AuFormatters.formatAud(breakdownSum),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                  ],
                ),
                ExpansionTile(
                  tilePadding: EdgeInsets.zero,
                  title: Text(
                    l10n.superSectionInsurance,
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Wrap(
                            spacing: 12,
                            runSpacing: 10,
                            children: [
                              _numField(
                                controller: _deathBenCtrl,
                                label: l10n.superFieldDeathBenefit,
                                l10n: l10n,
                              ),
                              _numField(
                                controller: _tpdBenCtrl,
                                label: l10n.superFieldTpdBenefit,
                                l10n: l10n,
                              ),
                              _numField(
                                controller: _deathInsCtrl,
                                label: l10n.superFieldDeathInsured,
                                l10n: l10n,
                              ),
                              _numField(
                                controller: _tpdInsCtrl,
                                label: l10n.superFieldTpdInsured,
                                l10n: l10n,
                              ),
                              _numField(
                                controller: _ipBenCtrl,
                                label: l10n.superFieldIncomeProtection,
                                l10n: l10n,
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          TextFormField(
                            controller: _ipNotesCtrl,
                            decoration: InputDecoration(
                              labelText: l10n.superFieldIpNotes,
                              isDense: true,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                TextFormField(
                  controller: _notesCtrl,
                  decoration: InputDecoration(
                    labelText: l10n.superFieldNotes,
                    isDense: true,
                  ),
                  maxLines: 2,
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
          key: const Key('super_stmt_save_button'),
          onPressed: () async {
            if (!(_formKey.currentState?.validate() ?? false)) return;
            final date = AuFormatters.tryParseDate(_dateCtrl.text)!;
            await ref.read(superannuationDaoProvider).saveStatement(
                  SuperStatementInput(
                    accountId: widget.accountId,
                    statementDate: date,
                    salaryAmount: _parseOpt(_salaryCtrl),
                    openingBalance: opening,
                    paymentsIn: pIn,
                    employerSgIn: _parseOpt(_sgCtrl),
                    salarySacrificeIn: _parseOpt(_salSacCtrl),
                    personalConcessionalIn: _parseOpt(_persConcCtrl),
                    personalNonConcessionalIn: _parseOpt(_persNonConcCtrl),
                    downsizerIn: _parseOpt(_downsizerCtrl),
                    govCoContributionIn: _parseOpt(_govCoCtrl),
                    paymentsOut: pOut,
                    insurancePremiums: ins,
                    fixedCosts: fixed,
                    netTax: tax,
                    investmentEarnings: earn,
                    withdrawalBenefit: _parseOpt(_withdrawalCtrl),
                    deathBenefit: _parseOpt(_deathBenCtrl),
                    tpdBenefit: _parseOpt(_tpdBenCtrl),
                    deathInsuredAmount: _parseOpt(_deathInsCtrl),
                    tpdInsuredAmount: _parseOpt(_tpdInsCtrl),
                    incomeProtectionBenefit: _parseOpt(_ipBenCtrl),
                    incomeProtectionNotes: _ipNotesCtrl.text,
                    notes: _notesCtrl.text,
                  ),
                  id: widget.existing?.id,
                  now: ref.read(clockProvider)(),
                );
            if (context.mounted) Navigator.of(context).pop(true);
          },
          child: Text(l10n.commonSave),
        ),
      ],
    );
  }
}
