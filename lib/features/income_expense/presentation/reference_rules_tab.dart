import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/app_database.dart';
import '../../../core/formatting/au_formatters.dart';
import '../../../core/time/clock_provider.dart';
import '../../../core/widgets/confirm_delete_dialog.dart';
import '../../../core/widgets/help_info_button.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../application/income_expense_providers.dart';
import 'widgets/merge_reference_dialog.dart';
import 'widgets/reference_entity_cards.dart';
import 'widgets/rule_dialogs.dart';

enum _RulesSection {
  services,
  accounts,
  suppliers,
  providers,
  dropRules,
  mappingRules,
  splitRules,
}

/// Full Add / Edit / Delete / Merge CRUD management for normalised Reference
/// Data (Accounts, Suppliers, Providers, shared Services with Investment/Tax/
/// Discretionary tags) and Bank Statement Rules (Drop, Mapping, Split)
/// (`FR-REV-01`).
class ReferenceRulesTab extends ConsumerStatefulWidget {
  const ReferenceRulesTab({super.key});

  @override
  ConsumerState<ReferenceRulesTab> createState() => _ReferenceRulesTabState();
}

class _ReferenceRulesTabState extends ConsumerState<ReferenceRulesTab> {
  _RulesSection _section = _RulesSection.services;

  Future<void> _confirmAndDelete(
    String itemLabel,
    Future<int> Function() action,
  ) async {
    final l10n = AppLocalizations.of(context);
    final confirmed = await showConfirmDeleteDialog(
      context,
      title: l10n.commonConfirmDeleteTitle,
      message: l10n.commonConfirmDeleteMessage(itemLabel),
    );
    if (!confirmed || !mounted) return;
    try {
      await action();
    } on Exception {
      if (!mounted) return;
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(
          SnackBar(content: Text(l10n.incExpReferenceInUseError)),
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1120),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final entry in [
                    (
                      _RulesSection.services,
                      l10n.incExpRefSectionServicesChip,
                    ),
                    (_RulesSection.accounts, l10n.incExpSectionAccounts),
                    (_RulesSection.suppliers, l10n.incExpSectionSuppliers),
                    (_RulesSection.providers, l10n.incExpSectionProviders),
                    (_RulesSection.dropRules, l10n.incExpSectionDropRules),
                    (
                      _RulesSection.mappingRules,
                      l10n.incExpSectionMappingRules,
                    ),
                    (_RulesSection.splitRules, l10n.incExpSectionSplitRules),
                  ])
                    ChoiceChip(
                      label: Text(entry.$2),
                      selected: _section == entry.$1,
                      onSelected: (_) => setState(() => _section = entry.$1),
                    ),
                ],
              ),
              const SizedBox(height: 16),
              switch (_section) {
                _RulesSection.services => ServicesCard(
                  onDelete: (id, label) => _confirmAndDelete(
                    label,
                    () => ref.read(incomeExpenseDaoProvider).deleteService(id),
                  ),
                ),
                _RulesSection.accounts => AccountsCard(
                  onDelete: (id, label) => _confirmAndDelete(
                    label,
                    () => ref.read(incomeExpenseDaoProvider).deleteAccount(id),
                  ),
                ),
                _RulesSection.suppliers => SimpleNamedListCard(
                  entityKeyPrefix: 'suppliers',
                  title: l10n.incExpSectionSuppliers,
                  addLabel: l10n.incExpAddSupplier,
                  itemsAsync: ref.watch(suppliersProvider).whenData((rows) {
                    final counts = ref.watch(
                      referenceTransactionCountsProvider,
                    );
                    return [
                      for (final r in rows)
                        MergeReferenceItem(
                          id: r.id,
                          name: r.name,
                          transactionCount: counts.forSupplier(r.id),
                          locked: r.isSystemUnknown,
                        ),
                    ];
                  }),
                  onSave: (id, name) => ref
                      .read(incomeExpenseDaoProvider)
                      .saveSupplier(id: id, name: name),
                  onDelete: (id, label) => _confirmAndDelete(
                    label,
                    () => ref.read(incomeExpenseDaoProvider).deleteSupplier(id),
                  ),
                  onMerge: (sourceIds, targetId) => ref
                      .read(incomeExpenseDaoProvider)
                      .mergeSuppliers(
                        sourceIds: sourceIds,
                        targetId: targetId,
                        now: ref.read(clockProvider)(),
                      ),
                ),
                _RulesSection.providers => SimpleNamedListCard(
                  entityKeyPrefix: 'providers',
                  title: l10n.incExpSectionProviders,
                  addLabel: l10n.incExpAddProvider,
                  itemsAsync: ref.watch(providersListProvider).whenData((rows) {
                    final counts = ref.watch(
                      referenceTransactionCountsProvider,
                    );
                    return [
                      for (final r in rows)
                        MergeReferenceItem(
                          id: r.id,
                          name: r.name,
                          transactionCount: counts.forProvider(r.id),
                        ),
                    ];
                  }),
                  onSave: (id, name) => ref
                      .read(incomeExpenseDaoProvider)
                      .saveProvider(id: id, name: name),
                  onDelete: (id, label) => _confirmAndDelete(
                    label,
                    () => ref.read(incomeExpenseDaoProvider).deleteProvider(id),
                  ),
                  onMerge: (sourceIds, targetId) => ref
                      .read(incomeExpenseDaoProvider)
                      .mergeProviders(
                        sourceIds: sourceIds,
                        targetId: targetId,
                        now: ref.read(clockProvider)(),
                      ),
                ),
                _RulesSection.dropRules => _DropRulesCard(
                  onDelete: (id, label) => _confirmAndDelete(
                    label,
                    () => ref.read(incomeExpenseDaoProvider).deleteDropRule(id),
                  ),
                ),
                _RulesSection.mappingRules => _MappingRulesCard(
                  onDelete: (id, label) => _confirmAndDelete(
                    label,
                    () => ref
                        .read(incomeExpenseDaoProvider)
                        .deleteMappingRule(id),
                  ),
                ),
                _RulesSection.splitRules => _SplitRulesCard(
                  onDelete: (id, label) => _confirmAndDelete(
                    label,
                    () =>
                        ref.read(incomeExpenseDaoProvider).deleteSplitRule(id),
                  ),
                ),
              },
            ],
          ),
        ),
      ),
    );
  }
}

