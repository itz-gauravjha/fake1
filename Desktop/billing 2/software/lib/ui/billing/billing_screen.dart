import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'package:software/database/app_database.dart';
import 'package:software/database/dao/medicine_dao.dart';
import 'package:esc_pos_utils_plus/esc_pos_utils_plus.dart';
import 'package:usb_esc_printer_windows/usb_esc_printer_windows.dart'
    as usb_esc_printer_windows;
import 'dart:io';

class BillingScreen extends StatefulWidget {
  final AppDatabase db;
  const BillingScreen({super.key, required this.db});

  @override
  State<BillingScreen> createState() => _BillingScreenState();
}

class _BillingScreenState extends State<BillingScreen> {
  late MedicineDao dao;

  List<Medicine> allMedicines = [];
  List<Medicine> filtered = [];
  List<Map<String, dynamic>> cartItems = [];

  /// EXACT printer name from Windows → Devices & Printers
  final String _printerName = 'RP3200 plus(U) 1';

  @override
  void initState() {
    super.initState();
    dao = MedicineDao(widget.db);
    _loadMedicines();
  }

  Future<void> _loadMedicines() async {
    final data = await dao.getAllMedicines();
    setState(() {
      allMedicines = data;
      filtered = data;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Billing POS"),
        leading: const BackButton(),
      ),
      bottomNavigationBar: _bottomButtons(),
      body: Row(
        children: [
          _leftSearchPanel(),
          Expanded(child: _rightBillTable()),
        ],
      ),
    );
  }

  // ---------------- LEFT PANEL ----------------
  Widget _leftSearchPanel() {
    return Container(
      width: 300,
      color: Colors.grey.shade100,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8),
            child: TextField(
              decoration: const InputDecoration(
                hintText: "Search medicine...",
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
              onChanged: (value) {
                setState(() {
                  filtered = allMedicines
                      .where((m) =>
                          m.name.toLowerCase().contains(value.toLowerCase()))
                      .toList();
                });
              },
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: filtered.length,
              itemBuilder: (_, i) {
                final m = filtered[i];
                return ListTile(
                  title: Text(m.name),
                  subtitle: Text("Batch: ${m.batchNo} • Qty: ${m.qty}"),
                  trailing: Text(m.sellingPrice.toStringAsFixed(2)),
                  onTap: () => _addItemToBill(m),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  // ---------------- RIGHT BILL TABLE ----------------
  Widget _rightBillTable() {
    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            child: DataTable(
              columnSpacing: 25,
              columns: const [
                DataColumn(label: Text("Item")),
                DataColumn(label: Text("Qty")),
                DataColumn(label: Text("Rate")),
                DataColumn(label: Text("Disc %")),
                DataColumn(label: Text("Amount")),
                DataColumn(label: Text("Action")),
              ],
              rows: cartItems.map((row) {
                return DataRow(cells: [
                  DataCell(Text(row["name"])),
                  DataCell(_qtyButtons(row)),
                  DataCell(Text(row["rate"].toStringAsFixed(2))),
                  DataCell(_discountField(row)),
                  DataCell(
                    Text(
                      _calculateRowAmount(row).toStringAsFixed(2),
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                  DataCell(
                    IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () => _deleteRow(row),
                    ),
                  ),
                ]);
              }).toList(),
            ),
          ),
        ),
        Container(
          padding: const EdgeInsets.all(16),
          color: Colors.blue.shade50,
          child: Align(
            alignment: Alignment.centerRight,
            child: Text(
              "Grand Total: ${_grandTotal().toStringAsFixed(2)}",
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
          ),
        ),
      ],
    );
  }

  // ---------------- BOTTOM BUTTONS ----------------
  Widget _bottomButtons() {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          ElevatedButton.icon(
            onPressed: _saveBill,
            icon: const Icon(Icons.save),
            label: const Text("Save Bill"),
          ),
          ElevatedButton.icon(
            onPressed: _printBill,
            icon: const Icon(Icons.print),
            label: const Text("Print Bill"),
          ),
        ],
      ),
    );
  }

  // ---------------- BILL LOGIC ----------------
  void _addItemToBill(Medicine m) {
    setState(() {
      cartItems.add({
        "name": m.name,
        "qty": 1,
        "rate": m.sellingPrice,
        "discount": 0.0,
        "gst": m.gstPercent,
      });
    });
  }

