import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app_database.dart';
import 'database_backup_service.dart';
import 'database_connection.dart';

/// Provides the application's singleton 3NF SQLite [AppDatabase].
///
/// Override this provider in tests with `AppDatabase(NativeDatabase.memory())`.
final appDatabaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase(openRetireMateDatabase());
  ref.onDispose(db.close);
  return db;
});

/// Provides the JSON backup and restore service for [AppDatabase].
final databaseBackupServiceProvider = Provider<DatabaseBackupService>((ref) {
  return DatabaseBackupService(ref.watch(appDatabaseProvider));
});

/// Streams the primary household profile, if configured.
final primaryHouseholdProvider = StreamProvider<HouseholdProfileRow?>((ref) {
  return ref.watch(appDatabaseProvider).watchPrimaryHousehold();
});

/// Streams household members belonging to the primary household.
final householdMembersProvider = StreamProvider<List<MemberRow>>((ref) {
  final household = ref.watch(primaryHouseholdProvider).valueOrNull;
  if (household == null) {
    return Stream.value(const []);
  }
  return ref.watch(appDatabaseProvider).watchMembersForHousehold(household.id);
});
