import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/database/app_database.dart';
import '../../../../core/formatting/au_formatters.dart';
import '../../../../core/widgets/confirm_delete_dialog.dart';
import '../../../../core/widgets/help_info_button.dart';
import '../../../../l10n/generated/app_localizations.dart';
import '../../application/superannuation_providers.dart';
import '../../data/superannuation_dao.dart';
import '../../domain/superannuation_models.dart';
import 'super_account_dialog.dart';
import 'super_investment_dialog.dart';
import 'super_l10n_helpers.dart';
import 'super_nomination_dialog.dart';

/// Accounts, Investment Category History, and Binding Death Nomination
/// overview tab (`FR-SUP-01`).
class SuperAccountsTab extends ConsumerWidget {
  const SuperAccountsTab({super.key});

  Future<void> _openAccountDialog(
    BuildContext context, {
    SuperAccountRow? existing,
  }) async {
    final saved = await showDialog<bool>(
      context: context,
      builder: (_) => SuperAccountDialog(existing: existing),
    );
    if (saved == true && context.mounted) {
      final l10n = AppLocalizations.of(context);
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(SnackBar(content: Text(l10n.superAccountSaved)));
    }
  }

  Future<void> _deleteAccount(
    BuildContext context,
    WidgetRef ref,
    SuperAccountRow acc,
  ) async {
    final l10n = AppLocalizations.of(context);
    final confirmed = await showConfirmDeleteDialog(
      context,
      title: l10n.commonConfirmDeleteTitle,
      message: l10n.commonConfirmDeleteMessage(
        '${acc.fundName} (${acc.accountName})',
      ),
    );
    if (!confirmed) return;
    await ref.read(superannuationDaoProvider).deleteAccount(acc.id);
    if (context.mounted) {
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(SnackBar(content: Text(l10n.superAccountDeleted)));
    }
  }

  Future<void> _openStrategyDialog(
    BuildContext context,
    SuperAccountBundle bundle,
  ) async {
    final saved = await showDialog<bool>(
      context: context,
      builder: (_) => SuperInvestmentDialog(
        accountId: bundle.account.id,
        existing: bundle.currentStrategy,
      ),
    );
    if (saved == true && context.mounted) {
      final l10n = AppLocalizations.of(context);
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(SnackBar(content: Text(l10n.superStrategySaved)));
    }
  }

  Future<void> _openNominationDialog(
    BuildContext context,
    SuperAccountBundle bundle,
  ) async {
    final saved = await showDialog<bool>(
      context: context,
      builder: (_) => SuperNominationDialog(
        accountId: bundle.account.id,
        existing: bundle.currentNomination,
      ),
    );
    if (saved == true && context.mounted) {
      final l10n = AppLocalizations.of(context);
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(SnackBar(content: Text(l10n.superNomSaved)));
    }
  }

