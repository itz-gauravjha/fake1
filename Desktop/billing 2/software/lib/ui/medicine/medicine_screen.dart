import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:drift/drift.dart' hide Column;

import '../../database/app_database.dart';
import '../../database/dao/medicine_dao.dart';

class MedicineEntryScreen extends StatefulWidget {
  final AppDatabase db;
  const MedicineEntryScreen({super.key, required this.db});

  @override
  State<MedicineEntryScreen> createState() => _MedicineEntryScreenState();
}

class _MedicineEntryScreenState extends State<MedicineEntryScreen> {
  late MedicineDao dao;

  final distributorCtrl = TextEditingController();
  final billNoCtrl = TextEditingController();
  final billDateCtrl = TextEditingController();

  final searchCtrl = TextEditingController();

  List<Map<String, TextEditingController>> rows = [];

  @override
  void initState() {
    super.initState();
    dao = MedicineDao(widget.db);
    _addRow();
  }

  @override
  void dispose() {
    distributorCtrl.dispose();
    billNoCtrl.dispose();
    billDateCtrl.dispose();
    searchCtrl.dispose();
    for (var r in rows) {
      r.forEach((_, c) => c.dispose());
    }
    super.dispose();
  }

  // Helpers
  void _addRow() {
    rows.add({
      "name": TextEditingController(),
      "batch": TextEditingController(),
      "expiry": TextEditingController(),
      "qty": TextEditingController(),
      "pp": TextEditingController(),
      "sp": TextEditingController(),
      "gst": TextEditingController(),
      "hsn": TextEditingController(),
    });
    setState(() {});
  }

  void _removeRow(int index) {
    rows.removeAt(index);
    setState(() {});
  }

