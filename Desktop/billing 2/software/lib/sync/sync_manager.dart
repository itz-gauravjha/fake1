import 'dart:convert';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';
import '../database/app_database.dart';
import '../database/dao/sync_dao.dart';

class SyncManager {
  final AppDatabase db;
  late final SyncDao syncDao;

  SyncManager(this.db) {
    syncDao = SyncDao(db);
  }

  /// Start listening for network changes
  void start() {
    Connectivity().onConnectivityChanged.listen((status) {
      if (status != ConnectivityResult.none) {
        syncNow(); // internet is back
      }
    });
  }

  /// Sync all pending offline records to Django
  Future<void> syncNow() async {
    final pending = await syncDao.getPending();

    for (final item in pending) {
      final url =
          "https://software-vsg2.onrender.com/api/${item.syncTable}/";

      try {
        final response = await Dio().post(
          url,
          data: jsonDecode(item.payload),
        );

        if (response.statusCode == 200 ||
            response.statusCode == 201) {
          await syncDao.markSynced(item.id);
        }
      } catch (e) {
        print("Sync failed → $e");
      }
    }
  }
}
