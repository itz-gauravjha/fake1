import 'package:software/database/tables.dart';

import '../app_database.dart';
import 'package:drift/drift.dart';

part 'sync_dao.g.dart';

@DriftAccessor(tables: [SyncQueue])
class SyncDao extends DatabaseAccessor<AppDatabase> with _$SyncDaoMixin {
  SyncDao(AppDatabase db) : super(db);

  // Get all unsynced records
  Future<List<SyncQueueData>> getPending() {
    return (select(syncQueue)..where((tbl) => tbl.synced.equals(false))).get();
  }

  // Mark row as synced
  Future<void> markSynced(int id) async {
    await (update(syncQueue)..where((tbl) => tbl.id.equals(id))).write(
      const SyncQueueCompanion(
        synced: Value(true),
      ),
    );
  }

  Future getPendingSync() async {}
}
