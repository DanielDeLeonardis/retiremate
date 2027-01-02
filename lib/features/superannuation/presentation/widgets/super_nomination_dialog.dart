import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/formatting/au_formatters.dart';
import '../../../../core/time/clock_provider.dart';
import '../../../../core/widgets/au_date_picker_field.dart';
import '../../../../l10n/generated/app_localizations.dart';
import '../../application/superannuation_providers.dart';
import '../../data/superannuation_dao.dart';
import '../../domain/superannuation_calculator.dart';
import '../../domain/superannuation_models.dart';
import 'super_l10n_helpers.dart';

class _BeneficiaryDraft {
  _BeneficiaryDraft({
    required String name,
    required this.relationship,
    required this.isTaxDependant,
    required double pct,
  })  : nameCtrl = TextEditingController(text: name),
        pctCtrl = TextEditingController(
          text: pct == pct.roundToDouble()
              ? pct.round().toString()
              : pct.toStringAsFixed(1),
        );

  final TextEditingController nameCtrl;
  final TextEditingController pctCtrl;
  SuperBeneficiaryRelationship relationship;
  bool isTaxDependant;

  void dispose() {
    nameCtrl.dispose();
    pctCtrl.dispose();
  }
}

/// Dialog for managing an account's Binding / Non-Binding / Reversionary Death
/// Benefit Nomination with automatic 3-year lapsing expiry and 100%
/// beneficiary allocation validation (`FR-SUP-01`).
class SuperNominationDialog extends ConsumerStatefulWidget {
  const SuperNominationDialog({
    super.key,
    required this.accountId,
    this.existing,
  });

  final int accountId;
  final SuperNominationWithBeneficiaries? existing;

  @override
  ConsumerState<SuperNominationDialog> createState() =>
      _SuperNominationDialogState();
}

class _SuperNominationDialogState extends ConsumerState<SuperNominationDialog> {
  final _formKey = GlobalKey<FormState>();
  late SuperNominationType _type;
  late final TextEditingController _effectiveDateCtrl;
  late final TextEditingController _expiryDateCtrl;
  late final TextEditingController _notesCtrl;
  late final List<_BeneficiaryDraft> _beneficiaries;
  String? _totalError;
  DateTime? _lastSyncedEffective;

  @override
  void initState() {
    super.initState();
    final now = ref.read(clockProvider)();
    final ex = widget.existing;
    _type = ex != null
        ? SuperNominationType.fromStorage(ex.nomination.nominationType)
        : SuperNominationType.bindingLapsing;
    final eff = ex?.nomination.effectiveDate ?? now;
    _lastSyncedEffective = eff;
    _effectiveDateCtrl = TextEditingController(
      text: AuFormatters.formatDate(eff),
    )..addListener(_onEffectiveDateChanged);
    final exp = ex?.nomination.expiryDate ??
        (_type.isLapsing
            ? SuperannuationCalculator.defaultLapsingExpiryDate(eff)
            : null);
    _expiryDateCtrl = TextEditingController(
      text: exp != null ? AuFormatters.formatDate(exp) : '',
    );
    _notesCtrl = TextEditingController(text: ex?.nomination.notes ?? '');

    if (ex != null && ex.beneficiaries.isNotEmpty) {
      _beneficiaries = [
        for (final b in ex.beneficiaries)
          _BeneficiaryDraft(
            name: b.beneficiaryName,
            relationship:
                SuperBeneficiaryRelationship.fromStorage(b.relationship),
            isTaxDependant: b.isTaxDependant,
            pct: b.allocationPct,
          ),
      ];
    } else {
      _beneficiaries = [
        _BeneficiaryDraft(
          name: '',
          relationship: SuperBeneficiaryRelationship.spouse,
          isTaxDependant: true,
          pct: 100,
        ),
      ];
    }
  }

  void _onEffectiveDateChanged() {
    if (!_type.isLapsing) return;
    final parsed = AuFormatters.tryParseDate(_effectiveDateCtrl.text);
    if (parsed == null) return;
    final prevExp = _lastSyncedEffective == null
        ? null
        : SuperannuationCalculator.defaultLapsingExpiryDate(
            _lastSyncedEffective!,
          );
    final curExp = AuFormatters.tryParseDate(_expiryDateCtrl.text);
    if (curExp == null || (prevExp != null && curExp == prevExp)) {
      _expiryDateCtrl.text = AuFormatters.formatDate(
        SuperannuationCalculator.defaultLapsingExpiryDate(parsed),
      );
    }
    _lastSyncedEffective = parsed;
  }

  void _syncExpiryThreeYears() {
    final eff = AuFormatters.tryParseDate(_effectiveDateCtrl.text) ??
        ref.read(clockProvider)();
    _lastSyncedEffective = eff;
    setState(() {
      _expiryDateCtrl.text = AuFormatters.formatDate(
        SuperannuationCalculator.defaultLapsingExpiryDate(eff),
      );
    });
  }

