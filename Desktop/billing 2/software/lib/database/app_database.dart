import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import 'tables.dart';
import 'dao/medicine_dao.dart';
import 'dao/invoice_dao.dart';

part 'app_database.g.dart';

@DriftDatabase(
  tables: [
    Medicines,
    Sales,
    SaleItems,
    SyncQueue,
  ],
  daos: [
    MedicineDao,
    InvoiceDao,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dir = await getApplicationDocumentsDirectory();
    final dbPath = p.join(dir.path, "billing_local.db");

    return NativeDatabase(
      File(dbPath),
      logStatements: false, // Change to true for debugging SQL
    );
  });
}