class _DropRulesCard extends ConsumerStatefulWidget {
  const _DropRulesCard({required this.onDelete});

  final Future<void> Function(int id, String label) onDelete;

  @override
  ConsumerState<_DropRulesCard> createState() => _DropRulesCardState();
}

class _DropRulesCardState extends ConsumerState<_DropRulesCard> {
  final TextEditingController _searchCtrl = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    final rulesAsync = ref.watch(dropRulesProvider);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Wrap(
              spacing: 8,
              runSpacing: 8,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Text(
                  l10n.incExpSectionDropRules,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                HelpInfoButton(
                  helpId: 'bank_statement_etl',
                  termLabel: l10n.incExpSectionDropRules,
                ),
                FilledButton.tonalIcon(
                  key: const Key('add_drop_rule_button'),
                  onPressed: () => showDialog<void>(
                    context: context,
                    builder: (_) => const DropRuleDialog(),
                  ),
                  icon: const Icon(Icons.add),
                  label: Text(l10n.incExpAddDropRule),
                ),
              ],
            ),
            const SizedBox(height: 10),
            SizedBox(
              width: 280,
              child: TextField(
                key: const Key('ref_drop_rules_search'),
                controller: _searchCtrl,
                decoration: InputDecoration(
                  isDense: true,
                  prefixIcon: const Icon(Icons.search, size: 18),
                  hintText: l10n.incExpRefSearchHint,
                  suffixIcon: _query.isNotEmpty
                      ? IconButton(
                          tooltip: l10n.commonClearSearch,
                          icon: const Icon(Icons.clear, size: 18),
                          onPressed: () {
                            _searchCtrl.clear();
                            setState(() => _query = '');
                          },
                        )
                      : null,
                ),
                onChanged: (v) => setState(() => _query = v),
              ),
            ),
            const SizedBox(height: 8),
            rulesAsync.when(
              loading: () => const LinearProgressIndicator(),
              error: (e, _) => Text(l10n.commonError(e.toString())),
              data: (rows) {
                final q = _query.trim().toLowerCase();
                final visible = [
                  for (final r in rows)
                    if (q.isEmpty ||
                        r.transactionTypePattern.toLowerCase().contains(q) ||
                        r.categoryPattern.toLowerCase().contains(q))
                      r,
                ];
                return Column(
                  children: [
                    for (final r in visible)
                      ListTile(
                        contentPadding: EdgeInsets.zero,
                        title: Wrap(
                          spacing: 8,
                          runSpacing: 4,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: [
                            Text(
                              r.transactionTypePattern,
                              style: r.isActive
                                  ? null
                                  : TextStyle(color: scheme.onSurfaceVariant),
                            ),
                            if (!r.isActive)
                              Chip(
                                visualDensity: VisualDensity.compact,
                                label: Text(l10n.incExpSplitInactiveBadge),
                              ),
                          ],
                        ),
                        subtitle: Text(
                          '${r.categoryPattern.isEmpty ? '*' : r.categoryPattern} • ${r.matchMode}',
                        ),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              key: ValueKey('edit_drop_rule_${r.id}'),
                              tooltip: l10n.incExpEditDropRule,
                              icon: const Icon(Icons.edit_outlined),
                              onPressed: () => showDialog<void>(
                                context: context,
                                builder: (_) => DropRuleDialog(existing: r),
                              ),
                            ),
                            IconButton(
                              key: ValueKey('delete_drop_rule_${r.id}'),
                              tooltip: l10n.commonDelete,
                              icon: const Icon(Icons.delete_outline),
                              onPressed: () => widget.onDelete(
                                r.id,
                                r.transactionTypePattern,
                              ),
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
    );
  }
}

class _MappingRulesCard extends ConsumerStatefulWidget {
  const _MappingRulesCard({required this.onDelete});

  final Future<void> Function(int id, String label) onDelete;

  @override
  ConsumerState<_MappingRulesCard> createState() => _MappingRulesCardState();
}

class _MappingRulesCardState extends ConsumerState<_MappingRulesCard> {
  final TextEditingController _searchCtrl = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    final rulesAsync = ref.watch(mappingRulesProvider);
    final accounts = ref.watch(accountsProvider).valueOrNull ?? const [];
    final suppliers = ref.watch(suppliersProvider).valueOrNull ?? const [];
    final providers = ref.watch(providersListProvider).valueOrNull ?? const [];
    final services = ref.watch(servicesProvider).valueOrNull ?? const [];
    final acctById = {for (final a in accounts) a.id: a.accountName};
    final suppById = {for (final s in suppliers) s.id: s.name};
    final provById = {for (final p in providers) p.id: p.name};
    final svcById = {for (final s in services) s.id: s.name};

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Wrap(
              spacing: 8,
              runSpacing: 8,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Text(
                  l10n.incExpSectionMappingRules,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                HelpInfoButton(
                  helpId: 'transaction_split_rules',
                  termLabel: l10n.incExpSectionMappingRules,
                ),
                FilledButton.tonalIcon(
                  key: const Key('add_mapping_rule_button'),
                  onPressed: suppliers.isEmpty || services.isEmpty
                      ? null
                      : () => showDialog<void>(
                          context: context,
                          builder: (_) => MappingRuleDialog(
                            accounts: accounts,
                            suppliers: suppliers,
                            providers: providers,
                            services: services,
                          ),
                        ),
                  icon: const Icon(Icons.add),
                  label: Text(l10n.incExpAddMappingRule),
                ),
              ],
            ),
            const SizedBox(height: 10),
            SizedBox(
              width: 280,
              child: TextField(
                key: const Key('ref_mapping_rules_search'),
                controller: _searchCtrl,
                decoration: InputDecoration(
                  isDense: true,
                  prefixIcon: const Icon(Icons.search, size: 18),
                  hintText: l10n.incExpRefSearchHint,
                  suffixIcon: _query.isNotEmpty
                      ? IconButton(
                          tooltip: l10n.commonClearSearch,
                          icon: const Icon(Icons.clear, size: 18),
                          onPressed: () {
                            _searchCtrl.clear();
                            setState(() => _query = '');
                          },
                        )
                      : null,
                ),
                onChanged: (v) => setState(() => _query = v),
              ),
            ),
            const SizedBox(height: 8),
            rulesAsync.when(
              loading: () => const LinearProgressIndicator(),
              error: (e, _) => Text(l10n.commonError(e.toString())),
              data: (rows) {
                final q = _query.trim().toLowerCase();
                final visible = [
                  for (final r in rows)
                    if (q.isEmpty ||
                        (suppById[r.supplierId] ?? '').toLowerCase().contains(
                          q,
                        ) ||
                        (svcById[r.serviceId] ?? '').toLowerCase().contains(
                          q,
                        ) ||
                        (r.transactionDetailsPattern ?? '')
                            .toLowerCase()
                            .contains(q) ||
                        (r.merchantNamePattern ?? '').toLowerCase().contains(q))
                      r,
                ];
                return Column(
                  children: [
                    for (final r in visible)
                      Builder(
                        builder: (context) {
                          final title =
                              '${suppById[r.supplierId] ?? ''} -> ${svcById[r.serviceId] ?? ''}';
                          return ListTile(
                            contentPadding: EdgeInsets.zero,
                            title: Wrap(
                              spacing: 8,
                              runSpacing: 4,
                              crossAxisAlignment: WrapCrossAlignment.center,
                              children: [
                                Text(
                                  title,
                                  style: r.isActive
                                      ? null
                                      : TextStyle(
                                          color: scheme.onSurfaceVariant,
                                        ),
                                ),
                                if (!r.isActive)
                                  Chip(
                                    visualDensity: VisualDensity.compact,
                                    label: Text(l10n.incExpSplitInactiveBadge),
                                  ),
                              ],
                            ),
                            subtitle: Text(
                              [
                                l10n.incExpRulePriorityBadge(r.priority),
                                if (r.accountId != null &&
                                    acctById.containsKey(r.accountId))
                                  l10n.incExpRuleAccountPrefix(
                                    acctById[r.accountId]!,
                                  ),
                                if (r.accountNumberPattern != null)
                                  l10n.incExpRuleAccountNumPrefix(
                                    r.accountNumberPattern!,
                                  ),
                                if (r.transactionDetailsPattern != null)
                                  l10n.incExpRuleDetailsPrefix(
                                    r.transactionDetailsPattern!,
                                  ),
                                if (r.merchantNamePattern != null)
                                  l10n.incExpRuleMerchantPrefix(
                                    r.merchantNamePattern!,
                                  ),
                                if (r.providerId != null &&
                                    provById.containsKey(r.providerId))
                                  l10n.incExpRuleProviderPrefix(
                                    provById[r.providerId]!,
                                  ),
                              ].join(' • '),
                            ),
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                IconButton(
                                  key: ValueKey('edit_mapping_rule_${r.id}'),
                                  tooltip: l10n.incExpEditMappingRule,
                                  icon: const Icon(Icons.edit_outlined),
                                  onPressed:
                                      suppliers.isEmpty || services.isEmpty
                                      ? null
                                      : () => showDialog<void>(
                                          context: context,
                                          builder: (_) => MappingRuleDialog(
                                            existing: r,
                                            accounts: accounts,
                                            suppliers: suppliers,
                                            providers: providers,
                                            services: services,
                                          ),
                                        ),
                                ),
                                IconButton(
                                  key: ValueKey('delete_mapping_rule_${r.id}'),
                                  tooltip: l10n.commonDelete,
                                  icon: const Icon(Icons.delete_outline),
                                  onPressed: () => widget.onDelete(r.id, title),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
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

class _SplitRulesCard extends ConsumerWidget {
  const _SplitRulesCard({required this.onDelete});

  final Future<void> Function(int id, String label) onDelete;

  String _mappingRuleLabel(
    TransactionMappingRuleRow rule,
    Map<int, String> suppById,
    Map<int, String> svcById,
  ) {
    final pattern =
        rule.transactionDetailsPattern ?? rule.merchantNamePattern ?? '';
    final suffix = pattern.isEmpty ? '' : ' ($pattern)';
    return '#${rule.id} ${suppById[rule.supplierId] ?? ''} -> ${svcById[rule.serviceId] ?? ''}$suffix';
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    final splitsAsync = ref.watch(splitRulesProvider);
    final mappingRules =
        ref.watch(mappingRulesProvider).valueOrNull ?? const [];
    final services = ref.watch(servicesProvider).valueOrNull ?? const [];
    final suppliers = ref.watch(suppliersProvider).valueOrNull ?? const [];
    final svcById = {for (final s in services) s.id: s.name};
    final suppById = {for (final s in suppliers) s.id: s.name};
    final mappingById = {for (final m in mappingRules) m.id: m};

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Wrap(
              spacing: 8,
              runSpacing: 8,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Text(
                  l10n.incExpSectionSplitRules,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                HelpInfoButton(
                  helpId: 'transaction_split_rules',
                  termLabel: l10n.incExpSectionSplitRules,
                ),
                FilledButton.tonalIcon(
                  key: const Key('add_split_rule_button'),
                  onPressed: mappingRules.isEmpty
                      ? null
                      : () => showDialog<void>(
                          context: context,
                          builder: (_) => SplitRuleDialog(
                            mappingRules: mappingRules,
                            services: services,
                            suppliers: suppliers,
                          ),
                        ),
                  icon: const Icon(Icons.add),
                  label: Text(l10n.incExpAddSplitRule),
                ),
              ],
            ),
            if (mappingRules.isEmpty) ...[
              const SizedBox(height: 8),
              Text(
                l10n.incExpSplitNeedMappingRule,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              ),
            ],
            const SizedBox(height: 12),
            splitsAsync.when(
              loading: () => const LinearProgressIndicator(),
              error: (e, _) => Text(l10n.commonError(e.toString())),
              data: (rows) => Column(
                children: [
                  for (final s in rows)
                    Builder(
                      builder: (context) {
                        final parent = mappingById[s.rule.mappingRuleId];
                        final parentLabel = parent != null
                            ? _mappingRuleLabel(parent, suppById, svcById)
                            : l10n.incExpSplitRuleFallbackLabel(
                                s.rule.mappingRuleId,
                              );
                        final rowTitle =
                            '$parentLabel @ ${AuFormatters.formatSignedAud(s.rule.matchAmount)}';
                        return ListTile(
                          contentPadding: EdgeInsets.zero,
                          title: Wrap(
                            spacing: 8,
                            runSpacing: 4,
                            crossAxisAlignment: WrapCrossAlignment.center,
                            children: [
                              Text(
                                rowTitle,
                                style: s.rule.isActive
                                    ? null
                                    : TextStyle(color: scheme.onSurfaceVariant),
                              ),
                              if (!s.rule.isActive)
                                Chip(
                                  visualDensity: VisualDensity.compact,
                                  label: Text(l10n.incExpSplitInactiveBadge),
                                ),
                            ],
                          ),
                          subtitle: Text(
                            [
                              for (final line in s.lines)
                                [
                                  svcById[line.serviceId] ??
                                      line.descriptionOverride ??
                                      '*',
                                  if (line.supplierIdOverride != null)
                                    '(${suppById[line.supplierIdOverride] ?? ''})',
                                  if (line.splitAmount != null)
                                    AuFormatters.formatSignedAud(
                                      line.splitAmount!,
                                    ),
                                ].join(' '),
                            ].join(' | '),
                          ),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                key: ValueKey('edit_split_rule_${s.rule.id}'),
                                tooltip: l10n.incExpEditSplitRule,
                                icon: const Icon(Icons.edit_outlined),
                                onPressed: mappingRules.isEmpty
                                    ? null
                                    : () => showDialog<void>(
                                        context: context,
                                        builder: (_) => SplitRuleDialog(
                                          existing: s,
                                          mappingRules: mappingRules,
                                          services: services,
                                          suppliers: suppliers,
                                        ),
                                      ),
                              ),
                              IconButton(
                                key: ValueKey('delete_split_rule_${s.rule.id}'),
                                tooltip: l10n.commonDelete,
                                icon: const Icon(Icons.delete_outline),
                                onPressed: () =>
                                    onDelete(s.rule.id, rowTitle),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
