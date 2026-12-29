import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:retiremate/core/help/bundled_help_content_provider.dart';
import 'package:retiremate/core/help/external_link_launcher.dart';
import 'package:url_launcher/url_launcher.dart';

class _FileAssetBundle extends CachingAssetBundle {
  @override
  Future<ByteData> load(String key) async {
    final bytes = await File(key).readAsBytes();
    return ByteData.sublistView(bytes);
  }
}

void main() {
  group('BundledHelpContentProvider', () {
    late BundledHelpContentProvider provider;

    setUp(() {
      provider = BundledHelpContentProvider(bundle: _FileAssetBundle());
    });

    test('loads Australian glossary entries and validates every HTTPS URL', () async {
      final articles = await provider.loadAllArticles();
      expect(articles.length, greaterThanOrEqualTo(10));

      // Verify cache hit.
      final cached = await provider.loadAllArticles();
      expect(identical(articles, cached), isTrue);

      for (final article in articles) {
        expect(article.id, isNotEmpty);
        expect(article.term, isNotEmpty);
        expect(article.links, isNotEmpty);
        for (final link in article.links) {
          expect(
            link.isValidHttps,
            isTrue,
            reason: 'Glossary link ${link.url} in ${article.id} must be HTTPS',
          );
        }
      }
    });

    test('looks up articles by ID and searches by query and category', () async {
      final tbc = await provider.getArticleById('transfer_balance_cap');
      expect(tbc, isNotNull);
      expect(tbc!.term, contains('Transfer Balance Cap'));
      expect(await provider.getArticleById('does_not_exist'), isNull);

      final franking = await provider.searchArticles(query: 'franking');
      expect(franking.map((a) => a.id), contains('franking_credits'));

      final superOnly = await provider.searchArticles(
        category: 'Superannuation',
      );
      expect(superOnly, isNotEmpty);
      expect(superOnly.every((a) => a.category == 'Superannuation'), isTrue);

      final empty = await provider.searchArticles(query: 'zzzz_no_match');
      expect(empty, isEmpty);
    });
  });

  group('ExternalLinkLauncher', () {
    test('launches valid HTTPS URLs and blocks non-HTTPS URLs', () async {
      Uri? launched;
      LaunchMode? usedMode;
      final launcher = ExternalLinkLauncher(
        launcher: (uri, {mode = LaunchMode.platformDefault}) async {
          launched = uri;
          usedMode = mode;
          return true;
        },
      );

      expect(await launcher.openHttpsUrl('https://www.ato.gov.au'), isTrue);
      expect(launched, Uri.parse('https://www.ato.gov.au'));
      expect(usedMode, LaunchMode.externalApplication);

      launched = null;
      expect(await launcher.openHttpsUrl('http://www.ato.gov.au'), isFalse);
      expect(await launcher.openHttpsUrl('javascript:alert(1)'), isFalse);
      expect(await launcher.openHttpsUrl(''), isFalse);
      expect(launched, isNull);
    });
  });
}
