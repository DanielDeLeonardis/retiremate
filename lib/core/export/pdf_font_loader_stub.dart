import 'dart:typed_data';

/// Stub fallback for non-IO platforms (Web) when `rootBundle` cannot load
/// local disk paths directly.
Future<Uint8List?> readLocalAssetBytes(String relativePath) async => null;
