import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/app_database.dart';
import '../../../core/database/database_providers.dart';
import '../../../core/formatting/au_formatters.dart';
import '../../../core/help/help_providers.dart';
import '../../../core/rates/regulatory_rates_providers.dart';
import '../../../core/widgets/help_info_button.dart';
import '../../../l10n/generated/app_localizations.dart';

/// Settings screen managing Household Profile, Members, Local Backup/Restore,
/// and bundled Australian Statutory Rate Schedules.
class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  final _profileFormKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  HouseholdType _householdType = HouseholdType.single;
  String _stateTerritory = 'VIC';
  bool _hydratedFromDb = false;
  String? _lastExportedJson;

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  void _syncProfileFields(HouseholdProfileRow? profile) {
    if (profile == null || _hydratedFromDb) {
      return;
    }
    _hydratedFromDb = true;
    _nameController.text = profile.name;
    _householdType = profile.householdType == HouseholdType.couple.name
        ? HouseholdType.couple
        : HouseholdType.single;
    _stateTerritory = kAustralianStates.contains(profile.stateTerritory)
        ? profile.stateTerritory
        : 'VIC';
  }

  Future<void> _saveProfile() async {
    if (!(_profileFormKey.currentState?.validate() ?? false)) {
      return;
    }
    final db = ref.read(appDatabaseProvider);
    await db.upsertPrimaryHousehold(
      name: _nameController.text,
      householdType: _householdType,
      stateTerritory: _stateTerritory,
    );
    if (!mounted) {
      return;
    }
    final l10n = AppLocalizations.of(context);
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(SnackBar(content: Text(l10n.settingsProfileSaved)));
  }

  Future<void> _showAddMemberDialog(int householdId) async {
    final l10n = AppLocalizations.of(context);
    final saved = await showDialog<bool>(
      context: context,
      builder: (_) => _AddMemberDialog(householdId: householdId),
    );

    if (saved == true && mounted) {
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(SnackBar(content: Text(l10n.settingsMemberAdded)));
    }
  }

  Future<void> _exportBackup() async {
    final l10n = AppLocalizations.of(context);
    final backupService = ref.read(databaseBackupServiceProvider);
    final jsonText = await backupService.exportToJson();
    setState(() => _lastExportedJson = jsonText);
    if (!mounted) {
      return;
    }
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(
        SnackBar(content: Text(l10n.settingsExportSuccess(jsonText.length))),
      );
  }

  Future<void> _restoreLastExport() async {
    final l10n = AppLocalizations.of(context);
    final payload = _lastExportedJson;
    if (payload == null) {
      return;
    }
    try {
      await ref.read(databaseBackupServiceProvider).restoreFromJson(payload);
      if (mounted) {
        ScaffoldMessenger.of(context)
          ..clearSnackBars()
          ..showSnackBar(SnackBar(content: Text(l10n.settingsRestoreSuccess)));
      }
    } on Exception catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context)
          ..clearSnackBars()
          ..showSnackBar(
            SnackBar(content: Text(l10n.settingsRestoreFailed(e.toString()))),
          );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final householdAsync = ref.watch(primaryHouseholdProvider);
    final membersAsync = ref.watch(householdMembersProvider);
    final ratesAsync = ref.watch(syncedRegulatorySchedulesProvider);

    final household = householdAsync.valueOrNull;
    _syncProfileFields(household);

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.settingsTitle),
        actions: [
          HelpInfoButton(
            helpId: 'household_profile',
            termLabel: l10n.settingsProfileSection,
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 960),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(18),
                    child: Form(
                      key: _profileFormKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            l10n.settingsProfileSection,
                            style: Theme.of(context).textTheme.titleLarge,
                          ),
                          const SizedBox(height: 14),
                          TextFormField(
                            controller: _nameController,
                            decoration: InputDecoration(
                              labelText: l10n.settingsProfileNameLabel,
                            ),
                            validator: (v) => (v == null || v.trim().isEmpty)
                                ? l10n.settingsValidationRequired
                                : null,
                          ),
                          const SizedBox(height: 12),
                          Wrap(
                            spacing: 12,
                            runSpacing: 12,
                            children: [
                              SizedBox(
                                width: 220,
                                child: DropdownButtonFormField<HouseholdType>(
                                  initialValue: _householdType,
                                  decoration: InputDecoration(
                                    labelText: l10n.settingsHouseholdTypeLabel,
                                  ),
                                  items: [
                                    DropdownMenuItem(
                                      value: HouseholdType.single,
                                      child: Text(
                                        l10n.dashboardHouseholdTypeSingle,
                                      ),
                                    ),
                                    DropdownMenuItem(
                                      value: HouseholdType.couple,
                                      child: Text(
                                        l10n.dashboardHouseholdTypeCouple,
                                      ),
                                    ),
                                  ],
                                  onChanged: (value) {
                                    if (value != null) {
                                      setState(() => _householdType = value);
                                    }
                                  },
                                ),
                              ),
                              SizedBox(
                                width: 180,
                                child: DropdownButtonFormField<String>(
                                  initialValue: _stateTerritory,
                                  decoration: InputDecoration(
                                    labelText: l10n.settingsStateLabel,
                                  ),
                                  items: [
                                    for (final state in kAustralianStates)
                                      DropdownMenuItem(
                                        value: state,
                                        child: Text(state),
                                      ),
                                  ],
                                  onChanged: (value) {
                                    if (value != null) {
                                      setState(() => _stateTerritory = value);
                                    }
                                  },
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 14),
                          FilledButton.icon(
                            onPressed: _saveProfile,
                            icon: const Icon(Icons.save_outlined),
                            label: Text(l10n.settingsSaveProfile),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(18),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                l10n.settingsMembersSection,
                                style: Theme.of(context).textTheme.titleLarge,
                              ),
                            ),
                            FilledButton.tonalIcon(
                              onPressed: household == null
                                  ? null
                                  : () => _showAddMemberDialog(household.id),
                              icon: const Icon(Icons.person_add_outlined),
                              label: Text(l10n.settingsAddMember),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        membersAsync.when(
                          loading: () => const LinearProgressIndicator(),
                          error: (e, _) => Text(l10n.commonError(e.toString())),
                          data: (members) {
                            if (members.isEmpty) {
                              return Text(l10n.settingsNoMembers);
                            }
                            return Column(
                              children: [
                                for (final member in members)
                                  ListTile(
                                    contentPadding: EdgeInsets.zero,
                                    leading: const Icon(Icons.person_outline),
                                    title: Text(member.name),
                                    subtitle: Text(
                                      '${AuFormatters.formatDate(member.dateOfBirth)} • '
                                      '${member.biologicalSex == BiologicalSex.female.name ? l10n.settingsSexFemale : l10n.settingsSexMale}',
                                    ),
                                    trailing: IconButton(
                                      icon: const Icon(Icons.delete_outline),
                                      tooltip: l10n.settingsDeleteMember,
                                      onPressed: () => ref
                                          .read(appDatabaseProvider)
                                          .deleteMember(member.id),
                                    ),
                                  ),
                              ],
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(18),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.settingsBackupSection,
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        const SizedBox(height: 8),
                        Text(l10n.settingsBackupDescription),
                        const SizedBox(height: 12),
                        Wrap(
                          spacing: 12,
                          runSpacing: 8,
                          children: [
                            FilledButton.tonalIcon(
                              onPressed: _exportBackup,
                              icon: const Icon(Icons.download_outlined),
                              label: Text(l10n.settingsExportJson),
                            ),
                            OutlinedButton.icon(
                              onPressed: _lastExportedJson == null
                                  ? null
                                  : _restoreLastExport,
                              icon: const Icon(Icons.restore_outlined),
                              label: Text(l10n.settingsRestoreJson),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(18),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.settingsRegulatorySection,
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        const SizedBox(height: 10),
                        ratesAsync.when(
                          loading: () => const LinearProgressIndicator(),
                          error: (e, _) => Text(l10n.commonError(e.toString())),
                          data: (schedules) => Column(
                            children: [
                              for (final s in schedules)
                                ListTile(
                                  contentPadding: EdgeInsets.zero,
                                  title: Text(s.name),
                                  subtitle: Text(
                                    '${l10n.settingsRegulatorySource(s.authority)} • '
                                    '${l10n.settingsRegulatoryEffectiveDate(AuFormatters.formatDate(s.effectiveFrom))}',
                                  ),
                                  trailing: IconButton(
                                    icon: const Icon(Icons.open_in_new),
                                    tooltip: l10n.glossaryOpenExternalLink(
                                      s.authority,
                                    ),
                                    onPressed: () => ref
                                        .read(externalLinkLauncherProvider)
                                        .openHttpsUrl(s.sourceUrl),
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _AddMemberDialog extends ConsumerStatefulWidget {
  const _AddMemberDialog({required this.householdId});

  final int householdId;

  @override
  ConsumerState<_AddMemberDialog> createState() => _AddMemberDialogState();
}

class _AddMemberDialogState extends ConsumerState<_AddMemberDialog> {
  final _formKey = GlobalKey<FormState>();
  final _memberNameCtrl = TextEditingController();
  final _dobCtrl = TextEditingController();
  BiologicalSex _sex = BiologicalSex.female;

  @override
  void dispose() {
    _memberNameCtrl.dispose();
    _dobCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return AlertDialog(
      title: Text(l10n.settingsAddMember),
      content: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: _memberNameCtrl,
                decoration: InputDecoration(
                  labelText: l10n.settingsMemberNameLabel,
                ),
                validator: (v) => (v == null || v.trim().isEmpty)
                    ? l10n.settingsValidationRequired
                    : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _dobCtrl,
                decoration: InputDecoration(
                  labelText: l10n.settingsMemberDobLabel,
                ),
                validator: (v) {
                  if (v == null || v.trim().isEmpty) {
                    return l10n.settingsValidationRequired;
                  }
                  if (AuFormatters.tryParseDate(v) == null) {
                    return l10n.settingsValidationInvalidDate;
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<BiologicalSex>(
                initialValue: _sex,
                decoration: InputDecoration(
                  labelText: l10n.settingsMemberSexLabel,
                ),
                items: [
                  DropdownMenuItem(
                    value: BiologicalSex.female,
                    child: Text(l10n.settingsSexFemale),
                  ),
                  DropdownMenuItem(
                    value: BiologicalSex.male,
                    child: Text(l10n.settingsSexMale),
                  ),
                ],
                onChanged: (value) {
                  if (value != null) {
                    setState(() => _sex = value);
                  }
                },
              ),
            ],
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
            if (!(_formKey.currentState?.validate() ?? false)) {
              return;
            }
            final dob = AuFormatters.tryParseDate(_dobCtrl.text)!;
            await ref.read(appDatabaseProvider).addMember(
                  householdId: widget.householdId,
                  name: _memberNameCtrl.text,
                  dateOfBirth: dob,
                  biologicalSex: _sex,
                );
            if (context.mounted) {
              Navigator.of(context).pop(true);
            }
          },
          child: Text(l10n.commonSave),
        ),
      ],
    );
  }
}
