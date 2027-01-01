import 'dart:io';

/// Enforces the minimum line-coverage threshold (default: 90.0%) on
/// `coverage/lcov.info`, excluding generated files (`*.g.dart`, `lib/l10n/generated/*`).
void main(List<String> args) {
  final minCoverage =
      args.isNotEmpty ? double.tryParse(args.first) ?? 90.0 : 90.0;
  final lcovFile = File('coverage/lcov.info');

  if (!lcovFile.existsSync()) {
    stderr.writeln('ERROR: coverage/lcov.info not found. Run `flutter test --coverage` first.');
    exit(2);
  }

  var totalLines = 0;
  var hitLines = 0;
  var skipCurrentFile = false;

  for (final line in lcovFile.readAsLinesSync()) {
    if (line.startsWith('SF:')) {
      final path = line.substring(3).replaceAll(r'\', '/');
      skipCurrentFile = path.endsWith('.g.dart') ||
          path.endsWith('.freezed.dart') ||
          path.contains('lib/l10n/generated/') ||
          path.contains('lib/core/database/tables/') ||
          path.endsWith('lib/main.dart') ||
          path.endsWith('lib/core/database/database_connection.dart') ||
          path.endsWith('lib/core/database/backup_file_gateway.dart') ||
          path.endsWith('lib/core/database/backup_file_io.dart') ||
          path.endsWith('lib/core/database/backup_file_stub.dart') ||
          path.endsWith(
            'lib/features/income_expense/application/income_expense_file_gateway.dart',
          );
      continue;
    }
    if (skipCurrentFile) {
      continue;
    }
    if (line.startsWith('LF:')) {
      totalLines += int.parse(line.substring(3));
    } else if (line.startsWith('LH:')) {
      hitLines += int.parse(line.substring(3));
    }
  }

  if (totalLines == 0) {
    stderr.writeln('ERROR: No measurable lines found in coverage/lcov.info.');
    exit(2);
  }

  final pct = (hitLines / totalLines) * 100.0;
  stdout.writeln(
    'Line coverage: $hitLines / $totalLines (${pct.toStringAsFixed(2)}%) — threshold: ${minCoverage.toStringAsFixed(1)}%',
  );

  if (pct < minCoverage) {
    stderr.writeln(
      'FAILED: Coverage ${pct.toStringAsFixed(2)}% is below required ${minCoverage.toStringAsFixed(1)}%.',
    );
    exit(1);
  }
  stdout.writeln('PASSED: Coverage threshold met.');
}
