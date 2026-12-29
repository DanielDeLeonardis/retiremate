import 'dart:convert';
import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:retiremate/core/import/ooxml_workbook_reader.dart';

Uint8List _buildTestXlsx(Map<String, String> entries) {
  final archive = Archive();
  for (final e in entries.entries) {
    final bytes = utf8.encode(e.value);
    archive.addFile(ArchiveFile(e.key, bytes.length, bytes));
  }
  return Uint8List.fromList(ZipEncoder().encode(archive));
}

void main() {
  group('OoxmlWorkbookReader', () {
    test('parses shared strings, numbers, booleans, inline strings, formulas, and sparse cells', () {
      final bytes = _buildTestXlsx({
        'xl/workbook.xml': '''
<?xml version="1.0" encoding="UTF-8"?>
<workbook xmlns:r="http://schemas.openxmlformats.org/officeDocument/2006/relationships">
  <sheets>
    <sheet name="Summary" sheetId="1" r:id="rId1"/>
    <sheet name="EmptySheet" sheetId="2" r:id="rId2"/>
  </sheets>
</workbook>
''',
        'xl/_rels/workbook.xml.rels': '''
<?xml version="1.0" encoding="UTF-8"?>
<Relationships>
  <Relationship Id="rId1" Target="worksheets/sheet1.xml"/>
  <Relationship Id="rId2" Target="/xl/worksheets/sheet2.xml"/>
</Relationships>
''',
        'xl/sharedStrings.xml': '''
<?xml version="1.0" encoding="UTF-8"?>
<sst>
  <si><t>Category</t></si>
  <si><r><t>Amount</t></r><r><t> (AUD)</t></r></si>
</sst>
''',
        'xl/worksheets/sheet1.xml': '''
<?xml version="1.0" encoding="UTF-8"?>
<worksheet>
  <sheetData>
    <row r="1">
      <c r="A1" t="s"><v>0</v></c>
      <c r="B1" t="s"><v>1</v></c>
      <c r="C1" t="inlineStr"><is><t>Inline Label</t></is></c>
      <c r="D1" t="b"><v>1</v></c>
      <c r="E1" t="str"><v>FormulaText</v></c>
    </row>
    <row r="3">
      <c r="A3"><v>42.5</v></c>
      <c r="C3"><f>A3*2</f><v>85</v></c>
      <c r="AA3"><v>99</v></c>
      <c r="AB3"/>
    </row>
  </sheetData>
</worksheet>
''',
        'xl/worksheets/sheet2.xml': '''
<?xml version="1.0" encoding="UTF-8"?>
<worksheet><sheetData/></worksheet>
''',
      });

      final sheets = OoxmlWorkbookReader.readBytes(bytes);
      expect(sheets.keys, containsAll(['Summary', 'EmptySheet']));
      expect(sheets['EmptySheet']!.rows, isEmpty);

      final summary = sheets['Summary']!;
      expect(summary.rows.length, 3);
      expect(summary.rows[0][0], 'Category');
      expect(summary.rows[0][1], 'Amount (AUD)');
      expect(summary.rows[0][2], 'Inline Label');
      expect(summary.rows[0][3], isTrue);
      expect(summary.rows[0][4], 'FormulaText');
      expect(summary.rows[1][0], isNull);
      expect(summary.rows[2][0], 42.5);
      expect(summary.rows[2][2], 85.0);
      expect(summary.rows[2][26], 99.0);
      expect(summary.rows[2][27], isNull);
    });

    test('converts Excel 1900-system serial dates accurately', () {
      // 2026-07-01 in Excel 1900 date system is serial 46204.
      expect(
        OoxmlWorkbookReader.excelSerialToDate(46204),
        DateTime.utc(2026, 7, 1),
      );
      // Pre-leap-bug date: serial 1 = 1900-01-01.
      expect(
        OoxmlWorkbookReader.excelSerialToDate(1),
        DateTime.utc(1900, 1, 1),
      );
    });

    test('throws FormatException when workbook XML or relationships are missing', () {
      final invalid = _buildTestXlsx({'dummy.txt': 'hello'});
      expect(
        () => OoxmlWorkbookReader.readBytes(invalid),
        throwsA(isA<FormatException>()),
      );
    });
  });
}
