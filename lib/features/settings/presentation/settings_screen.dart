import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/app_database.dart';
import '../../../core/database/app_setting_keys.dart';
import '../../../core/database/backup_file_gateway.dart';
import '../../../core/database/database_providers.dart';
import '../../../core/formatting/au_formatters.dart';
import '../../../core/help/help_providers.dart';
import '../../../core/rates/regulatory_rates_providers.dart';
import '../../../core/theme/theme_providers.dart';
import '../../../core/time/clock_provider.dart';
import '../../../core/widgets/au_date_picker_field.dart';
import '../../../core/widgets/confirm_delete_dialog.dart';
import '../../../core/widgets/help_info_button.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../electricity/application/electricity_providers.dart';
import '../../income_expense/application/income_expense_providers.dart';
import '../../superannuation/application/superannuation_providers.dart';
import '../../time/application/time_providers.dart';

/// Streams the ISO-8601 timestamp of the last exported JSON backup (`TD-48`).
final lastBackupAtProvider = StreamProvider<DateTime?>((ref) {
  return ref
      .watch(appDatabaseProvider)
      .watchSetting(AppSettingKeys.lastBackupAt)
      .map((raw) => raw == null ? null : DateTime.tryParse(raw));
});

/// Settings screen managing Household Profile, Members, Appearance, Local File
/// Backup/Restore, and bundled Australian Statutory Rate Schedules.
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
  int _profileSyncVersion = 0;

  @override
  void initState() {
    super.initState();
    final current = ref.read(primaryHouseholdProvider).valueOrNull;
    if (current != null) {
      _applyProfileRow(current, notify: false);
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  void _applyProfileRow(HouseholdProfileRow profile, {bool notify = true}) {
    final nextType = profile.householdType == HouseholdType.couple.name
        ? HouseholdType.couple
        : HouseholdType.single;
    final nextState = kAustralianStates.contains(profile.stateTerritory)
        ? profile.stateTerritory
        : 'VIC';

    void assign() {
      _hydratedFromDb = true;
      _profileSyncVersion++;
      _nameController.text = profile.name;
      _householdType = nextType;
      _stateTerritory = nextState;
    }

    if (notify && mounted) {
      setState(assign);
    } else {
      assign();
    }
  }

  Future<void> _saveProfile() async {
    if (!(_profileFormKey.currentState?.validate() ?? false)) {
      return;
    }
    final db = ref.read(appDatabaseProvider);
    final now = ref.read(clockProvider)();
    await db.upsertPrimaryHousehold(
      name: _nameController.text,
      householdType: _householdType,
      stateTerritory: _stateTerritory,
      now: now,
    );
    if (!mounted) {
      return;
    }
    final l10n = AppLocalizations.of(context);
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(SnackBar(content: Text(l10n.settingsProfileSaved)));
  }

  Future<void> _showMemberDialog({
    required int householdId,
    MemberRow? existing,
  }) async {
    final l10n = AppLocalizations.of(context);
    final saved = await showDialog<bool>(
      context: context,
      builder: (_) => _MemberDialog(
        householdId: householdId,
        existing: existing,
      ),
    );

    if (saved == true && mounted) {
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(
          SnackBar(
            content: Text(
              existing == null
                  ? l10n.settingsMemberAdded
                  : l10n.settingsMemberUpdated,
            ),
          ),
        );
    }
  }

  Future<void> _exportBackup() async {
    final l10n = AppLocalizations.of(context);
    final now = ref.read(clockProvider)();
    final backupService = ref.read(databaseBackupServiceProvider);
    final gateway = ref.read(backupFileGatewayProvider);
    final jsonText = await backupService.exportToJson(exportedAt: now);

    final stamp =
        '${now.year.toString().padLeft(4, '0')}'
        '${now.month.toString().padLeft(2, '0')}'
        '${now.day.toString().padLeft(2, '0')}';
    final saved = await gateway.saveJsonBackup(
      suggestedFileName: 'retiremate_backup_$stamp.json',
      jsonContent: jsonText,
    );
    if (saved) {
      await ref.read(appDatabaseProvider).setSetting(
            AppSettingKeys.lastBackupAt,
            now.toIso8601String(),
            now: now,
          );
    }
    if (!mounted) {
      return;
    }
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(
        SnackBar(
          content: Text(
            saved
                ? l10n.settingsExportSuccess(jsonText.length)
                : l10n.settingsBackupCancelled,
          ),
        ),
      );
  }

  Future<void> _restoreBackup() async {
    final l10n = AppLocalizations.of(context);
    final gateway = ref.read(backupFileGatewayProvider);
    final payload = await gateway.pickJsonBackup();
    if (payload == null) {
      if (mounted) {
        ScaffoldMessenger.of(context)
          ..clearSnackBars()
          ..showSnackBar(SnackBar(content: Text(l10n.settingsRestoreCancelled)));
      }
      return;
    }
    try {
      await ref.read(databaseBackupServiceProvider).restoreFromJson(payload);
      // Force profile fields to re-sync from the newly restored database row.
      _hydratedFromDb = false;
      final restored = await ref.read(appDatabaseProvider).getPrimaryHousehold();
      if (restored != null) {
        _applyProfileRow(restored);
      }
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

  Future<void> _openRateSource(String url) async {
    final l10n = AppLocalizations.of(context);
    final launched =
        await ref.read(externalLinkLauncherProvider).openHttpsUrl(url);
    if (!launched && mounted) {
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(
          SnackBar(content: Text(l10n.glossaryLinkLaunchFailed(url))),
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    ref.listen<AsyncValue<HouseholdProfileRow?>>(
      primaryHouseholdProvider,
      (_, next) {
        final profile = next.valueOrNull;
        if (profile != null && !_hydratedFromDb) {
          _applyProfileRow(profile);
        }
      },
    );

    final householdAsync = ref.watch(primaryHouseholdProvider);
    final membersAsync = ref.watch(householdMembersProvider);
    final ratesAsync = ref.watch(syncedRegulatorySchedulesProvider);
    final lastBackupAsync = ref.watch(lastBackupAtProvider);
    final transactionsCount =
        ref.watch(transactionDetailsProvider).valueOrNull?.length ?? 0;
    final snapshotsCount =
        ref.watch(longevityAssessmentsProvider).valueOrNull?.length ?? 0;
    final electricityBillsCount =
        ref.watch(electricityBillsWithPeriodsProvider).valueOrNull?.length ?? 0;
    final superSummary = ref.watch(superHubSummaryProvider).valueOrNull;
    final superAccountsCount = superSummary?.totalAccountCount ?? 0;
    final superStatementsCount = superSummary?.statementCount ?? 0;
    final themeMode = ref.watch(themeModeProvider);
    final household = householdAsync.valueOrNull;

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
              crossAxisAlignment: CrossAxisAlignment.stretch,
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
                          ConstrainedBox(
                            constraints: const BoxConstraints(maxWidth: 460),
                            child: TextFormField(
                              key: const Key('settings_profile_name_field'),
                              controller: _nameController,
                              decoration: InputDecoration(
                                labelText: l10n.settingsProfileNameLabel,
                              ),
                              validator: (v) => (v == null || v.trim().isEmpty)
                                  ? l10n.settingsValidationRequired
                                  : null,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Wrap(
                            spacing: 12,
                            runSpacing: 12,
                            children: [
                              SizedBox(
                                width: 220,
                                child: DropdownButtonFormField<HouseholdType>(
                                  key: ValueKey(
                                    'household_type_$_profileSyncVersion',
                                  ),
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
                                  key: ValueKey(
                                    'state_territory_$_profileSyncVersion',
                                  ),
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
                                  : () => _showMemberDialog(
                                        householdId: household.id,
                                      ),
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
                                    trailing: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        IconButton(
                                          icon: const Icon(Icons.edit_outlined),
                                          tooltip: l10n.settingsEditMember,
                                          onPressed: household == null
                                              ? null
                                              : () => _showMemberDialog(
                                                    householdId: household.id,
                                                    existing: member,
                                                  ),
                                        ),
                                        IconButton(
                                          icon:
                                              const Icon(Icons.delete_outline),
                                          tooltip: l10n.settingsDeleteMember,
                                          onPressed: () async {
                                            final confirmed =
                                                await showConfirmDeleteDialog(
                                              context,
                                              title: l10n.commonConfirmDeleteTitle,
                                              message:
                                                  l10n.commonConfirmDeleteMessage(
                                                member.name,
                                              ),
                                            );
                                            if (confirmed) {
                                              await ref
                                                  .read(appDatabaseProvider)
                                                  .deleteMember(member.id);
                                            }
                                          },
                                        ),
                                      ],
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
                          l10n.settingsThemeSection,
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        const SizedBox(height: 12),
                        SegmentedButton<ThemeMode>(
                          key: const Key('settings_theme_selector'),
                          segments: [
                            ButtonSegment<ThemeMode>(
                              value: ThemeMode.system,
                              label: Text(l10n.settingsThemeSystem),
                              icon: const Icon(Icons.brightness_auto_outlined),
                            ),
                            ButtonSegment<ThemeMode>(
                              value: ThemeMode.light,
                              label: Text(l10n.settingsThemeLight),
                              icon: const Icon(Icons.light_mode_outlined),
                            ),
                            ButtonSegment<ThemeMode>(
                              value: ThemeMode.dark,
                              label: Text(l10n.settingsThemeDark),
                              icon: const Icon(Icons.dark_mode_outlined),
                            ),
                          ],
                          selected: {themeMode},
                          onSelectionChanged: (sel) => ref
                              .read(themeModeProvider.notifier)
                              .setThemeMode(sel.first),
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
                        const SizedBox(height: 8),
                        Text(
                          lastBackupAsync.valueOrNull != null
                              ? l10n.settingsLastBackupLabel(
                                  AuFormatters.formatDate(
                                    lastBackupAsync.valueOrNull!,
                                  ),
                                )
                              : l10n.settingsNoBackupYet,
                          key: const Key('settings_last_backup_text'),
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          l10n.settingsLocalDataSummary(
                            transactionsCount,
                            snapshotsCount,
                            electricityBillsCount,
                            superAccountsCount,
                            superStatementsCount,
                          ),
                          key: const Key('settings_local_data_summary'),
                          style: Theme.of(context)
                              .textTheme
                              .bodySmall
                              ?.copyWith(
                                color: Theme.of(context)
                                    .colorScheme
                                    .onSurfaceVariant,
                              ),
                        ),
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
                              onPressed: _restoreBackup,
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
                                    onPressed: () =>
                                        _openRateSource(s.sourceUrl),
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

class _MemberDialog extends ConsumerStatefulWidget {
  const _MemberDialog({
    required this.householdId,
    this.existing,
  });

  final int householdId;
  final MemberRow? existing;

  @override
  ConsumerState<_MemberDialog> createState() => _MemberDialogState();
}

class _MemberDialogState extends ConsumerState<_MemberDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _memberNameCtrl;
  late final TextEditingController _dobCtrl;
  late BiologicalSex _sex;

  @override
  void initState() {
    super.initState();
    final existing = widget.existing;
    _memberNameCtrl = TextEditingController(text: existing?.name ?? '');
    _dobCtrl = TextEditingController(
      text: existing != null
          ? AuFormatters.formatDate(existing.dateOfBirth)
          : '',
    );
    _sex = existing?.biologicalSex == BiologicalSex.male.name
        ? BiologicalSex.male
        : BiologicalSex.female;
  }

  @override
  void dispose() {
    _memberNameCtrl.dispose();
    _dobCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final isEdit = widget.existing != null;
    final now = ref.read(clockProvider)();
    return AlertDialog(
      title: Text(isEdit ? l10n.settingsEditMember : l10n.settingsAddMember),
      content: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                key: const Key('member_name_field'),
                controller: _memberNameCtrl,
                decoration: InputDecoration(
                  labelText: l10n.settingsMemberNameLabel,
                ),
                validator: (v) => (v == null || v.trim().isEmpty)
                    ? l10n.settingsValidationRequired
                    : null,
              ),
              const SizedBox(height: 12),
              AuDatePickerField(
                fieldKey: const Key('member_dob_field'),
                pickerButtonKey: const Key('member_dob_picker_button'),
                controller: _dobCtrl,
                labelText: l10n.settingsMemberDobLabel,
                initialFallbackDate: DateTime(now.year - 62, 6, 15),
                firstDate: DateTime(1900),
                lastDate: now,
                pickerTooltip: l10n.settingsPickDobTooltip,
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
            final db = ref.read(appDatabaseProvider);
            final now = ref.read(clockProvider)();
            if (widget.existing != null) {
              await db.updateMember(
                memberId: widget.existing!.id,
                name: _memberNameCtrl.text,
                dateOfBirth: dob,
                biologicalSex: _sex,
                now: now,
              );
            } else {
              await db.addMember(
                householdId: widget.householdId,
                name: _memberNameCtrl.text,
                dateOfBirth: dob,
                biologicalSex: _sex,
                now: now,
              );
            }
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
