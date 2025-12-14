import 'package:drift/drift.dart';

// --------------------------------------------------
// MEDICINES
// --------------------------------------------------
class Medicines extends Table {
  TextColumn get guid => text()(); // ❌ removed .unique()
  TextColumn get name => text()();
  TextColumn get batchNo => text()();
  TextColumn get expiryDate => text()();
  IntColumn get qty => integer()();

  RealColumn get purchasePrice => real()();
  RealColumn get sellingPrice => real()();
  RealColumn get gstPercent => real()();

  TextColumn get hsnCode => text().nullable()();
  TextColumn get distributorName => text().nullable()();
  TextColumn get distributorBillNo => text().nullable()();

  TextColumn get productAddedTime => text().nullable()();
  TextColumn get updatedAt => text()();

  BoolColumn get synced =>
      boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {guid};
}

// --------------------------------------------------
// SALES (INVOICES)
// --------------------------------------------------
class Sales extends Table {
  TextColumn get guid => text()(); // ❌ removed .unique()
  TextColumn get invoiceNo => text()();
  TextColumn get saleDateTime => text()();
  TextColumn get customerName => text().nullable()();

  RealColumn get total => real()();
  RealColumn get discount => real()();
  RealColumn get netAmount => real()();

  TextColumn get paymentMode => text()();
  TextColumn get updatedAt => text()();

  BoolColumn get synced =>
      boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {guid};
}

// --------------------------------------------------
// SALE ITEMS
// --------------------------------------------------
class SaleItems extends Table {
  TextColumn get guid => text()(); // ❌ removed .unique()
  TextColumn get saleGuid => text()();
  TextColumn get medicineGuid => text()();

  TextColumn get hsnCode => text()();
  IntColumn get qty => integer()();
  RealColumn get price => real()();
  RealColumn get gst => real()();
  RealColumn get total => real()();

  TextColumn get updatedAt => text()();

  BoolColumn get synced =>
      boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {guid};
}

// --------------------------------------------------
// SYNC QUEUE
// --------------------------------------------------
class SyncQueue extends Table {
  IntColumn get id => integer().autoIncrement()();

  TextColumn get syncTable => text()();
  TextColumn get rowGuid => text()();
  TextColumn get operation => text()();
  TextColumn get payload => text()();

  BoolColumn get synced =>
      boolean().withDefault(const Constant(false))();

  TextColumn get timestamp => text()();
}
