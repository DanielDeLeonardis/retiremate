import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../l10n/generated/app_localizations.dart';
import '../help/help_providers.dart';
import '../interfaces/help_content_provider.dart';

/// Reusable `?` contextual help icon button that displays an explanation of
/// [helpId] along with curated Australian Government & authoritative links.
class HelpInfoButton extends ConsumerWidget {
  const HelpInfoButton({
    super.key,
    required this.helpId,
    required this.termLabel,
  });

  final String helpId;
  final String termLabel;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    return IconButton(
      icon: const Icon(Icons.help_outline, size: 20),
      tooltip: l10n.helpTooltip(termLabel),
      onPressed: () => showHelpDialog(context, ref, helpId: helpId),
    );
  }
}

/// Opens a modal dialog presenting the registered [HelpArticle] for [helpId].
Future<void> showHelpDialog(
  BuildContext context,
  WidgetRef ref, {
  required String helpId,
}) async {
  final article = await ref.read(helpArticleByIdProvider(helpId).future);
  if (!context.mounted) {
    return;
  }
  await showDialog<void>(
    context: context,
    builder: (dialogContext) => HelpArticleDialog(article: article),
  );
}

/// Dialog rendering a [HelpArticle] and clickable curated HTTPS links.
class HelpArticleDialog extends ConsumerWidget {
  const HelpArticleDialog({super.key, required this.article});

  final HelpArticle? article;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final current = article;

    return AlertDialog(
      title: Text(current?.term ?? l10n.navGlossary),
      content: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 520),
        child: SingleChildScrollView(
          child: current == null
              ? Text(l10n.helpTermNotFound)
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Chip(label: Text(current.category)),
                    const SizedBox(height: 12),
                    Text(
                      current.shortSummary,
                      style: Theme.of(context).textTheme.titleSmall,
                    ),
                    const SizedBox(height: 10),
                    Text(
                      current.detailedExplanation,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    if (current.links.isNotEmpty) ...[
                      const SizedBox(height: 16),
                      Text(
                        l10n.glossaryAuthoritativeLinks,
                        style: Theme.of(context).textTheme.labelLarge,
                      ),
                      const SizedBox(height: 8),
                      for (final link in current.links)
                        _AuthoritativeLinkTile(link: link),
                    ],
                  ],
                ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.helpDialogClose),
        ),
      ],
    );
  }
}

class _AuthoritativeLinkTile extends ConsumerWidget {
  const _AuthoritativeLinkTile({required this.link});

  final AuthoritativeLink link;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    return ListTile(
      dense: true,
      contentPadding: EdgeInsets.zero,
      leading: const Icon(Icons.open_in_new, size: 18),
      title: Text(link.label),
      subtitle: Text(l10n.glossaryOpenExternalLink(link.source)),
      onTap: () async {
        final launcher = ref.read(externalLinkLauncherProvider);
        final opened = await launcher.openHttpsUrl(link.url);
        if (!opened && context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(l10n.glossaryLinkLaunchFailed(link.url))),
          );
        }
      },
    );
  }
}
