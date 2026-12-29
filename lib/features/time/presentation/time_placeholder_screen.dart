import 'package:flutter/material.dart';

import '../../../core/widgets/disclaimer_banner.dart';
import '../../../core/widgets/help_info_button.dart';
import '../../../l10n/generated/app_localizations.dart';

/// Foundation entry screen for the Time Module (implemented in Sub-Phase 1.2).
class TimePlaceholderScreen extends StatelessWidget {
  const TimePlaceholderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.moduleTimeTitle),
        actions: [
          HelpInfoButton(
            helpId: 'life_expectancy_percentile',
            termLabel: l10n.moduleTimeTitle,
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 820),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const DisclaimerBanner(),
                const SizedBox(height: 20),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Wrap(
                          spacing: 10,
                          runSpacing: 8,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: [
                            Icon(
                              Icons.hourglass_bottom,
                              size: 28,
                              color: Theme.of(context).colorScheme.primary,
                            ),
                            Text(
                              l10n.moduleTimeTitle,
                              style: Theme.of(context).textTheme.headlineSmall,
                            ),
                            Chip(label: Text(l10n.subPhaseScheduled('1.2'))),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Text(
                          l10n.moduleTimeDescription,
                          style: Theme.of(context).textTheme.bodyLarge,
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
