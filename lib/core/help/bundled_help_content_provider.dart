import 'dart:convert';

import 'package:flutter/services.dart';

import '../interfaces/help_content_provider.dart';

/// Loads centralised Australian retirement glossary & contextual help entries
/// from bundled JSON resources.
class BundledHelpContentProvider implements HelpContentProvider {
  BundledHelpContentProvider({
    AssetBundle? bundle,
    this.assetPath = 'assets/data/help_glossary_en_AU.json',
  }) : _bundle = bundle ?? rootBundle;

  final AssetBundle _bundle;
  final String assetPath;

  List<HelpArticle>? _cache;

  /// Parses articles directly from a JSON string.
  static List<HelpArticle> parseJson(String rawJson) {
    final decoded = jsonDecode(rawJson) as Map<String, Object?>;
    final entries = decoded['entries']! as List<Object?>;
    final articles = <HelpArticle>[];

    for (final item in entries) {
      final map = item! as Map<String, Object?>;
      final linksRaw = (map['links'] as List<Object?>?) ?? const [];
      final links = <AuthoritativeLink>[
        for (final linkItem in linksRaw)
          () {
            final linkMap = linkItem! as Map<String, Object?>;
            return AuthoritativeLink(
              label: linkMap['label']! as String,
              source: linkMap['source']! as String,
              url: linkMap['url']! as String,
            );
          }(),
      ];

      articles.add(
        HelpArticle(
          id: map['id']! as String,
          term: map['term']! as String,
          category: map['category']! as String,
          shortSummary: map['shortSummary']! as String,
          detailedExplanation: map['detailedExplanation']! as String,
          links: List<AuthoritativeLink>.unmodifiable(links),
        ),
      );
    }

    return List<HelpArticle>.unmodifiable(articles);
  }

  @override
  Future<List<HelpArticle>> loadAllArticles() async {
    if (_cache != null) {
      return _cache!;
    }
    final raw = await _bundle.loadString(assetPath);
    _cache = parseJson(raw);
    return _cache!;
  }

  @override
  Future<HelpArticle?> getArticleById(String id) async {
    final articles = await loadAllArticles();
    for (final article in articles) {
      if (article.id == id) {
        return article;
      }
    }
    return null;
  }

  @override
  Future<List<HelpArticle>> searchArticles({
    String query = '',
    String? category,
  }) async {
    final articles = await loadAllArticles();
    final trimmed = query.trim().toLowerCase();

    return articles.where((article) {
      if (category != null &&
          category.isNotEmpty &&
          article.category != category) {
        return false;
      }
      if (trimmed.isEmpty) {
        return true;
      }
      return article.term.toLowerCase().contains(trimmed) ||
          article.shortSummary.toLowerCase().contains(trimmed) ||
          article.detailedExplanation.toLowerCase().contains(trimmed) ||
          article.category.toLowerCase().contains(trimmed);
    }).toList(growable: false);
  }
}
