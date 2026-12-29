import 'dart:convert';
import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:xml/xml.dart';

/// Parsed sheet returned by [OoxmlWorkbookReader].
class OoxmlSheet {
  const OoxmlSheet({
    required this.name,
    required this.rows,
  });

  final String name;

  /// 0-indexed rows of cell values (`String`, `double`, `bool`, or `null`).
  final List<List<Object?>> rows;
}

/// Resilient pure-Dart OOXML (`.xlsx`) reader built on `archive` + `xml`.
///
/// Unlike `package:excel` (which throws on certain built-in `numFmtId` values
/// such as `43` found in Australian Government and legacy Excel workbooks),
/// this reader parses `workbook.xml`, `sharedStrings.xml`, and worksheet XML
/// directly, returning cached formula values and raw cell data reliably.
abstract final class OoxmlWorkbookReader {
  static final RegExp _cellRefPattern = RegExp(r'^([A-Z]+)(\d+)$');

  /// Decodes raw `.xlsx` bytes into a map of sheet name -> [OoxmlSheet].
  static Map<String, OoxmlSheet> readBytes(Uint8List bytes) {
    final archive = ZipDecoder().decodeBytes(bytes);
    final entries = <String, ArchiveFile>{
      for (final file in archive.files)
        if (file.isFile) _normalisePath(file.name): file,
    };

    final workbookFile = entries['xl/workbook.xml'];
    final relsFile = entries['xl/_rels/workbook.xml.rels'];
    if (workbookFile == null || relsFile == null) {
      throw const FormatException(
        'Invalid .xlsx archive: missing xl/workbook.xml or relationships.',
      );
    }

    final sharedStrings = _readSharedStrings(entries['xl/sharedStrings.xml']);
    final relTargets = _readRelationships(relsFile);
    final workbookDoc = XmlDocument.parse(_readUtf8(workbookFile));

    final result = <String, OoxmlSheet>{};
    for (final sheetEl in workbookDoc.findAllElements('sheet')) {
      final name = sheetEl.getAttribute('name');
      final relId = sheetEl.getAttribute('r:id') ?? sheetEl.getAttribute('id');
      if (name == null || relId == null) {
        continue;
      }
      final target = relTargets[relId];
      if (target == null) {
        continue;
      }
      final sheetPath = target.startsWith('/')
          ? _normalisePath(target.substring(1))
          : _normalisePath('xl/$target');
      final sheetFile = entries[sheetPath];
      if (sheetFile == null) {
        continue;
      }
      final rows = _parseWorksheet(_readUtf8(sheetFile), sharedStrings);
      result[name] = OoxmlSheet(name: name, rows: rows);
    }
    return Map<String, OoxmlSheet>.unmodifiable(result);
  }

  /// Converts an Excel 1900-system serial date number into a UTC [DateTime].
  static DateTime excelSerialToDate(double serial) {
    // Excel erroneously treats 1900 as a leap year (day 60 = 29 Feb 1900),
    // so serial 1 = 1900-01-01 corresponds to epoch 1899-12-30 for dates >= 61.
    final wholeDays = serial.floor();
    final adjustedDays = wholeDays >= 60 ? wholeDays : wholeDays + 1;
    return DateTime.utc(1899, 12, 30).add(Duration(days: adjustedDays));
  }

  static String _normalisePath(String raw) {
    return raw.replaceAll(r'\', '/').replaceFirst(RegExp(r'^/'), '');
  }

  static String _readUtf8(ArchiveFile file) {
    final content = file.content as List<int>;
    return utf8.decode(content, allowMalformed: true);
  }

  static List<String> _readSharedStrings(ArchiveFile? file) {
    if (file == null) {
      return const [];
    }
    final doc = XmlDocument.parse(_readUtf8(file));
    final strings = <String>[];
    for (final si in doc.findAllElements('si')) {
      final buffer = StringBuffer();
      for (final t in si.findAllElements('t')) {
        buffer.write(t.innerText);
      }
      strings.add(buffer.toString());
    }
    return strings;
  }

  static Map<String, String> _readRelationships(ArchiveFile file) {
    final doc = XmlDocument.parse(_readUtf8(file));
    final map = <String, String>{};
    for (final rel in doc.findAllElements('Relationship')) {
      final id = rel.getAttribute('Id');
      final target = rel.getAttribute('Target');
      if (id != null && target != null) {
        map[id] = target;
      }
    }
    return map;
  }

  static List<List<Object?>> _parseWorksheet(
    String xmlText,
    List<String> sharedStrings,
  ) {
    final doc = XmlDocument.parse(xmlText);
    final rowsByIndex = <int, Map<int, Object?>>{};
    var maxRowIdx = -1;
    var maxColIdx = -1;

    for (final rowEl in doc.findAllElements('row')) {
      final rowAttr = rowEl.getAttribute('r');
      final fallbackRow = maxRowIdx + 1;
      final rowIdx = rowAttr != null ? (int.parse(rowAttr) - 1) : fallbackRow;
      if (rowIdx > maxRowIdx) {
        maxRowIdx = rowIdx;
      }
      final rowMap = rowsByIndex.putIfAbsent(rowIdx, () => <int, Object?>{});

      var nextCol = 0;
      for (final cellEl in rowEl.findElements('c')) {
        final ref = cellEl.getAttribute('r');
        final colIdx = ref != null ? _columnIndexFromRef(ref) : nextCol;
        nextCol = colIdx + 1;
        if (colIdx > maxColIdx) {
          maxColIdx = colIdx;
        }
        rowMap[colIdx] = _readCellValue(cellEl, sharedStrings);
      }
    }

    if (maxRowIdx < 0 || maxColIdx < 0) {
      return const [];
    }

    return List<List<Object?>>.unmodifiable([
      for (var r = 0; r <= maxRowIdx; r++)
        List<Object?>.unmodifiable([
          for (var c = 0; c <= maxColIdx; c++) rowsByIndex[r]?[c],
        ]),
    ]);
  }

  static int _columnIndexFromRef(String ref) {
    final match = _cellRefPattern.firstMatch(ref);
    if (match == null) {
      return 0;
    }
    final letters = match.group(1)!;
    var index = 0;
    for (var i = 0; i < letters.length; i++) {
      index = index * 26 + (letters.codeUnitAt(i) - 64);
    }
    return index - 1;
  }

  static Object? _readCellValue(
    XmlElement cellEl,
    List<String> sharedStrings,
  ) {
    final type = cellEl.getAttribute('t');
    if (type == 'inlineStr') {
      final buffer = StringBuffer();
      for (final t in cellEl.findAllElements('t')) {
        buffer.write(t.innerText);
      }
      return buffer.toString();
    }

    final vEl = cellEl.findElements('v').firstOrNull;
    if (vEl == null) {
      return null;
    }
    final raw = vEl.innerText;
    return switch (type) {
      's' => () {
          final idx = int.tryParse(raw);
          if (idx != null && idx >= 0 && idx < sharedStrings.length) {
            return sharedStrings[idx];
          }
          return raw;
        }(),
      'b' => raw == '1',
      'str' || 'e' => raw,
      _ => double.tryParse(raw) ?? raw,
    };
  }
}
