import 'dart:convert';
import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:csv/csv.dart';
import 'package:flutter/foundation.dart' show visibleForTesting;
import 'package:flutter/services.dart' show rootBundle;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../interfaces/report_exporter.dart';
import 'pdf_font_loader_stub.dart'
    if (dart.library.io) 'pdf_font_loader_io.dart';

/// Shared Riverpod provider registering CSV, PDF, and Excel tabular report
/// exporters across all RetireMate modules (`TD-50`).
final reportExportersProvider =
    Provider<Map<ExportFormat, ReportExporter>>((ref) {
  return const {
    ExportFormat.csv: CsvReportExporter(),
    ExportFormat.pdf: PdfReportExporter(),
    ExportFormat.excel: ExcelReportExporter(),
  };
});

/// Sanitises [title] into a portable lowercase filename stem.
String _safeStem(String title) {
  final stem = title
      .toLowerCase()
      .replaceAll(RegExp(r'[^a-z0-9]+'), '_')
      .replaceAll(RegExp(r'^_+|_+$'), '');
  return stem.isEmpty ? 'retiremate_report' : stem;
}

String _formatCell(Object? value) {
  if (value == null) return '';
  if (value is double) return value.toStringAsFixed(2);
  return value.toString();
}

/// Normalises common non-ASCII Unicode punctuation and diacritics (`–`, `—`,
/// smart quotes, bullets, ellipses, non-breaking spaces) to crisp ASCII
/// equivalents when falling back to built-in Type1 Helvetica.
@visibleForTesting
String toPdfAsciiFallback(String input) {
  final normalised = input
      .replaceAll('\u2013', '-')
      .replaceAll('\u2014', '-')
      .replaceAll('\u2018', "'")
      .replaceAll('\u2019', "'")
      .replaceAll('\u201C', '"')
      .replaceAll('\u201D', '"')
      .replaceAll('\u2022', '*')
      .replaceAll('\u2026', '...')
      .replaceAll('\u00A0', ' ');
  final buf = StringBuffer();
  for (final rune in normalised.runes) {
    if (rune >= 0x20 && rune <= 0x7E) {
      buf.writeCharCode(rune);
    } else if (rune == 0x0A || rune == 0x0D || rune == 0x09) {
      buf.writeCharCode(rune);
    } else {
      buf.write(switch (rune) {
        0x00E0 || 0x00E1 || 0x00E2 || 0x00E3 || 0x00E4 || 0x00E5 => 'a',
        0x00E8 || 0x00E9 || 0x00EA || 0x00EB => 'e',
        0x00EC || 0x00ED || 0x00EE || 0x00EF => 'i',
        0x00F2 || 0x00F3 || 0x00F4 || 0x00F5 || 0x00F6 => 'o',
        0x00F9 || 0x00FA || 0x00FB || 0x00FC => 'u',
        0x00C0 || 0x00C1 || 0x00C2 || 0x00C3 || 0x00C4 || 0x00C5 => 'A',
        0x00C8 || 0x00C9 || 0x00CA || 0x00CB => 'E',
        0x00CC || 0x00CD || 0x00CE || 0x00CF => 'I',
        0x00D2 || 0x00D3 || 0x00D4 || 0x00D5 || 0x00D6 => 'O',
        0x00D9 || 0x00DA || 0x00DB || 0x00DC => 'U',
        _ => '?',
      });
    }
  }
  return buf.toString();
}

/// Loads the bundled Apache-2.0 Roboto Regular & Bold TrueType fonts (`TD-52`)
/// so exported PDFs render native Unicode cleanly without `Helvetica` warnings.
typedef PdfFontPairLoader = Future<({pw.Font base, pw.Font bold})?> Function();

/// Exports tabular reports as UTF-8 CSV (`ExportFormat.csv`).
class CsvReportExporter implements ReportExporter {
  const CsvReportExporter();

  @override
  ExportFormat get format => ExportFormat.csv;

