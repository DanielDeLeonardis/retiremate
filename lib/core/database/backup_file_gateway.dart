import 'dart:convert';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'backup_file_stub.dart' if (dart.library.io) 'backup_file_io.dart';

/// Port interface for saving and picking JSON backup files across desktop,
/// mobile, and Web platforms.
abstract interface class BackupFileGateway {
  /// Prompts the user to save [jsonContent] under [suggestedFileName].
  /// Returns `true` if saved, or `false` if cancelled.
  Future<bool> saveJsonBackup({
    required String suggestedFileName,
    required String jsonContent,
  });

  /// Prompts the user to pick a `.json` backup file and returns its UTF-8
  /// contents, or `null` if cancelled.
  Future<String?> pickJsonBackup();
}

/// Cross-platform [BackupFileGateway] backed by `file_picker`.
class FilePickerBackupGateway implements BackupFileGateway {
  const FilePickerBackupGateway();

  @override
  Future<bool> saveJsonBackup({
    required String suggestedFileName,
    required String jsonContent,
  }) async {
    final bytes = Uint8List.fromList(utf8.encode(jsonContent));
    final path = await FilePicker.platform.saveFile(
      dialogTitle: suggestedFileName,
      fileName: suggestedFileName,
      type: FileType.custom,
      allowedExtensions: const ['json'],
      bytes: bytes,
    );
    if (kIsWeb) {
      return path != null;
    }
    if (path == null) {
      return false;
    }
    await writeBytesToPath(path, bytes);
    return true;
  }

  @override
  Future<String?> pickJsonBackup() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: const ['json'],
      withData: true,
    );
    if (result == null || result.files.isEmpty) {
      return null;
    }
    final picked = result.files.first;
    if (picked.bytes != null) {
      return utf8.decode(picked.bytes!);
    }
    final path = picked.path;
    if (path != null) {
      return readStringFromPath(path);
    }
    return null;
  }
}

final backupFileGatewayProvider = Provider<BackupFileGateway>((ref) {
  return const FilePickerBackupGateway();
});