  Future<void> _pickDate(TextEditingController ctrl) async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      firstDate: DateTime(now.year - 1),
      lastDate: DateTime(now.year + 10),
      initialDate: now,
    );
    if (picked != null) {
      ctrl.text = DateFormat('yyyy-MM-dd').format(picked);
    }
  }

  Color _highlightRow(Medicine m) {
    final now = DateTime.now();
    final exp = DateTime.tryParse(m.expiryDate) ?? now;

    if (m.qty <= 10) {
      return Colors.red.withOpacity(0.3);
    }
    if (exp.difference(now).inDays <= 60) {
      return Colors.orange.withOpacity(0.3);
    }
    return Colors.white;
  }

  Future<void> _submitAll() async {
    if (rows.isEmpty) return;

    for (int i = 0; i < rows.length; i++) {
      final r = rows[i];
      final name = r["name"]!.text.trim();
      if (name.isEmpty) continue;

      final pp = double.tryParse(r["pp"]!.text.trim()) ?? 0;
      final sp = double.tryParse(r["sp"]!.text.trim()) ?? 0;

      if (pp > sp) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              "Row ${i + 1}: Purchase Price cannot be greater than Selling Price.",
            ),
            backgroundColor: Colors.red,
          ),
        );
        return;
      }
    }

    for (final r in rows) {
      final name = r["name"]!.text.trim();
      if (name.isEmpty) continue;

      final guid = DateTime.now().microsecondsSinceEpoch.toString();

      await dao.addMedicine(
        MedicinesCompanion.insert(
          guid: guid,
          name: name,
          batchNo: r["batch"]!.text.trim(),
          expiryDate: r["expiry"]!.text.trim(),
          qty: int.tryParse(r["qty"]!.text.trim()) ?? 0,
          purchasePrice: double.tryParse(r["pp"]!.text.trim()) ?? 0,
          sellingPrice: double.tryParse(r["sp"]!.text.trim()) ?? 0,
          gstPercent: double.parse(r["gst"]!.text.trim()) ?? 0,
          hsnCode: Value(r["hsn"]!.text.trim()),
          distributorName: Value(distributorCtrl.text.trim()),
          distributorBillNo: Value(billNoCtrl.text.trim()),
          productAddedTime: Value(DateTime.now().toIso8601String()),
          updatedAt: '',
        ),
      );
    }

    rows.clear();
    _addRow();
    setState(() {});

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Medicines saved successfully."),
        backgroundColor: Colors.green,
      ),
    );
  }

  void _editMedicine(Medicine m) {
    final name = TextEditingController(text: m.name);
    final qty = TextEditingController(text: m.qty.toString());
    final expiry = TextEditingController(text: m.expiryDate);
    final pp = TextEditingController(text: m.purchasePrice.toString());
    final sp = TextEditingController(text: m.sellingPrice.toString());
    final gst = TextEditingController(text: m.gstPercent.toString());
    final hsn = TextEditingController(text: m.hsnCode ?? '');

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Edit Medicine"),
        content: SizedBox(
          width: 420,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(controller: name, decoration: const InputDecoration(labelText: "Name")),
              TextField(controller: qty, decoration: const InputDecoration(labelText: "Quantity"), keyboardType: TextInputType.number),
              TextField(controller: expiry, readOnly: true, decoration: const InputDecoration(labelText: "Expiry"), onTap: () => _pickDate(expiry)),
              TextField(controller: pp, decoration: const InputDecoration(labelText: "PP"), keyboardType: TextInputType.number),
              TextField(controller: sp, decoration: const InputDecoration(labelText: "SP"), keyboardType: TextInputType.number),
              TextField(controller: gst, decoration: const InputDecoration(labelText: "GST %"), keyboardType: TextInputType.number),
              TextField(controller: hsn, decoration: const InputDecoration(labelText: "HSN")),
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
          ElevatedButton(
            onPressed: () async {
              final ppVal = double.tryParse(pp.text.trim()) ?? 0;
              final spVal = double.tryParse(sp.text.trim()) ?? 0;

              if (ppVal > spVal) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("PP cannot be greater than SP"), backgroundColor: Colors.red),
                );
                return;
              }

              await dao.updateMedicine(
                m.guid,
                name.text.trim(),
                int.parse(qty.text.trim()),
                expiry.text.trim(),
                ppVal,
                spVal,
                int.parse(gst.text.trim()),
                hsn.text.trim(),
              );

              Navigator.pop(context);
            },
            child: const Text("Save Changes"),
          ),
        ],
      ),
    );
  }

  // UI
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade200,

      // -------------------------------
      // ⭐ BACK BUTTON ADDED HERE ⭐
      // -------------------------------
      appBar: AppBar(
        backgroundColor: Colors.blue,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Medicine Entry",
          style: TextStyle(color: Colors.white),
        ),
      ),

      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1500),
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                children: [
                  const Text(
                    "Medicine Entry (ERP Style)",
                    style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 18),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _headerField("Distributor Name", distributorCtrl, 260),
                      _headerField("Bill No", billNoCtrl, 150),
                      _headerField("Bill Date", billDateCtrl, 150, isDate: true),
                    ],
                  ),

                  const SizedBox(height: 24),
                  _entryHeader(),

                  SizedBox(
                    height: 220,
                    child: SingleChildScrollView(
                      child: Column(
                        children: List.generate(rows.length, (i) {
                          return _entryRow(i, rows[i]);
                        }),
                      ),
                    ),
                  ),

                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ElevatedButton.icon(
                        icon: const Icon(Icons.add),
                        label: const Text("Add Row"),
                        onPressed: _addRow,
                      ),
                      const SizedBox(width: 20),
                      ElevatedButton.icon(
                        icon: const Icon(Icons.check),
                        label: const Text("Save All"),
                        onPressed: _submitAll,
                      ),
                    ],
                  ),

                  const SizedBox(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text("Inventory", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                      SizedBox(
                        width: 260,
                        child: TextField(
                          controller: searchCtrl,
                          decoration: const InputDecoration(
                            prefixIcon: Icon(Icons.search),
                            hintText: "Search by name/batch/HSN",
                            border: OutlineInputBorder(),
                            isDense: true,
                          ),
                          onChanged: (_) => setState(() {}),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),

                  Expanded(child: _buildInventory()),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _headerField(String label, TextEditingController ctrl, double width, {bool isDate = false}) {
    return SizedBox(
      width: width,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
          const SizedBox(height: 4),
          TextField(
            controller: ctrl,
            readOnly: isDate,
            onTap: isDate ? () => _pickDate(ctrl) : null,
            decoration: const InputDecoration(isDense: true, border: OutlineInputBorder()),
          ),
        ],
      ),
    );
  }

  Widget _entryHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 4),
      color: Colors.grey.shade400,
      child: Row(
        children: [
          const SizedBox(width: 40, child: Text("Del")),
          _colHeader("Name", 200),
          _colHeader("Batch", 100),
          _colHeader("Expiry", 130),
          _colHeader("Qty", 70),
          _colHeader("PP", 80),
          _colHeader("SP", 80),
          _colHeader("GST", 60),
          _colHeader("HSN", 90),
        ],
      ),
    );
  }

  static Widget _colHeader(String label, double width) {
    return SizedBox(
      width: width,
      child: Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
    );
  }

  Widget _entryRow(int index, Map<String, TextEditingController> r) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          SizedBox(
            width: 40,
            child: IconButton(
              icon: const Icon(Icons.delete, color: Colors.red),
              onPressed: () => _removeRow(index),
            ),
          ),
          _entryCell(200, r["name"]!),
          _entryCell(100, r["batch"]!),
          _entryCell(130, r["expiry"]!, isDate: true),
          _entryCell(70, r["qty"]!, isNum: true),
          _entryCell(80, r["pp"]!, isNum: true),
          _entryCell(80, r["sp"]!, isNum: true),
          _entryCell(60, r["gst"]!, isNum: true),
          _entryCell(90, r["hsn"]!),
        ],
      ),
    );
  }

  Widget _entryCell(double width, TextEditingController ctrl, {bool isNum = false, bool isDate = false}) {
    return SizedBox(
      width: width,
      child: TextField(
        controller: ctrl,
        readOnly: isDate,
        onTap: isDate ? () => _pickDate(ctrl) : null,
        keyboardType: isNum ? TextInputType.number : TextInputType.text,
        decoration: const InputDecoration(isDense: true, border: OutlineInputBorder()),
      ),
    );
  }

  Widget _buildInventory() {
    return StreamBuilder<List<Medicine>>(
      stream: dao.watchAllMedicines(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());

        final all = snapshot.data!;
        final q = searchCtrl.text.toLowerCase();

        final filtered = q.isEmpty
            ? all
            : all.where((m) =>
                m.name.toLowerCase().contains(q) ||
                m.batchNo.toLowerCase().contains(q) ||
                (m.hsnCode ?? '').toLowerCase().contains(q),
              ).toList();

        if (filtered.isEmpty) {
          return const Center(child: Text("No medicines found"));
        }

        return Scrollbar(
          thumbVisibility: true,
          child: SingleChildScrollView(
            scrollDirection: Axis.vertical,
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: DataTable(
                headingRowColor: MaterialStateProperty.all(Colors.grey.shade300),
                columns: const [
                  DataColumn(label: Text("Name")),
                  DataColumn(label: Text("Batch")),
                  DataColumn(label: Text("Qty")),
                  DataColumn(label: Text("Expiry")),
                  DataColumn(label: Text("PP")),
                  DataColumn(label: Text("SP")),
                  DataColumn(label: Text("GST")),
                  DataColumn(label: Text("HSN")),
                  DataColumn(label: Text("Distributor")),
                  DataColumn(label: Text("Bill No")),
                  DataColumn(label: Text("Actions")),
                ],
                rows: filtered.map((m) {
                  return DataRow(
                    color: MaterialStateProperty.all(_highlightRow(m)),
                    cells: [
                      DataCell(Text(m.name)),
                      DataCell(Text(m.batchNo)),
                      DataCell(Text(m.qty.toString())),
                      DataCell(Text(m.expiryDate)),
                      DataCell(Text(m.purchasePrice.toString())),
                      DataCell(Text(m.sellingPrice.toString())),
                      DataCell(Text("${m.gstPercent}%")),
                      DataCell(Text(m.hsnCode ?? "")),
                      DataCell(Text(m.distributorName ?? "")),
                      DataCell(Text(m.distributorBillNo ?? "")),
                      DataCell(
                        Row(
                          children: [
                            IconButton(
                              icon: const Icon(Icons.edit, color: Colors.blue),
                              onPressed: () => _editMedicine(m),
                            ),
                            IconButton(
                              icon: const Icon(Icons.delete, color: Colors.red),
                              onPressed: () => dao.deleteMedicine(m.guid),
                            ),
                          ],
                        ),
                      ),
                    ],
                  );
                }).toList(),
              ),
            ),
          ),
        );
      },
    );
  }
}
