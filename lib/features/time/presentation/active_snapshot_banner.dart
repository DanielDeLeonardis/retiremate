import 'package:flutter/material.dart';

import '../../../core/formatting/au_formatters.dart';
import '../../../l10n/generated/app_localizations.dart';

/// Banner indicating which saved longevity snapshot is currently active, with
/// an unsaved-changes badge and one-tap revert button when edited (`TD-15`).
class ActiveSnapshotBanner extends StatelessWidget {
  const ActiveSnapshotBanner({
    super.key,
    required this.label,
    required this.assessedAt,
    required this.hasUnsavedEdits,
    this.onRevert,
  });

  final String label;
  final DateTime assessedAt;
  final bool hasUnsavedEdits;
  final VoidCallback? onRevert;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    final accentColor = hasUnsavedEdits ? scheme.tertiary : scheme.primary;
    final bgColor = hasUnsavedEdits
        ? scheme.tertiaryContainer.withValues(alpha: 0.55)
        : scheme.primaryContainer.withValues(alpha: 0.55);
    final fgColor = hasUnsavedEdits
        ? scheme.onTertiaryContainer
        : scheme.onPrimaryContainer;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: accentColor.withValues(alpha: 0.35)),
      ),
      child: Wrap(
        spacing: 10,
        runSpacing: 6,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          Icon(
            hasUnsavedEdits
                ? Icons.edit_note_outlined
                : Icons.bookmark_added_outlined,
            size: 18,
            color: accentColor,
          ),
          Text(
            l10n.timeActiveSnapshotBanner(
              label,
              AuFormatters.formatDate(assessedAt),
            ),
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: fgColor,
                  fontWeight: FontWeight.w600,
                ),
          ),
          if (hasUnsavedEdits) ...[
            Chip(
              key: const Key('unsaved_changes_badge'),
              visualDensity: VisualDensity.compact,
              label: Text(l10n.timeUnsavedChangesBadge),
            ),
            if (onRevert != null)
              TextButton.icon(
                key: const Key('revert_snapshot_button'),
                onPressed: onRevert,
                icon: const Icon(Icons.undo, size: 16),
                label: Text(l10n.timeRevertSnapshot),
              ),
          ],
        ],
      ),
    );
  }
}