  @override
  void dispose() {
    _effectiveDateCtrl.removeListener(_onEffectiveDateChanged);
    _effectiveDateCtrl.dispose();
    _expiryDateCtrl.dispose();
    _notesCtrl.dispose();
    for (final b in _beneficiaries) {
      b.dispose();
    }
    super.dispose();
  }

  double get _totalPct => _beneficiaries.fold<double>(
        0.0,
        (sum, b) => sum + (double.tryParse(b.pctCtrl.text.trim()) ?? 0.0),
      );

  void _onTypeChanged(SuperNominationType next) {
    setState(() {
      _type = next;
      _totalError = null;
      if (next.isLapsing && _expiryDateCtrl.text.trim().isEmpty) {
        final eff = AuFormatters.tryParseDate(_effectiveDateCtrl.text) ??
            ref.read(clockProvider)();
        _expiryDateCtrl.text = AuFormatters.formatDate(
          SuperannuationCalculator.defaultLapsingExpiryDate(eff),
        );
      } else if (!next.isLapsing) {
        _expiryDateCtrl.clear();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    final total = _totalPct;
    final isValidTotal = SuperannuationCalculator.isAllocationTotalValid([
      for (final b in _beneficiaries)
        double.tryParse(b.pctCtrl.text.trim()) ?? 0.0,
    ]);

    return AlertDialog(
      title: Text(l10n.superNomManage),
      content: SizedBox(
        width: 540,
        child: SingleChildScrollView(
          primary: false,
          padding: const EdgeInsets.only(top: 8),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                DropdownButtonFormField<SuperNominationType>(
                  key: const Key('super_nom_type_dropdown'),
                  initialValue: _type,
                  isDense: true,
                  isExpanded: true,
                  decoration: InputDecoration(
                    labelText: l10n.superNomTypeLabel,
                  ),
                  items: [
                    for (final t in SuperNominationType.values)
                      DropdownMenuItem(
                        value: t,
                        child: Text(
                          SuperL10nHelpers.nominationTypeLabel(l10n, t),
                        ),
                      ),
                  ],
                  onChanged: (v) {
                    if (v != null) _onTypeChanged(v);
                  },
                ),
                if (_type.requiresBeneficiaries) ...[
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 12,
                    runSpacing: 10,
                    children: [
                      SizedBox(
                        width: 245,
                        child: AuDatePickerField(
                          fieldKey: const Key('super_nom_effective_field'),
                          controller: _effectiveDateCtrl,
                          labelText: l10n.superNomEffectiveDate,
                          isDense: true,
                          validator: (v) =>
                              AuFormatters.tryParseDate(v ?? '') == null
                                  ? l10n.settingsValidationInvalidDate
                                  : null,
                        ),
                      ),
                      if (_type.isLapsing)
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(
                              width: 190,
                              child: AuDatePickerField(
                                fieldKey: const Key('super_nom_expiry_field'),
                                controller: _expiryDateCtrl,
                                labelText: l10n.superNomExpiryDate,
                                isDense: true,
                                validator: (v) {
                                  final exp = AuFormatters.tryParseDate(
                                    v ?? '',
                                  );
                                  if (exp == null) {
                                    return l10n.settingsValidationInvalidDate;
                                  }
                                  final eff = AuFormatters.tryParseDate(
                                    _effectiveDateCtrl.text,
                                  );
                                  if (eff != null && exp.isBefore(eff)) {
                                    return l10n.superNomExpiryBeforeEffective;
                                  }
                                  return null;
                                },
                              ),
                            ),
                            const SizedBox(width: 4),
                            TextButton(
                              key: const Key('super_nom_sync_3y_button'),
                              onPressed: _syncExpiryThreeYears,
                              child: Text(l10n.superNomSyncThreeYears),
                            ),
                          ],
                        ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Text(
                    l10n.superNomBeneficiariesTitle,
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                  const SizedBox(height: 8),
                  for (var i = 0; i < _beneficiaries.length; i++)
                    Card(
                      margin: const EdgeInsets.only(bottom: 10),
                      color: scheme.surfaceContainerLow,
                      child: Padding(
                        padding: const EdgeInsets.all(10),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  flex: 3,
                                  child: TextFormField(
                                    key: ValueKey('super_ben_name_$i'),
                                    controller: _beneficiaries[i].nameCtrl,
                                    decoration: InputDecoration(
                                      labelText: l10n.superNomBeneficiaryName,
                                      isDense: true,
                                    ),
                                    validator: (v) =>
                                        (v == null || v.trim().isEmpty)
                                            ? l10n.settingsValidationRequired
                                            : null,
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  flex: 2,
                                  child: TextFormField(
                                    key: ValueKey('super_ben_pct_$i'),
                                    controller: _beneficiaries[i].pctCtrl,
                                    keyboardType:
                                        const TextInputType.numberWithOptions(
                                      decimal: true,
                                    ),
                                    decoration: InputDecoration(
                                      labelText: l10n.superStrategyPctLabel,
                                      isDense: true,
                                    ),
                                    onChanged: (_) =>
                                        setState(() => _totalError = null),
                                    validator: (v) {
                                      final p = double.tryParse(v?.trim() ?? '');
                                      if (p == null || p <= 0 || p > 100) {
                                        return l10n.elecValidationInvalidNumber;
                                      }
                                      return null;
                                    },
                                  ),
                                ),
                                if (_beneficiaries.length > 1)
                                  IconButton(
                                    tooltip: l10n.commonDelete,
                                    icon: const Icon(
                                      Icons.remove_circle_outline,
                                    ),
                                    onPressed: () {
                                      setState(() {
                                        _beneficiaries.removeAt(i).dispose();
                                        _totalError = null;
                                      });
                                    },
                                  ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Wrap(
                              spacing: 12,
                              runSpacing: 6,
                              crossAxisAlignment: WrapCrossAlignment.center,
                              children: [
                                SizedBox(
                                  width: 240,
                                  child: DropdownButtonFormField<
                                      SuperBeneficiaryRelationship>(
                                    initialValue:
                                        _beneficiaries[i].relationship,
                                    isDense: true,
                                    isExpanded: true,
                                    decoration: InputDecoration(
                                      labelText: l10n.superNomRelationship,
                                    ),
                                    items: [
                                      for (final r
                                          in SuperBeneficiaryRelationship.values)
                                        DropdownMenuItem(
                                          value: r,
                                          child: Text(
                                            SuperL10nHelpers.relationshipLabel(
                                              l10n,
                                              r,
                                            ),
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ),
                                    ],
                                    onChanged: (v) {
                                      if (v != null) {
                                        setState(() {
                                          _beneficiaries[i].relationship = v;
                                        });
                                      }
                                    },
                                  ),
                                ),
                                FilterChip(
                                  label: Text(l10n.superNomTaxDependant),
                                  selected: _beneficiaries[i].isTaxDependant,
                                  onSelected: (v) => setState(
                                    () => _beneficiaries[i].isTaxDependant = v,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: TextButton.icon(
                      key: const Key('super_nom_add_beneficiary'),
                      onPressed: () {
                        setState(() {
                          final rem = (100.0 - _totalPct).clamp(0.0, 100.0);
                          _beneficiaries.add(
                            _BeneficiaryDraft(
                              name: '',
                              relationship: SuperBeneficiaryRelationship.child,
                              isTaxDependant: false,
                              pct: rem,
                            ),
                          );
                        });
                      },
                      icon: const Icon(Icons.person_add_outlined, size: 18),
                      label: Text(l10n.superNomAddBeneficiary),
                    ),
                  ),
                  Text(
                    l10n.superStrategyTotalLabel(total.toStringAsFixed(1)),
                    key: const Key('super_nom_total_text'),
                    style: Theme.of(context).textTheme.labelLarge?.copyWith(
                          color: isValidTotal ? scheme.primary : scheme.error,
                        ),
                  ),
                  if (_totalError != null) ...[
                    const SizedBox(height: 4),
                    Text(
                      _totalError!,
                      style: Theme.of(context)
                          .textTheme
                          .bodySmall
                          ?.copyWith(color: scheme.error),
                    ),
                  ],
                ],
                const SizedBox(height: 10),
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
          key: const Key('super_nom_save_button'),
          onPressed: () async {
            if (!(_formKey.currentState?.validate() ?? false)) return;
            final benInputs = <SuperBeneficiaryInput>[];
            if (_type.requiresBeneficiaries) {
              final pcts = [
                for (final b in _beneficiaries)
                  double.parse(b.pctCtrl.text.trim()),
              ];
              if (!SuperannuationCalculator.isAllocationTotalValid(pcts)) {
                setState(() => _totalError = l10n.superNomValidationTotal);
                return;
              }
              for (var i = 0; i < _beneficiaries.length; i++) {
                benInputs.add(
                  SuperBeneficiaryInput(
                    beneficiaryName: _beneficiaries[i].nameCtrl.text,
                    relationship: _beneficiaries[i].relationship,
                    isTaxDependant: _beneficiaries[i].isTaxDependant,
                    allocationPct: pcts[i],
                  ),
                );
              }
            }
            await ref.read(superannuationDaoProvider).saveNomination(
                  SuperNominationInput(
                    accountId: widget.accountId,
                    nominationType: _type,
                    effectiveDate: _type.requiresBeneficiaries
                        ? AuFormatters.tryParseDate(_effectiveDateCtrl.text)
                        : null,
                    expiryDate: _type.isLapsing
                        ? AuFormatters.tryParseDate(_expiryDateCtrl.text)
                        : null,
                    notes: _notesCtrl.text,
                    beneficiaries: benInputs,
                  ),
                  id: widget.existing?.nomination.id,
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
