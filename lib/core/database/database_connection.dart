import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

/// Opens the persistent RetireMate Drift SQLite database.
///
/// Uses native SQLite on Windows, Linux, macOS, Android, and iOS, and SQLite
/// WASM (`IndexedDB` / `OPFS`) on Web.
QueryExecutor openRetireMateDatabase({String name = 'retiremate'}) {
  return driftDatabase(
    name: name,
    web: DriftWebOptions(
      sqlite3Wasm: Uri.parse('sqlite3.wasm'),
      driftWorker: Uri.parse('drift_worker.js'),
    ),
  );
}
