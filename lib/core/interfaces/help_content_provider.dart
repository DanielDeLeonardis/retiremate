/// Curated HTTPS link to an authoritative Australian website.
class AuthoritativeLink {
  const AuthoritativeLink({
    required this.label,
    required this.source,
    required this.url,
  });

  final String label;
  final String source;
  final String url;

  /// Returns `true` only when [url] is a valid `https://` URI with a host.
  bool get isValidHttps {
    final uri = Uri.tryParse(url);
    return uri != null && uri.scheme == 'https' && uri.host.isNotEmpty;
  }
}

/// Plain-English contextual help and glossary entry for a RetireMate term.
class HelpArticle {
  const HelpArticle({
    required this.id,
    required this.term,
    required this.category,
    required this.shortSummary,
    required this.detailedExplanation,
    this.links = const [],
  });

  final String id;
  final String term;
  final String category;
  final String shortSummary;
  final String detailedExplanation;
  final List<AuthoritativeLink> links;
}

/// Port interface serving localised contextual UI help, glossary entries, and
/// curated authoritative Australian HTTPS links.
abstract interface class HelpContentProvider {
  /// Loads all registered [HelpArticle] entries.
  Future<List<HelpArticle>> loadAllArticles();

  /// Finds an article by its stable [id], or `null` if not registered.
  Future<HelpArticle?> getArticleById(String id);

  /// Searches articles matching [query] and optional [category].
  Future<List<HelpArticle>> searchArticles({
    String query = '',
    String? category,
  });
}
