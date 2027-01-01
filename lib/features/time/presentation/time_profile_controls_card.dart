import 'package:flutter/material.dart';

import '../../../core/database/app_database.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../application/time_providers.dart';

/// Card allowing Single/Couple mode selection and interactive primary/partner
/// age and ABS biological sex overrides.
class TimeProfileControlsCard extends StatelessWidget {
  const TimeProfileControlsCard({
    super.key,
    required this.calcState,
    required this.notifier,
  });

  final TimeCalculatorState calcState;
  final TimeCalculatorNotifier notifier;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return SizedBox(
      width: double.infinity,
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Wrap(
            spacing: 16,
            runSpacing: 12,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              SegmentedButton<bool>(
                segments: [
                  ButtonSegment<bool>(
                    value: false,
                    label: Text(l10n.timeSingleMode),
                    icon: const Icon(Icons.person_outline),
                  ),
                  ButtonSegment<bool>(
                    value: true,
                    label: Text(l10n.timeCoupleMode),
                    icon: const Icon(Icons.people_outline),
                  ),
                ],
                selected: {calcState.isCouple},
                onSelectionChanged: (selection) =>
                    notifier.setCoupleMode(selection.first),
              ),
              _PersonAgeSexControl(
                heading: l10n.timePrimaryPerson,
                age: calcState.primaryAge,
                sex: calcState.primarySex,
                onAgeChanged: notifier.setPrimaryAge,
                onSexChanged: notifier.setPrimarySex,
              ),
              if (calcState.isCouple)
                _PersonAgeSexControl(
                  heading: l10n.timePartnerPerson,
                  age: calcState.partnerAge,
                  sex: calcState.partnerSex,
                  onAgeChanged: notifier.setPartnerAge,
                  onSexChanged: notifier.setPartnerSex,
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PersonAgeSexControl extends StatelessWidget {
  const _PersonAgeSexControl({
    required this.heading,
    required this.age,
    required this.sex,
    required this.onAgeChanged,
    required this.onSexChanged,
  });

  final String heading;
  final int age;
  final BiologicalSex sex;
  final ValueChanged<int> onAgeChanged;
  final ValueChanged<BiologicalSex> onSexChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        Text(
          '$heading:',
          style: Theme.of(context).textTheme.labelLarge,
        ),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              tooltip: l10n.timeDecreaseAge,
              icon: const Icon(Icons.remove_circle_outline, size: 20),
              onPressed: age > 18 ? () => onAgeChanged(age - 1) : null,
            ),
            Text(
              '${l10n.timeCurrentAgeLabel} $age',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
            ),
            IconButton(
              tooltip: l10n.timeIncreaseAge,
              icon: const Icon(Icons.add_circle_outline, size: 20),
              onPressed: age < 105 ? () => onAgeChanged(age + 1) : null,
            ),
          ],
        ),
        SizedBox(
          width: 170,
          child: DropdownButtonFormField<BiologicalSex>(
            key: ValueKey('${heading}_${sex.name}'),
            initialValue: sex,
            isDense: true,
            isExpanded: true,
            decoration: InputDecoration(
              labelText: l10n.timeSexLabel,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 10,
                vertical: 8,
              ),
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
            onChanged: (v) {
              if (v != null) {
                onSexChanged(v);
              }
            },
          ),
        ),
      ],
    );
  }
}
