import 'dart:typed_data';

Future<void> writeBytesToPath(String path, Uint8List bytes) async {
  // On Web, FilePicker.platform.saveFile handles the download directly via bytes.
}

Future<String?> readStringFromPath(String path) async {
  return null;
}