  @override
  Future<ExportPayload> export(ReportExportRequest request) async {
    final table = <List<dynamic>>[
      request.headers,
      for (final row in request.rows) [for (final cell in row) _formatCell(cell)],
    ];
    final csvText = const ListToCsvConverter().convert(table);
    return ExportPayload(
      fileName: '${_safeStem(request.title)}.csv',
      mimeType: 'text/csv',
      bytes: Uint8List.fromList(utf8.encode(csvText)),
    );
  }
}

/// Exports tabular reports as landscape A4 PDF documents (`ExportFormat.pdf`)
/// embedded with Unicode-capable Roboto TrueType fonts (`TD-52`).
class PdfReportExporter implements ReportExporter {
  const PdfReportExporter({this.fontLoader});

  final PdfFontPairLoader? fontLoader;

  static const String _regularAssetPath = 'assets/fonts/Roboto-Regular.ttf';
  static const String _boldAssetPath = 'assets/fonts/Roboto-Bold.ttf';

  static ({pw.Font base, pw.Font bold})? _cachedFonts;

  @override
  ExportFormat get format => ExportFormat.pdf;

  static Future<ByteData?> _loadFontBytes(String assetPath) async {
    try {
      return await rootBundle.load(assetPath);
    } on Object {
      final bytes = await readLocalAssetBytes(assetPath);
      if (bytes == null) return null;
      return ByteData.sublistView(bytes);
    }
  }

  static Future<({pw.Font base, pw.Font bold})?> _defaultFontLoader() async {
    final cached = _cachedFonts;
    if (cached != null) return cached;
    final regularData = await _loadFontBytes(_regularAssetPath);
    final boldData = await _loadFontBytes(_boldAssetPath);
    if (regularData == null || boldData == null) {
      return null;
    }
    final pair = (
      base: pw.Font.ttf(regularData),
      bold: pw.Font.ttf(boldData),
    );
    _cachedFonts = pair;
    return pair;
  }

  @override
  Future<ExportPayload> export(ReportExportRequest request) async {
    final fonts = fontLoader != null
        ? await fontLoader!()
        : await _defaultFontLoader();
    final hasUnicodeFont = fonts != null;
    String renderText(String input) =>
        hasUnicodeFont ? input : toPdfAsciiFallback(input);

    final doc = pw.Document(
      theme: fonts != null
          ? pw.ThemeData.withFont(base: fonts.base, bold: fonts.bold)
          : null,
    );
    doc.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4.landscape,
        margin: const pw.EdgeInsets.all(24),
        build: (context) => [
          pw.Text(
            renderText(request.title),
            style: const pw.TextStyle(
              fontSize: 16,
              fontWeight: pw.FontWeight.bold,
            ),
          ),
          if (request.subtitle != null && request.subtitle!.isNotEmpty) ...[
            pw.SizedBox(height: 4),
            pw.Text(
              renderText(request.subtitle!),
              style: const pw.TextStyle(fontSize: 10, color: PdfColors.grey700),
            ),
          ],
          pw.SizedBox(height: 12),
          pw.TableHelper.fromTextArray(
            headers: [for (final h in request.headers) renderText(h)],
            data: [
              for (final row in request.rows)
                [for (final cell in row) renderText(_formatCell(cell))],
            ],
            headerStyle: const pw.TextStyle(
              fontSize: 8,
              fontWeight: pw.FontWeight.bold,
              color: PdfColors.white,
            ),
            headerDecoration: const pw.BoxDecoration(
              color: PdfColor.fromInt(0xFF006A6A),
            ),
            cellStyle: const pw.TextStyle(fontSize: 8),
            cellPadding: const pw.EdgeInsets.symmetric(
              horizontal: 4,
              vertical: 3,
            ),
          ),
        ],
      ),
    );

    final bytes = await doc.save();
    return ExportPayload(
      fileName: '${_safeStem(request.title)}.pdf',
      mimeType: 'application/pdf',
      bytes: Uint8List.fromList(bytes),
    );
  }
}

/// Exports tabular reports as standards-compliant pure-Dart OOXML `.xlsx`
/// workbooks (`ExportFormat.excel`) built with `archive`, avoiding third-party
/// `package:excel` `numFmtId` issues.
class ExcelReportExporter implements ReportExporter {
  const ExcelReportExporter();

  @override
  ExportFormat get format => ExportFormat.excel;

