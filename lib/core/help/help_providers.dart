import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../interfaces/help_content_provider.dart';
import 'bundled_help_content_provider.dart';
import 'external_link_launcher.dart';

/// Provides the centralised Australian retirement glossary & help registry.
final helpContentProvider = Provider<HelpContentProvider>((ref) {
  return BundledHelpContentProvider();
});

/// Provides the validated HTTPS external browser launcher.
final externalLinkLauncherProvider = Provider<ExternalLinkLauncher>((ref) {
  return ExternalLinkLauncher();
});

/// Loads all glossary/help articles.
final allHelpArticlesProvider = FutureProvider<List<HelpArticle>>((ref) {
  return ref.watch(helpContentProvider).loadAllArticles();
});

/// Resolves a single help article by its stable [id].
final helpArticleByIdProvider = FutureProvider.family<HelpArticle?, String>((
  ref,
  id,
) {
  return ref.watch(helpContentProvider).getArticleById(id);
});