  Widget _qtyButtons(Map<String, dynamic> row) {
    return Row(
      children: [
        IconButton(
          icon: const Icon(Icons.remove, size: 18),
          onPressed: () {
            if (row["qty"] > 1) setState(() => row["qty"]--);
          },
        ),
        Text(row["qty"].toString()),
        IconButton(
          icon: const Icon(Icons.add, size: 18),
          onPressed: () => setState(() => row["qty"]++),
        ),
      ],
    );
  }

  Widget _discountField(Map<String, dynamic> row) {
    return SizedBox(
      width: 60,
      child: TextField(
        keyboardType: TextInputType.number,
        onChanged: (v) =>
            setState(() => row["discount"] = double.tryParse(v) ?? 0),
      ),
    );
  }

  double _calculateRowAmount(Map<String, dynamic> row) {
    final qty = row["qty"].toDouble();
    final rate = row["rate"].toDouble();
    final disc = row["discount"].toDouble();
    final gst = row["gst"].toDouble();

    final base = qty * rate;
    final afterDisc = base - (base * disc / 100);
    return afterDisc + (afterDisc * gst / 100);
  }

  double _grandTotal() =>
      cartItems.fold(0, (s, r) => s + _calculateRowAmount(r));

  void _deleteRow(Map<String, dynamic> row) =>
      setState(() => cartItems.remove(row));

  // ---------------- SAVE BILL (PDF) ----------------
  Future<void> _saveBill() async {
    final dir = await getApplicationDocumentsDirectory();
    final file = File(
        "${dir.path}/bill_${DateTime.now().millisecondsSinceEpoch}.txt");

    await file.writeAsString("Total: ${_grandTotal()}");

    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text("Saved → ${file.path}")));
  }

  // ---------------- PRINT BILL (ESC/POS) ----------------
  Future<void> _printBill() async {
    if (cartItems.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Cart is empty")),
      );
      return;
    }

    try {
      final profile = await CapabilityProfile.load();
      final gen = Generator(PaperSize.mm80, profile);
      final bytes = <int>[];

      // ---------- HEADER ----------
      bytes.addAll(gen.text(
        'YOUR MEDICAL STORE', // shop name
        styles: const PosStyles(
          align: PosAlign.center,
          bold: true,
          height: PosTextSize.size2,
          width: PosTextSize.size2,
        ),
      ));
      bytes.addAll(gen.text(
        'Near Bus Stand, Your City', // address
        styles: const PosStyles(align: PosAlign.center),
      ));
      bytes.addAll(gen.text(
        'Contact: 98765 43210', // contact
        styles: const PosStyles(align: PosAlign.center),
      ));
      bytes.addAll(gen.text(
        'GSTIN: 22ABCDE1234F1Z5', // GST number
        styles: const PosStyles(align: PosAlign.center),
      ));
      bytes.addAll(gen.hr());

      // ---------- ITEMS ----------
      for (final r in cartItems) {
        bytes.addAll(gen.row([
          PosColumn(text: r["name"], width: 7),
          PosColumn(text: r["qty"].toString(), width: 2),
          PosColumn(
            text: _calculateRowAmount(r).toStringAsFixed(2),
            width: 3,
            styles: const PosStyles(align: PosAlign.right),
          ),
        ]));
      }

      // ---------- TOTAL ----------
      bytes.addAll(gen.hr());
      bytes.addAll(gen.text(
        "TOTAL ${_grandTotal().toStringAsFixed(2)}",
        styles: const PosStyles(bold: true, align: PosAlign.right),
      ));

      // ---------- FOOTER ----------
      bytes.addAll(gen.hr());
      bytes.addAll(gen.text(
        'Software by Radix Web Zone',
        styles: const PosStyles(align: PosAlign.center),
      ));
      bytes.addAll(gen.text(
        'Thanks for visiting here,',
        styles: const PosStyles(align: PosAlign.center),
      ));
      bytes.addAll(gen.text(
        'Welcome back!',
        styles: const PosStyles(align: PosAlign.center),
      ));
      bytes.addAll(gen.feed(1));
      bytes.addAll(gen.cut());

      final res =
          await usb_esc_printer_windows.sendPrintRequest(bytes, _printerName);

      if (res == 'success') {
        for (final item in cartItems) {
          await dao.reduceStock(
            medicineName: item["name"],
            soldQty: item["qty"],
          );
        }
        setState(() => cartItems.clear());
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Bill printed successfully")),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Print failed: $res")),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Print error: $e")),
      );
    }
  }


}
