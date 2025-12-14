import 'package:drift/drift.dart';
import '../app_database.dart';
import '../tables.dart';

part 'invoice_dao.g.dart';

@DriftAccessor(tables: [Sales, SaleItems])
class InvoiceDao extends DatabaseAccessor<AppDatabase>
    with _$InvoiceDaoMixin {
  InvoiceDao(AppDatabase db) : super(db);

  // -----------------------------------------------------
  // CREATE INVOICE (Sales table)
  // -----------------------------------------------------
  Future<void> createInvoice({
    required String guid,
    required String invoiceNo,
    required String date,
    required double total,
    required double discount,
    required double netAmount,
    required String paymentMode,
  }) async {
    await into(sales).insert(
      SalesCompanion.insert(
        guid: guid,
        invoiceNo: invoiceNo,
        saleDateTime: date,
        customerName: const Value(null),
        total: total,
        discount: discount,
        netAmount: netAmount,
        paymentMode: paymentMode,
        updatedAt: date,
      ),
    );
  }

  // -----------------------------------------------------
  // ADD SALE ITEMS (SaleItems table)
  // -----------------------------------------------------
  Future<void> addInvoiceItem({
    required String itemGuid,
    required String invoiceGuid,
    required String medicineGuid,
    required String hsnCode,
    required int qty,
    required double price,
    required double gst,
    required double total,
  }) async {
    await into(saleItems).insert(
      SaleItemsCompanion.insert(
        guid: itemGuid,
        saleGuid: invoiceGuid,
        medicineGuid: medicineGuid,
        hsnCode: hsnCode,
        qty: qty,
        price: price,
        gst: gst,
        total: total,
        updatedAt: DateTime.now().toIso8601String(),
      ),
    );
  }

  // -----------------------------------------------------
  // GET ALL INVOICES (for list pages)
  // -----------------------------------------------------
  Future<List<Sale>> getAllInvoices() {
    return select(sales).get();
  }

  // -----------------------------------------------------
  // WATCH INVOICES (live updates)
  // -----------------------------------------------------
  Stream<List<Sale>> watchAllInvoices() {
    return select(sales).watch();
  }

  // -----------------------------------------------------
  // MONTHLY SALES REPORT (FOR BAR CHART)
  // Returns: { "2025-01": 12500, "2025-02": 18900 }
  // -----------------------------------------------------
  Future<Map<String, double>> getMonthlySales() async {
    final rows = await customSelect(
      '''
      SELECT 
        substr(sale_date_time, 1, 7) AS month,
        SUM(net_amount) AS total
      FROM sales
      GROUP BY month
      ORDER BY month
      ''',
      readsFrom: {sales},
    ).get();

    final Map<String, double> result = {};

    for (final row in rows) {
      result[row.read<String>('month')] =
          row.read<double>('total');
    }

    return result;
  }

  // -----------------------------------------------------
  // DAILY SALES (optional – future use)
  // -----------------------------------------------------
  Future<Map<String, double>> getDailySales() async {
    final rows = await customSelect(
      '''
      SELECT 
        substr(sale_date_time, 1, 10) AS day,
        SUM(net_amount) AS total
      FROM sales
      GROUP BY day
      ORDER BY day
      ''',
      readsFrom: {sales},
    ).get();

    final Map<String, double> result = {};

    for (final row in rows) {
      result[row.read<String>('day')] =
          row.read<double>('total');
    }

    return result;
  }
}
