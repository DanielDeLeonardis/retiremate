import 'dart:convert';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../database/backup_file_stub.dart'
    if (dart.library.io) '../database/backup_file_io.dart';
import '../interfaces/report_exporter.dart';

/// Picked file metadata and raw bytes returned by [TabularFileGateway].
class PickedBinaryFile {
  const PickedBinaryFile({
    required this.name,
    required this.bytes,
  });

  final String name;
  final Uint8List bytes;

  String get asUtf8String => utf8.decode(bytes, allowMalformed: true);
}

/// Cross-feature testable port interface for picking tabular CSV/Excel files
/// and saving exported report payloads across desktop, mobile, and Web
/// (`TD-50`).
abstract interface class TabularFileGateway {
  Future<List<PickedBinaryFile>> pickCsvFiles({bool allowMultiple = true});

  Future<PickedBinaryFile?> pickXlsxFile();

  Future<bool> saveExportPayload(ExportPayload payload);
}

/// Cross-platform implementation backed by `file_picker`.
class FilePickerTabularFileGateway implements TabularFileGateway {
  const FilePickerTabularFileGateway();

  @override
  Future<List<PickedBinaryFile>> pickCsvFiles({
    bool allowMultiple = true,
  }) async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: const ['csv'],
      allowMultiple: allowMultiple,
      withData: true,
    );
    if (result == null || result.files.isEmpty) {
      return const [];
    }
    final picked = <PickedBinaryFile>[];
    for (final file in result.files) {
      final bytes = await _readPlatformBytes(file);
      if (bytes != null) {
        picked.add(PickedBinaryFile(name: file.name, bytes: bytes));
      }
    }
    return picked;
  }

  @override
  Future<PickedBinaryFile?> pickXlsxFile() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: const ['xlsx'],
      withData: true,
    );
    if (result == null || result.files.isEmpty) {
      return null;
    }
    final file = result.files.first;
    final bytes = await _readPlatformBytes(file);
    if (bytes == null) {
      return null;
    }
    return PickedBinaryFile(name: file.name, bytes: bytes);
  }

  @override
  Future<bool> saveExportPayload(ExportPayload payload) async {
    final ext = payload.fileName.split('.').last;
    final path = await FilePicker.platform.saveFile(
      dialogTitle: payload.fileName,
      fileName: payload.fileName,
      type: FileType.custom,
      allowedExtensions: [ext],
      bytes: payload.bytes,
    );
    if (kIsWeb) {
      return path != null;
    }
    if (path == null) {
      return false;
    }
    await writeBytesToPath(path, payload.bytes);
    return true;
  }

  Future<Uint8List?> _readPlatformBytes(PlatformFile file) async {
    if (file.bytes != null) {
      return file.bytes;
    }
    final path = file.path;
    if (path == null) {
      return null;
    }
    final text = await readStringFromPath(path);
    return text == null ? null : Uint8List.fromList(utf8.encode(text));
  }
}

/// Shared Riverpod provider for tabular CSV/Excel import & report export IO.
final tabularFileGatewayProvider = Provider<TabularFileGateway>((ref) {
  return const FilePickerTabularFileGateway();
});
