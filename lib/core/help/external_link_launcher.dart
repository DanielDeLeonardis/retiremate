import 'package:url_launcher/url_launcher.dart';

/// Function signature matching `url_launcher`'s `launchUrl` for clean testing.
typedef UrlLauncherFn = Future<bool> Function(Uri uri, {LaunchMode mode});

/// Safely validates and opens curated authoritative HTTPS links in the user's
/// external browser.
class ExternalLinkLauncher {
  ExternalLinkLauncher({UrlLauncherFn? launcher})
      : _launcher = launcher ?? launchUrl;

  final UrlLauncherFn _launcher;

  /// Launches [rawUrl] only if it is a valid `https://` URI.
  Future<bool> openHttpsUrl(String rawUrl) async {
    final uri = Uri.tryParse(rawUrl);
    if (uri == null || uri.scheme != 'https' || uri.host.isEmpty) {
      return false;
    }
    return _launcher(uri, mode: LaunchMode.externalApplication);
  }
}
