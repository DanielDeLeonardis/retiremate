import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/database/app_database.dart';
import '../../../../core/formatting/au_formatters.dart';
import '../../../../core/time/clock_provider.dart';
import '../../../../core/widgets/au_date_picker_field.dart';
import '../../../../l10n/generated/app_localizations.dart';
import '../../application/electricity_providers.dart';
import '../../domain/electricity_calculator.dart';

/// Add or Edit dialog for an Electricity Bill featuring `en_AU` calendar date
/// pickers, live derived totals, and an automatic Cross-30 June pro-rata split
/// preview (`FR-ELC-01`).
class ElectricityBillDialog extends ConsumerStatefulWidget {
  const ElectricityBillDialog({super.key, this.existing});

  final ElectricityBillRow? existing;

  @override
  ConsumerState<ElectricityBillDialog> createState() =>
      _ElectricityBillDialogState();
}

class _ElectricityBillDialogState extends ConsumerState<ElectricityBillDialog> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _startCtrl;
  late final TextEditingController _endCtrl;
  late final TextEditingController _retailerCtrl;
  late final TextEditingController _planCtrl;
  late final TextEditingController _peakCtrl;
  late final TextEditingController _offPeakCtrl;
  late final TextEditingController _shoulderCtrl;
  late final TextEditingController _supplyCtrl;
  late final TextEditingController _solarCtrl;
  late final TextEditingController _reliefCtrl;
  late final TextEditingController _nonBillableCtrl;
  late final TextEditingController _reversedCtrl;
  late final TextEditingController _peakKwhCtrl;
  late final TextEditingController _offPeakKwhCtrl;
  late final TextEditingController _shoulderKwhCtrl;
  late final TextEditingController _solarKwhCtrl;
  late final TextEditingController _notesCtrl;

  List<TextEditingController> get _previewControllers => [
        _startCtrl,
        _endCtrl,
        _peakCtrl,
        _offPeakCtrl,
        _shoulderCtrl,
        _supplyCtrl,
        _solarCtrl,
        _reliefCtrl,
        _nonBillableCtrl,
        _reversedCtrl,
      ];

  @override
  void initState() {
    super.initState();
    final ex = widget.existing;
    final now = ref.read(clockProvider)();
    final defaultStart = DateTime(now.year, now.month - 3, 1);

    String fmtMoney(double? v, {bool blankIfZero = false}) {
      if (v == null || (blankIfZero && v == 0)) return '';
      return v.toStringAsFixed(2);
    }

    String fmtOpt(double? v) => v == null ? '' : v.toStringAsFixed(1);

    _startCtrl = TextEditingController(
      text: AuFormatters.formatDate(ex?.startDate ?? defaultStart),
    );
    _endCtrl = TextEditingController(
      text: AuFormatters.formatDate(ex?.endDate ?? now),
    );
    _retailerCtrl = TextEditingController(text: ex?.retailer ?? '');
    _planCtrl = TextEditingController(text: ex?.planName ?? '');
    _peakCtrl = TextEditingController(
      text: ex != null ? fmtMoney(ex.peakAmount) : '',
    );
    _offPeakCtrl = TextEditingController(
      text: ex != null ? fmtMoney(ex.offPeakAmount) : '',
    );
    _shoulderCtrl = TextEditingController(
      text: ex != null ? fmtMoney(ex.shoulderAmount, blankIfZero: true) : '',
    );
    _supplyCtrl = TextEditingController(
      text: ex != null ? fmtMoney(ex.dailySupplyAmount) : '',
    );
    _solarCtrl = TextEditingController(
      text: ex != null ? fmtMoney(ex.solarExportAmount, blankIfZero: true) : '',
    );
    _reliefCtrl = TextEditingController(
      text: ex != null ? fmtMoney(ex.billReliefAmount, blankIfZero: true) : '',
    );
    _nonBillableCtrl = TextEditingController(
      text: ex != null
          ? fmtMoney(ex.creditNonBillableAmount, blankIfZero: true)
          : '',
    );
    _reversedCtrl = TextEditingController(
      text: ex != null
          ? fmtMoney(ex.reversedChargeAmount, blankIfZero: true)
          : '',
    );
    _peakKwhCtrl = TextEditingController(text: fmtOpt(ex?.peakKwh));
    _offPeakKwhCtrl = TextEditingController(text: fmtOpt(ex?.offPeakKwh));
    _shoulderKwhCtrl = TextEditingController(text: fmtOpt(ex?.shoulderKwh));
    _solarKwhCtrl = TextEditingController(text: fmtOpt(ex?.solarExportKwh));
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
    _startCtrl.dispose();
    _endCtrl.dispose();
    _retailerCtrl.dispose();
    _planCtrl.dispose();
    _peakCtrl.dispose();
    _offPeakCtrl.dispose();
    _shoulderCtrl.dispose();
    _supplyCtrl.dispose();
    _solarCtrl.dispose();
    _reliefCtrl.dispose();
    _nonBillableCtrl.dispose();
    _reversedCtrl.dispose();
    _peakKwhCtrl.dispose();
    _offPeakKwhCtrl.dispose();
    _shoulderKwhCtrl.dispose();
    _solarKwhCtrl.dispose();
    _notesCtrl.dispose();
    super.dispose();
  }

  double _parseOrZero(TextEditingController ctrl) {
    final trimmed = ctrl.text.trim();
    if (trimmed.isEmpty) return 0.0;
    return double.tryParse(trimmed) ?? 0.0;
  }

  double? _parseOpt(TextEditingController ctrl) {
    final trimmed = ctrl.text.trim();
    if (trimmed.isEmpty) return null;
    return double.tryParse(trimmed);
  }

  ElectricityBillInput? _buildInputOrNull() {
    final start = AuFormatters.tryParseDate(_startCtrl.text);
    final end = AuFormatters.tryParseDate(_endCtrl.text);
    if (start == null || end == null || end.isBefore(start)) {
      return null;
    }
    return ElectricityBillInput(
      startDate: start,
      endDate: end,
      retailer: _retailerCtrl.text,
      planName: _planCtrl.text,
      peakAmount: ElectricityCalculator.roundCents(_parseOrZero(_peakCtrl)),
      offPeakAmount: ElectricityCalculator.roundCents(
        _parseOrZero(_offPeakCtrl),
      ),
      shoulderAmount: ElectricityCalculator.roundCents(
        _parseOrZero(_shoulderCtrl),
      ),
      dailySupplyAmount: ElectricityCalculator.roundCents(
        _parseOrZero(_supplyCtrl),
      ),
      solarExportAmount: ElectricityCalculator.normaliseCreditAmount(
        _parseOrZero(_solarCtrl),
      ),
      billReliefAmount: ElectricityCalculator.normaliseCreditAmount(
        _parseOrZero(_reliefCtrl),
      ),
      creditNonBillableAmount: ElectricityCalculator.normaliseCreditAmount(
        _parseOrZero(_nonBillableCtrl),
      ),
      reversedChargeAmount: ElectricityCalculator.normaliseCreditAmount(
        _parseOrZero(_reversedCtrl),
      ),
      peakKwh: _parseOpt(_peakKwhCtrl),
      offPeakKwh: _parseOpt(_offPeakKwhCtrl),
      shoulderKwh: _parseOpt(_shoulderKwhCtrl),
      solarExportKwh: _parseOpt(_solarKwhCtrl),
      notes: _notesCtrl.text,
    );
  }

  String? _optionalNumValidator(
    String? raw,
    AppLocalizations l10n, {
    bool allowNegative = true,
  }) {
    if (raw == null || raw.trim().isEmpty) return null;
    final parsed = double.tryParse(raw.trim());
    if (parsed == null) {
      return l10n.elecValidationInvalidNumber;
    }
    if (!allowNegative && parsed < 0) {
      return l10n.elecValidationNonNegative;
    }
    return null;
  }

  Widget _numField({
    Key? fieldKey,
    required TextEditingController controller,
    required String label,
    required AppLocalizations l10n,
    bool allowNegative = true,
  }) {
    return SizedBox(
      width: 220,
      child: TextFormField(
        key: fieldKey,
        controller: controller,
        keyboardType: TextInputType.numberWithOptions(
          signed: allowNegative,
          decimal: true,
        ),
        decoration: InputDecoration(labelText: label, isDense: true),
        validator: (v) => _optionalNumValidator(
          v,
          l10n,
          allowNegative: allowNegative,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    final now = ref.read(clockProvider)();
    final existingBills = ref
            .watch(electricityBillsWithPeriodsProvider)
            .valueOrNull
            ?.map((b) => b.bill) ??
        const <ElectricityBillRow>[];
    final previewInput = _buildInputOrNull();
    final previewSegments = previewInput == null
        ? const <ElectricityPeriodSegment>[]
        : ElectricityCalculator.splitBillAcrossFinancialYears(previewInput);
    final overlappingBills = previewInput == null
        ? const <ElectricityBillRow>[]
        : ElectricityCalculator.findOverlappingBills(
            startDate: previewInput.startDate,
            endDate: previewInput.endDate,
            existingBills: existingBills,
            excludeBillId: widget.existing?.id,
          );

    return AlertDialog(
      title: Text(
        widget.existing == null ? l10n.elecAddBill : l10n.elecEditBill,
      ),
      content: SizedBox(
        width: 520,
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
                  l10n.elecSectionDatesMeta,
                  style: Theme.of(context).textTheme.titleSmall,
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 12,
                  runSpacing: 10,
                  children: [
                    SizedBox(
                      width: 220,
                      child: AuDatePickerField(
                        fieldKey: const Key('elec_start_date_field'),
                        controller: _startCtrl,
                        labelText: l10n.elecFieldStartDate,
                        initialFallbackDate: now,
                        isDense: true,
                        validator: (v) =>
                            AuFormatters.tryParseDate(v ?? '') == null
                                ? l10n.settingsValidationInvalidDate
                                : null,
                      ),
                    ),
                    SizedBox(
                      width: 220,
                      child: AuDatePickerField(
                        fieldKey: const Key('elec_end_date_field'),
                        controller: _endCtrl,
                        labelText: l10n.elecFieldEndDate,
                        initialFallbackDate: now,
                        isDense: true,
                        validator: (v) {
                          final end = AuFormatters.tryParseDate(v ?? '');
                          if (end == null) {
                            return l10n.settingsValidationInvalidDate;
                          }
                          final start = AuFormatters.tryParseDate(
                            _startCtrl.text,
                          );
                          if (start != null && end.isBefore(start)) {
                            return l10n.elecValidationEndBeforeStart;
                          }
                          return null;
                        },
                      ),
                    ),
                    SizedBox(
                      width: 220,
                      child: TextFormField(
                        key: const Key('elec_retailer_field'),
                        controller: _retailerCtrl,
                        decoration: InputDecoration(
                          labelText: l10n.elecFieldRetailer,
                          isDense: true,
                        ),
                      ),
                    ),
                    SizedBox(
                      width: 220,
                      child: TextFormField(
                        key: const Key('elec_plan_field'),
                        controller: _planCtrl,
                        decoration: InputDecoration(
                          labelText: l10n.elecFieldPlanName,
                          isDense: true,
                        ),
                      ),
                    ),
                  ],
                ),
                if (overlappingBills.isNotEmpty) ...[
                  const SizedBox(height: 10),
                  Container(
                    key: const Key('elec_overlap_warning_banner'),
                    width: double.infinity,
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: scheme.tertiaryContainer.withValues(alpha: 0.55),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: scheme.tertiary.withValues(alpha: 0.5),
                      ),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(
                          Icons.warning_amber_rounded,
                          size: 18,
                          color: scheme.onTertiaryContainer,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                l10n.elecOverlapWarningTitle,
                                style: Theme.of(context)
                                    .textTheme
                                    .labelLarge
                                    ?.copyWith(
                                      color: scheme.onTertiaryContainer,
                                    ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                l10n.elecOverlapWarningBody(
                                  AuFormatters.formatDate(
                                    overlappingBills.first.startDate,
                                  ),
                                  AuFormatters.formatDate(
                                    overlappingBills.first.endDate,
                                  ),
                                ),
                                style: Theme.of(context)
                                    .textTheme
                                    .bodySmall
                                    ?.copyWith(
                                      color: scheme.onTertiaryContainer,
                                    ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
                const SizedBox(height: 14),
                Text(
                  l10n.elecSectionCharges,
                  style: Theme.of(context).textTheme.titleSmall,
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 12,
                  runSpacing: 10,
                  children: [
                    _numField(
                      fieldKey: const Key('elec_peak_field'),
                      controller: _peakCtrl,
                      label: l10n.elecFieldPeak,
                      l10n: l10n,
                      allowNegative: false,
                    ),
                    _numField(
                      fieldKey: const Key('elec_offpeak_field'),
                      controller: _offPeakCtrl,
                      label: l10n.elecFieldOffPeak,
                      l10n: l10n,
                      allowNegative: false,
                    ),
                    _numField(
                      fieldKey: const Key('elec_shoulder_field'),
                      controller: _shoulderCtrl,
                      label: l10n.elecFieldShoulder,
                      l10n: l10n,
                      allowNegative: false,
                    ),
                    _numField(
                      fieldKey: const Key('elec_supply_field'),
                      controller: _supplyCtrl,
                      label: l10n.elecFieldDailySupply,
                      l10n: l10n,
                      allowNegative: false,
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Text(
                  l10n.elecSectionCredits,
                  style: Theme.of(context).textTheme.titleSmall,
                ),
                const SizedBox(height: 2),
                Text(
                  l10n.elecCreditsHelper,
                  style: Theme.of(context)
                      .textTheme
                      .bodySmall
                      ?.copyWith(color: scheme.onSurfaceVariant),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 12,
                  runSpacing: 10,
                  children: [
                    _numField(
                      fieldKey: const Key('elec_solar_field'),
                      controller: _solarCtrl,
                      label: l10n.elecFieldSolarExport,
                      l10n: l10n,
                    ),
                    _numField(
                      fieldKey: const Key('elec_relief_field'),
                      controller: _reliefCtrl,
                      label: l10n.elecFieldBillRelief,
                      l10n: l10n,
                    ),
                    _numField(
                      fieldKey: const Key('elec_non_billable_field'),
                      controller: _nonBillableCtrl,
                      label: l10n.elecFieldCreditNonBillable,
                      l10n: l10n,
                    ),
                    _numField(
                      fieldKey: const Key('elec_reversed_field'),
                      controller: _reversedCtrl,
                      label: l10n.elecFieldReversedCharge,
                      l10n: l10n,
                    ),
                  ],
                ),
                if (previewInput != null) ...[
                  const SizedBox(height: 14),
                  Container(
                    key: const Key('elec_live_preview_box'),
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: scheme.surfaceContainerHighest.withValues(
                        alpha: 0.45,
                      ),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      l10n.elecLiveTotalsSummary(
                        previewInput.days,
                        AuFormatters.formatAud(
                          previewInput.metrics.totalCharges,
                        ),
                        AuFormatters.formatAud(
                          previewInput.metrics.totalChargeAfterSolarExport,
                        ),
                        AuFormatters.formatAud(previewInput.metrics.totalPaid),
                        AuFormatters.formatAud(
                          previewInput.metrics.avgCostPerDay,
                        ),
                      ),
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                  ),
                ],
                if (previewSegments.length > 1) ...[
                  const SizedBox(height: 10),
                  Container(
                    key: const Key('elec_split_preview_card'),
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: scheme.primaryContainer.withValues(alpha: 0.45),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: scheme.primary.withValues(alpha: 0.4),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(
                              Icons.call_split,
                              size: 16,
                              color: scheme.primary,
                            ),
                            const SizedBox(width: 6),
                            Expanded(
                              child: Text(
                                l10n.elecSplitPreviewTitle,
                                style: Theme.of(context)
                                    .textTheme
                                    .labelLarge
                                    ?.copyWith(color: scheme.primary),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(
                          l10n.elecSplitPreviewSubtitle(
                            previewInput!.days,
                            previewSegments.length,
                          ),
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                        const SizedBox(height: 6),
                        for (final seg in previewSegments)
                          Padding(
                            padding: const EdgeInsets.only(top: 2),
                            child: Text(
                              l10n.elecSplitSegmentSummary(
                                l10n.incExpFyLabel(seg.taxYearEnd),
                                AuFormatters.formatDate(seg.startDate),
                                AuFormatters.formatDate(seg.endDate),
                                seg.days,
                                AuFormatters.formatAud(
                                  seg.metrics.totalCharges,
                                ),
                                AuFormatters.formatAud(seg.metrics.totalPaid),
                              ),
                              style: Theme.of(context)
                                  .textTheme
                                  .labelSmall
                                  ?.copyWith(fontWeight: FontWeight.w600),
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
                const SizedBox(height: 14),
                Text(
                  l10n.elecSectionUsageKwh,
                  style: Theme.of(context).textTheme.titleSmall,
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 12,
                  runSpacing: 10,
                  children: [
                    _numField(
                      fieldKey: const Key('elec_peak_kwh_field'),
                      controller: _peakKwhCtrl,
                      label: l10n.elecFieldPeakKwh,
                      l10n: l10n,
                      allowNegative: false,
                    ),
                    _numField(
                      fieldKey: const Key('elec_offpeak_kwh_field'),
                      controller: _offPeakKwhCtrl,
                      label: l10n.elecFieldOffPeakKwh,
                      l10n: l10n,
                      allowNegative: false,
                    ),
                    _numField(
                      fieldKey: const Key('elec_shoulder_kwh_field'),
                      controller: _shoulderKwhCtrl,
                      label: l10n.elecFieldShoulderKwh,
                      l10n: l10n,
                      allowNegative: false,
                    ),
                    _numField(
                      fieldKey: const Key('elec_solar_kwh_field'),
                      controller: _solarKwhCtrl,
                      label: l10n.elecFieldSolarKwh,
                      l10n: l10n,
                      allowNegative: false,
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                TextFormField(
                  key: const Key('elec_notes_field'),
                  controller: _notesCtrl,
                  decoration: InputDecoration(
                    labelText: l10n.elecFieldNotes,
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
          key: const Key('elec_bill_save_button'),
          onPressed: () async {
            if (!(_formKey.currentState?.validate() ?? false)) return;
            final input = _buildInputOrNull();
            if (input == null) return;
            await ref.read(electricityDaoProvider).saveBill(
                  input,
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
