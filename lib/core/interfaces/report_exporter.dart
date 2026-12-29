import 'dart:typed_data';

/// Supported report export formats across RetireMate modules.
enum ExportFormat { csv, pdf, excel }

/// Generic tabular export request passed to a [ReportExporter].
class ReportExportRequest {
  const ReportExportRequest({
    required this.title,
    required this.headers,
    required this.rows,
    this.subtitle,
  });

  final String title;
  final String? subtitle;
  final List<String> headers;
  final List<List<Object?>> rows;
}

/// Binary payload produced by a [ReportExporter].
class ExportPayload {
  const ExportPayload({
    required this.fileName,
    required this.mimeType,
    required this.bytes,
  });

  final String fileName;
  final String mimeType;
  final Uint8List bytes;
}

/// Port interface for exporting summaries, tax reports, and simulation tables.
abstract interface class ReportExporter {
  ExportFormat get format;

  Future<ExportPayload> export(ReportExportRequest request);
}
