import 'dart:convert';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/backup_file_stub.dart'
    if (dart.library.io) '../../../core/database/backup_file_io.dart';
import '../../../core/interfaces/report_exporter.dart';

/// Picked file metadata and raw bytes returned by [IncomeExpenseFileGateway].
class PickedBinaryFile {
  const PickedBinaryFile({
    required this.name,
    required this.bytes,
  });

  final String name;
  final Uint8List bytes;

  String get asUtf8String => utf8.decode(bytes, allowMalformed: true);
}

/// Testable port interface for picking statement CSVs, legacy workbooks, and
/// saving exported reports across desktop, mobile, and Web.
abstract interface class IncomeExpenseFileGateway {
  Future<List<PickedBinaryFile>> pickCsvFiles({bool allowMultiple = true});

  Future<PickedBinaryFile?> pickXlsxFile();

  Future<bool> saveExportPayload(ExportPayload payload);
}

/// Cross-platform implementation backed by `file_picker`.
class FilePickerIncomeExpenseGateway implements IncomeExpenseFileGateway {
  const FilePickerIncomeExpenseGateway();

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

final incomeExpenseFileGatewayProvider = Provider<IncomeExpenseFileGateway>((
  ref,
) {
  return const FilePickerIncomeExpenseGateway();
});