  Future<void> _deleteStrategy(
    BuildContext context,
    WidgetRef ref,
    int accountId,
    DateTime effectiveDate,
  ) async {
    final l10n = AppLocalizations.of(context);
    final confirmed = await showConfirmDeleteDialog(
      context,
      title: l10n.commonConfirmDeleteTitle,
      message: l10n.commonConfirmDeleteMessage(
        '${l10n.superStrategyTitle} (${AuFormatters.formatDate(effectiveDate)})',
      ),
    );
    if (!confirmed) return;
    await ref.read(superannuationDaoProvider).deleteInvestmentStrategy(
          accountId: accountId,
          effectiveDate: effectiveDate,
        );
    if (context.mounted) {
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(SnackBar(content: Text(l10n.superStrategyDeleted)));
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    final viewAsync = ref.watch(superAccountsViewDataProvider);
    final hubSummary = ref.watch(superHubSummaryProvider).valueOrNull;
    final showInactive = ref.watch(superShowInactiveAccountsProvider);

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: viewAsync.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, _) => Text(l10n.commonError(e.toString())),
            data: (items) {
              final visibleItems = showInactive
                  ? items
                  : [
                      for (final item in items)
                        if (item.bundle.account.isActive) item,
                    ];
              final inactiveCount = hubSummary?.inactiveAccountCount ?? 0;

              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Wrap(
                    spacing: 10,
                    runSpacing: 8,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      _SuperKpiPill(
                        label: l10n.superKpiTotalBalance,
                        value: AuFormatters.formatAud(
                          hubSummary?.totalBalance ?? 0.0,
                        ),
                        color: scheme.primary,
                      ),
                      _SuperKpiPill(
                        label: l10n.superKpiActiveAccounts,
                        value: '${hubSummary?.activeAccountCount ?? 0}',
                        color: scheme.onSurface,
                      ),
                      _SuperKpiPill(
                        label: l10n.superKpiStatements,
                        value: '${hubSummary?.statementCount ?? 0}',
                        color: scheme.onSurface,
                      ),
                      _SuperKpiPill(
                        label: l10n.superKpiNominationAlerts,
                        value: '${hubSummary?.nominationAlertCount ?? 0}',
                        color: (hubSummary?.nominationAlertCount ?? 0) > 0
                            ? scheme.error
                            : scheme.primary,
                      ),
                      if (inactiveCount > 0)
                        FilterChip(
                          key: const Key('super_show_inactive_chip'),
                          selected: showInactive,
                          label: Text(
                            '${l10n.superShowInactiveAccounts} ($inactiveCount)',
                          ),
                          onSelected: (v) => ref
                              .read(superShowInactiveAccountsProvider.notifier)
                              .state = v,
                        ),
                      FilledButton.icon(
                        key: const Key('super_add_account_button'),
                        onPressed: () => _openAccountDialog(context),
                        icon: const Icon(Icons.add, size: 18),
                        label: Text(l10n.superAddAccount),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  if (items.isEmpty)
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(24),
                        child: Column(
                          children: [
                            Text(
                              l10n.superNoAccounts,
                              textAlign: TextAlign.center,
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                            const SizedBox(height: 8),
                            Text(
                              l10n.superEmptyImportHint,
                              textAlign: TextAlign.center,
                              style: Theme.of(context)
                                  .textTheme
                                  .bodySmall
                                  ?.copyWith(color: scheme.onSurfaceVariant),
                            ),
                            const SizedBox(height: 14),
                            FilledButton.icon(
                              onPressed: () => _openAccountDialog(context),
                              icon: const Icon(Icons.add, size: 18),
                              label: Text(l10n.superAddAccount),
                            ),
                          ],
                        ),
                      ),
                    )
                  else
                    for (final item in visibleItems) ...[
                      _SuperAccountCard(
                        viewData: item,
                        onEditAccount: () => _openAccountDialog(
                          context,
                          existing: item.bundle.account,
                        ),
                        onDeleteAccount: () => _deleteAccount(
                          context,
                          ref,
                          item.bundle.account,
                        ),
                        onManageStrategy: () =>
                            _openStrategyDialog(context, item.bundle),
                        onDeleteStrategy: (date) => _deleteStrategy(
                          context,
                          ref,
                          item.bundle.account.id,
                          date,
                        ),
                        onManageNomination: () =>
                            _openNominationDialog(context, item.bundle),
                      ),
                      const SizedBox(height: 14),
                    ],
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

class _SuperAccountCard extends StatelessWidget {
  const _SuperAccountCard({
    required this.viewData,
    required this.onEditAccount,
    required this.onDeleteAccount,
    required this.onManageStrategy,
    required this.onDeleteStrategy,
    required this.onManageNomination,
  });

  final SuperAccountCardViewData viewData;
  final VoidCallback onEditAccount;
  final VoidCallback onDeleteAccount;
  final VoidCallback onManageStrategy;
  final ValueChanged<DateTime> onDeleteStrategy;
  final VoidCallback onManageNomination;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    final bundle = viewData.bundle;
    final acc = bundle.account;
    final phase = SuperAccountPhase.fromStorage(acc.phase);
    final latest = viewData.latestStatement;
    final nomEval = viewData.nominationEvaluation;

    final (Color nomBg, Color nomFg, IconData nomIcon, String nomText) =
        switch (nomEval.alertLevel) {
      SuperNominationAlertLevel.expired => (
          scheme.errorContainer,
          scheme.onErrorContainer,
          Icons.error_outline,
          l10n.superNomStatusExpired((nomEval.daysRemaining ?? 0).abs()),
        ),
      SuperNominationAlertLevel.expiringSoon => (
          scheme.tertiaryContainer,
          scheme.onTertiaryContainer,
          Icons.warning_amber_rounded,
          l10n.superNomStatusExpiringSoon(
            nomEval.daysRemaining ?? 0,
            nomEval.expiryDate != null
                ? AuFormatters.formatDate(nomEval.expiryDate!)
                : '',
          ),
        ),
      SuperNominationAlertLevel.missing => (
          scheme.surfaceContainerHighest,
          scheme.onSurfaceVariant,
          Icons.info_outline,
          l10n.superNomStatusMissing,
        ),
      SuperNominationAlertLevel.ok => (
          scheme.primaryContainer.withValues(alpha: 0.55),
          scheme.onPrimaryContainer,
          Icons.verified_outlined,
          nomEval.expiryDate != null
              ? l10n.superNomStatusValidUntil(
                  AuFormatters.formatDate(nomEval.expiryDate!),
                )
              : l10n.superNomStatusActive,
        ),
    };

    return Card(
      key: ValueKey('super_account_card_${acc.id}'),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            LayoutBuilder(
              builder: (context, headerConstraints) {
                final titleBlock = Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Wrap(
                      spacing: 8,
                      runSpacing: 6,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Text(
                          '${acc.fundName} — ${acc.accountName}',
                          style: Theme.of(context)
                              .textTheme
                              .titleLarge
                              ?.copyWith(fontWeight: FontWeight.w700),
                        ),
                        Chip(
                          visualDensity: VisualDensity.compact,
                          label: Text(
                            SuperL10nHelpers.phaseLabel(l10n, phase),
                          ),
                        ),
                        if (!acc.isActive)
                          Chip(
                            key: ValueKey('super_inactive_badge_${acc.id}'),
                            visualDensity: VisualDensity.compact,
                            backgroundColor: scheme.surfaceContainerHighest,
                            label: Text(l10n.superInactiveBadge),
                          ),
                        if (bundle.member != null)
                          Chip(
                            visualDensity: VisualDensity.compact,
                            avatar: const Icon(Icons.person_outline, size: 15),
                            label: Text(bundle.member!.name),
                          ),
                      ],
                    ),
                    if (acc.accountNumber != null) ...[
                      const SizedBox(height: 2),
                      Text(
                        '#${acc.accountNumber}',
                        style: Theme.of(context)
                            .textTheme
                            .bodySmall
                            ?.copyWith(color: scheme.onSurfaceVariant),
                      ),
                    ],
                  ],
                );

                final editButton = IconButton(
                  key: ValueKey('edit_super_account_${acc.id}'),
                  tooltip: l10n.superEditAccount,
                  icon: const Icon(Icons.edit_outlined),
                  onPressed: onEditAccount,
                );
                final deleteButton = IconButton(
                  key: ValueKey('delete_super_account_${acc.id}'),
                  tooltip: l10n.superDeleteAccount,
                  icon: const Icon(Icons.delete_outline),
                  onPressed: onDeleteAccount,
                );

                Widget? balanceBlock(CrossAxisAlignment align) {
                  if (latest == null) return null;
                  return Column(
                    crossAxisAlignment: align,
                    children: [
                      Text(
                        AuFormatters.formatAud(
                          latest.effectiveWithdrawalBenefit,
                        ),
                        style: Theme.of(context)
                            .textTheme
                            .titleLarge
                            ?.copyWith(
                              color: scheme.primary,
                              fontWeight: FontWeight.w700,
                            ),
                      ),
                      Text(
                        l10n.superLatestBalanceCaption(
                          AuFormatters.formatDate(
                            latest.statement.statementDate,
                          ),
                        ),
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  );
                }

                if (headerConstraints.maxWidth >= 560) {
                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(child: titleBlock),
                      if (latest != null)
                        Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: balanceBlock(CrossAxisAlignment.end),
                        ),
                      editButton,
                      deleteButton,
                    ],
                  );
                }

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(child: titleBlock),
                        editButton,
                        deleteButton,
                      ],
                    ),
                    if (latest != null) ...[
                      const SizedBox(height: 8),
                      balanceBlock(CrossAxisAlignment.start)!,
                    ],
                  ],
                );
              },
            ),
            if (acc.taxFreeComponent != null || acc.taxableComponent != null) ...[
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 6,
                children: [
                  if (acc.taxFreeComponent != null)
                    Chip(
                      visualDensity: VisualDensity.compact,
                      label: Text(
                        l10n.superChipTaxFree(
                          AuFormatters.formatAud(acc.taxFreeComponent!),
                        ),
                      ),
                    ),
                  if (acc.taxableComponent != null)
                    Chip(
                      visualDensity: VisualDensity.compact,
                      label: Text(
                        l10n.superChipTaxable(
                          AuFormatters.formatAud(acc.taxableComponent!),
                        ),
                      ),
                    ),
                ],
              ),
            ],
            const Divider(height: 22),
            LayoutBuilder(
              builder: (context, constraints) {
                final strategySection = _SectionPanel(
                  title: l10n.superStrategyTitle,
                  helpId: 'super_investment_categories',
                  actionKey: ValueKey('manage_strategy_${acc.id}'),
                  actionLabel: l10n.superStrategyManage,
                  onAction: onManageStrategy,
                  child: bundle.currentStrategy == null
                      ? Text(
                          l10n.superStrategyNone,
                          style: Theme.of(context).textTheme.bodySmall,
                        )
                      : Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              l10n.superStrategyEffectiveCaption(
                                AuFormatters.formatDate(
                                  bundle.currentStrategy!.effectiveDate,
                                ),
                              ),
                              style: Theme.of(context)
                                  .textTheme
                                  .labelSmall
                                  ?.copyWith(color: scheme.onSurfaceVariant),
                            ),
                            const SizedBox(height: 6),
                            Wrap(
                              spacing: 6,
                              runSpacing: 6,
                              children: [
                                for (final a
                                    in bundle.currentStrategy!.allocations)
                                  Chip(
                                    visualDensity: VisualDensity.compact,
                                    label: Text(
                                      '${a.categoryName} ${a.allocationPct.toStringAsFixed(0)}%',
                                    ),
                                  ),
                              ],
                            ),
                            if (bundle.strategies.length > 1) ...[
                              const SizedBox(height: 6),
                              ExpansionTile(
                                key: ValueKey(
                                  'super_strategy_history_${acc.id}',
                                ),
                                tilePadding: EdgeInsets.zero,
                                childrenPadding: EdgeInsets.zero,
                                dense: true,
                                title: Text(
                                  '${l10n.superStrategyHistory} (${bundle.strategies.length - 1})',
                                  style: Theme.of(context).textTheme.labelMedium,
                                ),
                                children: [
                                  for (final hist
                                      in bundle.strategies.skip(1))
                                    Row(
                                      children: [
                                        Expanded(
                                          child: Text(
                                            '${AuFormatters.formatDate(hist.effectiveDate)}: '
                                            '${hist.allocations.map((a) => '${a.categoryName} ${a.allocationPct.toStringAsFixed(0)}%').join(', ')}',
                                            style: Theme.of(context)
                                                .textTheme
                                                .bodySmall,
                                          ),
                                        ),
                                        IconButton(
                                          key: ValueKey(
                                            'delete_strategy_${acc.id}_${hist.effectiveDate.toIso8601String()}',
                                          ),
                                          tooltip: l10n.commonDelete,
                                          visualDensity: VisualDensity.compact,
                                          icon: const Icon(
                                            Icons.delete_outline,
                                            size: 16,
                                          ),
                                          onPressed: () => onDeleteStrategy(
                                            hist.effectiveDate,
                                          ),
                                        ),
                                      ],
                                    ),
                                ],
                              ),
                            ],
                          ],
                        ),
                );

                final nominationSection = _SectionPanel(
                  title: l10n.superNomTitle,
                  helpId: 'super_binding_nomination',
                  actionKey: ValueKey('manage_nomination_${acc.id}'),
                  actionLabel: l10n.superNomManage,
                  onAction: onManageNomination,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        key: ValueKey('nom_status_banner_${acc.id}'),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: nomBg,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(nomIcon, size: 16, color: nomFg),
                            const SizedBox(width: 6),
                            Flexible(
                              child: Text(
                                '${SuperL10nHelpers.nominationTypeLabel(l10n, nomEval.nominationType)} • $nomText',
                                style: Theme.of(context)
                                    .textTheme
                                    .labelMedium
                                    ?.copyWith(
                                      color: nomFg,
                                      fontWeight: FontWeight.w600,
                                    ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      if (bundle.currentNomination != null &&
                          bundle.currentNomination!.beneficiaries.isNotEmpty) ...[
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 6,
                          runSpacing: 6,
                          children: [
                            for (final ben
                                in bundle.currentNomination!.beneficiaries)
                              Chip(
                                visualDensity: VisualDensity.compact,
                                backgroundColor: ben.isTaxDependant
                                    ? null
                                    : scheme.tertiaryContainer
                                        .withValues(alpha: 0.45),
                                label: Text(
                                  '${ben.beneficiaryName} (${SuperL10nHelpers.relationshipLabel(l10n, SuperBeneficiaryRelationship.fromStorage(ben.relationship))}) ${ben.allocationPct.toStringAsFixed(0)}%'
                                  '${ben.isTaxDependant ? '' : ' • ${l10n.superNomNonTaxDependant}'}',
                                ),
                              ),
                          ],
                        ),
                      ],
                    ],
                  ),
                );

                if (constraints.maxWidth >= 720) {
                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(child: strategySection),
                      const SizedBox(width: 16),
                      Expanded(child: nominationSection),
                    ],
                  );
                }
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    strategySection,
                    const SizedBox(height: 12),
                    nominationSection,
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionPanel extends StatelessWidget {
  const _SectionPanel({
    required this.title,
    required this.helpId,
    required this.actionKey,
    required this.actionLabel,
    required this.onAction,
    required this.child,
  });

  final String title;
  final String helpId;
  final Key actionKey;
  final String actionLabel;
  final VoidCallback onAction;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Material(
      color: scheme.surfaceContainerLow,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
        side: BorderSide(color: scheme.outlineVariant.withValues(alpha: 0.6)),
      ),
      clipBehavior: Clip.antiAlias,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    title,
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                ),
                HelpInfoButton(helpId: helpId, termLabel: title),
                TextButton(
                  key: actionKey,
                  onPressed: onAction,
                  child: Text(actionLabel),
                ),
              ],
            ),
            const SizedBox(height: 6),
            child,
          ],
        ),
      ),
    );
  }
}

class _SuperKpiPill extends StatelessWidget {
  const _SuperKpiPill({
    required this.label,
    required this.value,
    required this.color,
  });

  final String label;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: scheme.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: Theme.of(context)
                .textTheme
                .labelSmall
                ?.copyWith(color: scheme.onSurfaceVariant),
          ),
          const SizedBox(height: 2),
          Text(
            value,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: color,
                ),
          ),
        ],
      ),
    );
  }
}
