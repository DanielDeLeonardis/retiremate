import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/database/app_database.dart';
import '../../../../core/database/database_providers.dart';
import '../../../../core/time/clock_provider.dart';
import '../../../../l10n/generated/app_localizations.dart';
import '../../application/superannuation_providers.dart';
import '../../domain/superannuation_models.dart';
import 'super_l10n_helpers.dart';

/// Add or Edit dialog for a Superannuation Account (`FR-SUP-01`).
class SuperAccountDialog extends ConsumerStatefulWidget {
  const SuperAccountDialog({super.key, this.existing});

  final SuperAccountRow? existing;

  @override
  ConsumerState<SuperAccountDialog> createState() => _SuperAccountDialogState();
}

class _SuperAccountDialogState extends ConsumerState<SuperAccountDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _fundCtrl;
  late final TextEditingController _accountNameCtrl;
  late final TextEditingController _accountNumCtrl;
  late final TextEditingController _taxFreeCtrl;
  late final TextEditingController _taxableCtrl;
  late final TextEditingController _notesCtrl;
  late SuperAccountPhase _phase;
  int? _memberId;
  late bool _isActive;

  @override
  void initState() {
    super.initState();
    final ex = widget.existing;
    _fundCtrl = TextEditingController(text: ex?.fundName ?? '');
    _accountNameCtrl = TextEditingController(text: ex?.accountName ?? '');
    _accountNumCtrl = TextEditingController(text: ex?.accountNumber ?? '');
    _taxFreeCtrl = TextEditingController(
      text: ex?.taxFreeComponent != null
          ? ex!.taxFreeComponent!.toStringAsFixed(2)
          : '',
    );
    _taxableCtrl = TextEditingController(
      text: ex?.taxableComponent != null
          ? ex!.taxableComponent!.toStringAsFixed(2)
          : '',
    );
    _notesCtrl = TextEditingController(text: ex?.notes ?? '');
    _phase = ex != null
        ? SuperAccountPhase.fromStorage(ex.phase)
        : SuperAccountPhase.accumulation;
    _memberId = ex?.memberId;
    _isActive = ex?.isActive ?? true;
  }

  @override
  void dispose() {
    _fundCtrl.dispose();
    _accountNameCtrl.dispose();
    _accountNumCtrl.dispose();
    _taxFreeCtrl.dispose();
    _taxableCtrl.dispose();
    _notesCtrl.dispose();
    super.dispose();
  }

  double? _parseOpt(TextEditingController c) {
    final t = c.text.trim();
    if (t.isEmpty) return null;
    return double.tryParse(t);
  }

  String? _nonNegValidator(String? raw, AppLocalizations l10n) {
    if (raw == null || raw.trim().isEmpty) return null;
    final parsed = double.tryParse(raw.trim());
    if (parsed == null) return l10n.elecValidationInvalidNumber;
    if (parsed < 0) return l10n.elecValidationNonNegative;
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final members = ref.watch(householdMembersProvider).valueOrNull ?? const [];
    final validMemberId =
        members.any((m) => m.id == _memberId) ? _memberId : null;

    return AlertDialog(
      title: Text(
        widget.existing == null
            ? l10n.superAddAccount
            : l10n.superEditAccount,
      ),
      content: SizedBox(
        width: 500,
        child: SingleChildScrollView(
          primary: false,
          padding: const EdgeInsets.only(top: 8),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: [
                    SizedBox(
                      width: 235,
                      child: TextFormField(
                        key: const Key('super_fund_name_field'),
                        controller: _fundCtrl,
                        decoration: InputDecoration(
                          labelText: l10n.superFieldFundName,
                          isDense: true,
                        ),
                        validator: (v) => (v == null || v.trim().isEmpty)
                            ? l10n.settingsValidationRequired
                            : null,
                      ),
                    ),
                    SizedBox(
                      width: 235,
                      child: TextFormField(
                        key: const Key('super_account_name_field'),
                        controller: _accountNameCtrl,
                        decoration: InputDecoration(
                          labelText: l10n.superFieldAccountName,
                          isDense: true,
                        ),
                        validator: (v) => (v == null || v.trim().isEmpty)
                            ? l10n.settingsValidationRequired
                            : null,
                      ),
                    ),
                    SizedBox(
                      width: 235,
                      child: TextFormField(
                        key: const Key('super_account_number_field'),
                        controller: _accountNumCtrl,
                        decoration: InputDecoration(
                          labelText: l10n.superFieldAccountNumber,
                          isDense: true,
                        ),
                      ),
                    ),
                    SizedBox(
                      width: 235,
                      child: DropdownButtonFormField<int?>(
                        key: const Key('super_member_dropdown'),
                        initialValue: validMemberId,
                        isDense: true,
                        isExpanded: true,
                        decoration: InputDecoration(
                          labelText: l10n.superFieldMember,
                        ),
                        items: [
                          DropdownMenuItem<int?>(
                            value: null,
                            child: Text(l10n.superFieldMemberUnassigned),
                          ),
                          for (final m in members)
                            DropdownMenuItem<int?>(
                              value: m.id,
                              child: Text(m.name),
                            ),
                        ],
                        onChanged: (v) => setState(() => _memberId = v),
                      ),
                    ),
                    SizedBox(
                      width: 235,
                      child: DropdownButtonFormField<SuperAccountPhase>(
                        key: const Key('super_phase_dropdown'),
                        initialValue: _phase,
                        isDense: true,
                        isExpanded: true,
                        decoration: InputDecoration(
                          labelText: l10n.superFieldPhase,
                        ),
                        items: [
                          for (final p in SuperAccountPhase.values)
                            DropdownMenuItem(
                              value: p,
                              child: Text(
                                SuperL10nHelpers.phaseLabel(l10n, p),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                        ],
                        onChanged: (v) {
                          if (v != null) setState(() => _phase = v);
                        },
                      ),
                    ),
                    SizedBox(
                      width: 235,
                      child: TextFormField(
                        key: const Key('super_tax_free_field'),
                        controller: _taxFreeCtrl,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        decoration: InputDecoration(
                          labelText: l10n.superFieldTaxFree,
                          isDense: true,
                        ),
                        validator: (v) => _nonNegValidator(v, l10n),
                      ),
                    ),
                    SizedBox(
                      width: 235,
                      child: TextFormField(
                        key: const Key('super_taxable_field'),
                        controller: _taxableCtrl,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        decoration: InputDecoration(
                          labelText: l10n.superFieldTaxable,
                          isDense: true,
                        ),
                        validator: (v) => _nonNegValidator(v, l10n),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(l10n.superFieldActive),
                  value: _isActive,
                  onChanged: (v) => setState(() => _isActive = v),
                ),
                const SizedBox(height: 8),
                TextFormField(
                  key: const Key('super_account_notes_field'),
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
          key: const Key('super_account_save_button'),
          onPressed: () async {
            if (!(_formKey.currentState?.validate() ?? false)) return;
            await ref.read(superannuationDaoProvider).saveAccount(
                  SuperAccountInput(
                    memberId: _memberId,
                    fundName: _fundCtrl.text,
                    accountName: _accountNameCtrl.text,
                    accountNumber: _accountNumCtrl.text,
                    phase: _phase,
                    taxFreeComponent: _parseOpt(_taxFreeCtrl),
                    taxableComponent: _parseOpt(_taxableCtrl),
                    isActive: _isActive,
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
