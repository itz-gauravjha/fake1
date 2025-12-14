import 'dart:convert';
import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables.dart';

part 'medicine_dao.g.dart';

@DriftAccessor(tables: [Medicines, SyncQueue])
class MedicineDao extends DatabaseAccessor<AppDatabase>
    with _$MedicineDaoMixin {
  MedicineDao(AppDatabase db) : super(db);

  // -----------------------------------------------------
  // INSERT MEDICINE + QUEUE FOR SYNC
  // -----------------------------------------------------
  Future<void> addMedicine(MedicinesCompanion data) async {
      // Insert locally
      await into(medicines).insert(data);

      // Add entry to SyncQueue for online sync
      await into(syncQueue).insert(
        SyncQueueCompanion.insert(
          syncTable: "medicines",
          rowGuid: data.guid.value,
          operation: "insert",
          payload: _buildPayload(data),
          timestamp: DateTime.now().toIso8601String(),
        ),
      );

      // (you duplicated addMedicine again, but I am not removing it)
      Future<void> addMedicine(MedicinesCompanion data) async {
        final pp = data.purchasePrice.value;
        final sp = data.sellingPrice.value;

        if (pp > sp) {
          throw Exception("Purchase price cannot be greater than selling price.");
        }

        await into(medicines).insert(data);

        await into(syncQueue).insert(
          SyncQueueCompanion.insert(
            syncTable: "medicines",
            rowGuid: data.guid.value,
            operation: "insert",
            payload: _buildPayload(data),
            timestamp: DateTime.now().toIso8601String(),
          ),
        );
      };
  }

  // -----------------------------------------------------
  // ✅ ADD THIS HERE (YOU REQUESTED ONLY THIS)
  // -----------------------------------------------------
  Future<List<Medicine>> getAllMedicines() {
    return select(medicines).get();
  }

  Stream<List<Medicine>> watchAllMedicines() {
    return select(medicines).watch();
  }
  // -----------------------------------------------------

  // DELETE MEDICINE
  Future<void> deleteMedicine(String guid) async {
    await (delete(medicines)..where((m) => m.guid.equals(guid))).go();

    await into(syncQueue).insert(
      SyncQueueCompanion.insert(
        syncTable: "medicines",
        rowGuid: guid,
        operation: "delete",
        payload: jsonEncode({"guid": guid}),
        timestamp: DateTime.now().toIso8601String(),
      ),
    );
  }
  Future<void> reduceStock({
    required String medicineName,
    required int soldQty,
  }) async {
    final query = select(medicines)
      ..where((m) => m.name.equals(medicineName));

    final medicine = await query.getSingleOrNull();
    if (medicine == null) return;

    final newQty = medicine.qty - soldQty;
    if (newQty < 0) return; // safety

    await (update(medicines)
          ..where((m) => m.guid.equals(medicine.guid)))
        .write(
      MedicinesCompanion(
        qty: Value(newQty),
        updatedAt: Value(DateTime.now().toIso8601String()),
      ),
    );

    // queue for sync
    await into(syncQueue).insert(
      SyncQueueCompanion.insert(
        syncTable: "medicines",
        rowGuid: medicine.guid,
        operation: "update",
        payload: jsonEncode({
          "guid": medicine.guid,
          "qty": newQty,
          "updated_at": DateTime.now().toIso8601String(),
        }),
        timestamp: DateTime.now().toIso8601String(),
      ),
    );
  }


  
  // UPDATE MEDICINE (your duplicated version kept)
  Future<void> updateMedicine(
      String guid,
      String name,
      int qty,
      String expiry,
      double purchasePrice,
      double sellingPrice,
      int gstPercent,
      String hsnCode,
    ) async {
      await (update(medicines)..where((m) => m.guid.equals(guid))).write(
        MedicinesCompanion(
          name: Value(name),
          qty: Value(qty),
          expiryDate: Value(expiry),
          purchasePrice: Value(purchasePrice),
          sellingPrice: Value(sellingPrice),
          gstPercent: Value(gstPercent as double),
          hsnCode: Value(hsnCode),
          updatedAt: Value(DateTime.now().toIso8601String()),
        ),
      );

      await into(syncQueue).insert(
        SyncQueueCompanion.insert(
          syncTable: "medicines",
          rowGuid: guid,
          operation: "update",
          payload: jsonEncode({
            "guid": guid,
            "name": name,
            "qty": qty,
            "expiry_date": expiry,
            "purchase_price": purchasePrice,
            "selling_price": sellingPrice,
            "gst_percent": gstPercent,
            "hsn_code": hsnCode,
            "updated_at": DateTime.now().toIso8601String(),
          }),
          timestamp: DateTime.now().toIso8601String(),
        ),
      );
  }

  // -----------------------------------------------------
  // BUILD PAYLOAD
  // -----------------------------------------------------
  static String _buildPayload(MedicinesCompanion data) {
    final map = {
      "guid": data.guid.value,
      "name": data.name.value,
      "batch_no": data.batchNo.value,
      "expiry_date": data.expiryDate.value,
      "qty": data.qty.value,
      "purchase_price": data.purchasePrice.value,
      "selling_price": data.sellingPrice.value,
      "gst_percent": data.gstPercent.value,
      "hsn_code": data.hsnCode.present ? data.hsnCode.value : null,
      "distributor_name": data.distributorName.present ? data.distributorName.value : null,
      "distributor_bill_no": data.distributorBillNo.present ? data.distributorBillNo.value : null,
      "product_added_time": data.productAddedTime.present ? data.productAddedTime.value : null,
      "updated_at": DateTime.now().toIso8601String(),
    };

    return jsonEncode(map);
  }

  Future<void> updateMedicineFields({required String guid, required String name, int? qty, required String expiryDate, double? purchasePrice, double? sellingPrice, double? gstPercent, String? hsnCode}) async {}
}
