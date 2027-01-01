import 'dart:io';
import 'dart:typed_data';

/// Reads an asset file directly from disk during pure-Dart IO unit tests where
/// Flutter's `rootBundle` may not be initialised.
Future<Uint8List?> readLocalAssetBytes(String relativePath) async {
  final file = File(relativePath);
  if (!await file.exists()) {
    return null;
  }
  return file.readAsBytes();
}
