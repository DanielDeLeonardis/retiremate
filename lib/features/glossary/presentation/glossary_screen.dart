import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/help/help_providers.dart';
import '../../../core/interfaces/help_content_provider.dart';
import '../../../l10n/generated/app_localizations.dart';

/// Searchable Australian Retirement Glossary & Help Centre backed by
/// [HelpContentProvider].
class GlossaryScreen extends ConsumerStatefulWidget {
  const GlossaryScreen({super.key});

  @override
  ConsumerState<GlossaryScreen> createState() => _GlossaryScreenState();
}

class _GlossaryScreenState extends ConsumerState<GlossaryScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _query = '';
  String? _selectedCategory;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final articlesAsync = ref.watch(allHelpArticlesProvider);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.glossaryTitle)),
      body: articlesAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) => Center(child: Text(l10n.commonError(err.toString()))),
        data: (articles) {
          final categories = articles.map((a) => a.category).toSet().toList()
            ..sort();
          final queryLower = _query.trim().toLowerCase();
          final filtered = articles.where((article) {
            if (_selectedCategory != null &&
                article.category != _selectedCategory) {
              return false;
            }
            if (queryLower.isEmpty) {
              return true;
            }
            return article.term.toLowerCase().contains(queryLower) ||
                article.shortSummary.toLowerCase().contains(queryLower) ||
                article.detailedExplanation.toLowerCase().contains(queryLower) ||
                article.category.toLowerCase().contains(queryLower);
          }).toList(growable: false);

          return Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1024),
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
                    child: TextField(
                      controller: _searchController,
                      decoration: InputDecoration(
                        prefixIcon: const Icon(Icons.search),
                        hintText: l10n.glossarySearchHint,
                        suffixIcon: _query.isNotEmpty
                            ? IconButton(
                                tooltip: l10n.commonClearSearch,
                                icon: const Icon(Icons.clear),
                                onPressed: () {
                                  _searchController.clear();
                                  setState(() => _query = '');
                                },
                              )
                            : null,
                      ),
                      onChanged: (value) => setState(() => _query = value),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 4,
                    ),
                    child: SizedBox(
                      width: double.infinity,
                      child: Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          FilterChip(
                            label: Text(l10n.glossaryAllCategories),
                            selected: _selectedCategory == null,
                            onSelected: (_) =>
                                setState(() => _selectedCategory = null),
                          ),
                          for (final cat in categories)
                            FilterChip(
                              label: Text(cat),
                              selected: _selectedCategory == cat,
                              onSelected: (selected) => setState(
                                () => _selectedCategory = selected ? cat : null,
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 4, 20, 4),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        l10n.glossaryResultCount(
                          filtered.length,
                          articles.length,
                        ),
                        key: const Key('glossary_result_count'),
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: Theme.of(context)
                                  .colorScheme
                                  .onSurfaceVariant,
                            ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Expanded(
                    child: filtered.isEmpty
                        ? Center(child: Text(l10n.glossaryNoResults))
                        : ListView.separated(
                            padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
                            itemCount: filtered.length,
                            separatorBuilder: (_, _) =>
                                const SizedBox(height: 12),
                            itemBuilder: (context, index) {
                              return _GlossaryArticleCard(
                                article: filtered[index],
                              );
                            },
                          ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _GlossaryArticleCard extends ConsumerWidget {
  const _GlossaryArticleCard({required this.article});

  final HelpArticle article;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Wrap(
              spacing: 10,
              runSpacing: 6,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Text(
                  article.term,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                ),
                Chip(
                  visualDensity: VisualDensity.compact,
                  label: Text(article.category),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              article.shortSummary,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
            ),
            const SizedBox(height: 6),
            Text(
              article.detailedExplanation,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            if (article.links.isNotEmpty) ...[
              const SizedBox(height: 12),
              Text(
                l10n.glossaryAuthoritativeLinks,
                style: Theme.of(context).textTheme.labelLarge,
              ),
              const SizedBox(height: 6),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final link in article.links)
                    ActionChip(
                      avatar: const Icon(Icons.open_in_new, size: 16),
                      label: Text('${link.label} (${link.source})'),
                      onPressed: () async {
                        final launcher = ref.read(externalLinkLauncherProvider);
                        final ok = await launcher.openHttpsUrl(link.url);
                        if (!ok && context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                l10n.glossaryLinkLaunchFailed(link.url),
                              ),
                            ),
                          );
                        }
                      },
                    ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}