  @override
  Future<ExportPayload> export(ReportExportRequest request) async {
    final sheetXml = StringBuffer()
      ..writeln('<?xml version="1.0" encoding="UTF-8" standalone="yes"?>')
      ..writeln(
        '<worksheet xmlns="http://schemas.openxmlformats.org/spreadsheetml/2006/main">',
      )
      ..writeln('<sheetData>');

    void writeRow(int rowNum, List<Object?> cells) {
      sheetXml.write('<row r="$rowNum">');
      for (var c = 0; c < cells.length; c++) {
        final colRef = '${_colLetters(c)}$rowNum';
        final val = cells[c];
        if (val == null) {
          continue;
        }
        if (val is num) {
          sheetXml.write('<c r="$colRef"><v>$val</v></c>');
        } else {
          final escaped = _xmlEscape(val.toString());
          sheetXml.write(
            '<c r="$colRef" t="inlineStr"><is><t>$escaped</t></is></c>',
          );
        }
      }
      sheetXml.writeln('</row>');
    }

    writeRow(1, request.headers);
    for (var i = 0; i < request.rows.length; i++) {
      writeRow(i + 2, request.rows[i]);
    }
    sheetXml
      ..writeln('</sheetData>')
      ..writeln('</worksheet>');

    const contentTypesXml = '''
<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
<Types xmlns="http://schemas.openxmlformats.org/package/2006/content-types">
  <Default Extension="rels" ContentType="application/vnd.openxmlformats-package.relationships+xml"/>
  <Default Extension="xml" ContentType="application/xml"/>
  <Override PartName="/xl/workbook.xml" ContentType="application/vnd.openxmlformats-officedocument.spreadsheetml.sheet.main+xml"/>
  <Override PartName="/xl/worksheets/sheet1.xml" ContentType="application/vnd.openxmlformats-officedocument.spreadsheetml.worksheet+xml"/>
</Types>''';

    const rootRelsXml = '''
<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
<Relationships xmlns="http://schemas.openxmlformats.org/officeDocument/2006/relationships">
  <Relationship Id="rId1" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/officeDocument" Target="xl/workbook.xml"/>
</Relationships>''';

    const workbookXml = '''
<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
<workbook xmlns="http://schemas.openxmlformats.org/spreadsheetml/2006/main" xmlns:r="http://schemas.openxmlformats.org/officeDocument/2006/relationships">
  <sheets>
    <sheet name="Report" sheetId="1" r:id="rId1"/>
  </sheets>
</workbook>''';

    const workbookRelsXml = '''
<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
<Relationships xmlns="http://schemas.openxmlformats.org/officeDocument/2006/relationships">
  <Relationship Id="rId1" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/worksheet" Target="worksheets/sheet1.xml"/>
</Relationships>''';

    final archive = Archive();
    void addXml(String path, String xml) {
      final bytes = utf8.encode(xml.trim());
      archive.addFile(ArchiveFile(path, bytes.length, bytes));
    }

    addXml('[Content_Types].xml', contentTypesXml);
    addXml('_rels/.rels', rootRelsXml);
    addXml('xl/workbook.xml', workbookXml);
    addXml('xl/_rels/workbook.xml.rels', workbookRelsXml);
    addXml('xl/worksheets/sheet1.xml', sheetXml.toString());

    final bytes = Uint8List.fromList(ZipEncoder().encode(archive));
    return ExportPayload(
      fileName: '${_safeStem(request.title)}.xlsx',
      mimeType:
          'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
      bytes: bytes,
    );
  }

  static String _colLetters(int index) {
    var n = index + 1;
    final buffer = StringBuffer();
    while (n > 0) {
      final rem = (n - 1) % 26;
      buffer.writeCharCode(65 + rem);
      n = (n - 1) ~/ 26;
    }
    return buffer.toString().split('').reversed.join();
  }

  static String _xmlEscape(String input) {
    return input
        .replaceAll('&', '&amp;')
        .replaceAll('<', '&lt;')
        .replaceAll('>', '&gt;')
        .replaceAll('"', '&quot;')
        .replaceAll("'", '&apos;');
  }
}
