import 'package:flutter/material.dart';
import 'package:drift/drift.dart';
import '../../../database/app_database.dart';
import '../../../database/dao/medicine_dao.dart';

class AddMedicinePage extends StatefulWidget {
  final AppDatabase db;

  const AddMedicinePage({super.key, required this.db});

  @override
  State<AddMedicinePage> createState() => _AddMedicinePageState();
}

class _AddMedicinePageState extends State<AddMedicinePage> {
  // Controllers
  final nameCtrl = TextEditingController();
  final batchCtrl = TextEditingController();
  final qtyCtrl = TextEditingController();
  final ppCtrl = TextEditingController();
  final spCtrl = TextEditingController();
  final gstCtrl = TextEditingController();
  final hsnCtrl = TextEditingController();
  final distributorCtrl = TextEditingController();
  final billNoCtrl = TextEditingController();

  // FocusNodes — ONE per TextField
  final f1 = FocusNode();
  final f2 = FocusNode();
  final f3 = FocusNode();
  final f4 = FocusNode();
  final f5 = FocusNode();
  final f6 = FocusNode();
  final f7 = FocusNode();
  final f8 = FocusNode();
  final f9 = FocusNode();

  late MedicineDao dao;

  @override
  void initState() {
    super.initState();
    dao = MedicineDao(widget.db);
  }

  @override
  void dispose() {
    nameCtrl.dispose();
    batchCtrl.dispose();
    qtyCtrl.dispose();
    ppCtrl.dispose();
    spCtrl.dispose();
    gstCtrl.dispose();
    hsnCtrl.dispose();
    distributorCtrl.dispose();
    billNoCtrl.dispose();

    f1.dispose();
    f2.dispose();
    f3.dispose();
    f4.dispose();
    f5.dispose();
    f6.dispose();
    f7.dispose();
    f8.dispose();
    f9.dispose();

    super.dispose();
  }

  Widget buildField(String label, TextEditingController c, FocusNode current,
      FocusNode? next,
      {bool number = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        controller: c,
        keyboardType: number ? TextInputType.number : TextInputType.text,
        focusNode: current,
        decoration: InputDecoration(border: OutlineInputBorder(), labelText: label),
        textInputAction: next != null ? TextInputAction.next : TextInputAction.done,
        onSubmitted: (_) {
          if (next != null) {
            current.unfocus();
            FocusScope.of(context).requestFocus(next);
          }
        },
      ),
    );
  }

  Future<void> save() async {
    final guid = DateTime.now().millisecondsSinceEpoch.toString();

    await dao.addMedicine(
      MedicinesCompanion.insert(
        guid: guid,
        name: nameCtrl.text,
        batchNo: batchCtrl.text,
        expiryDate: "2026-01-01",
        qty: int.parse(qtyCtrl.text),
        purchasePrice: double.parse(ppCtrl.text),
        sellingPrice: double.parse(spCtrl.text),
        gstPercent: double.parse(gstCtrl.text),
        hsnCode: Value(hsnCtrl.text),
        distributorName: Value(distributorCtrl.text),
        distributorBillNo: Value(billNoCtrl.text),
        productAddedTime: Value(DateTime.now().toIso8601String()), updatedAt: '',
      ),
    );

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Add Medicine")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            buildField("Medicine Name", nameCtrl, f1, f2),
            buildField("Batch No", batchCtrl, f2, f3),
            buildField("Quantity", qtyCtrl, f3, f4, number: true),
            buildField("Purchase Price", ppCtrl, f4, f5, number: true),
            buildField("Selling Price", spCtrl, f5, f6, number: true),
            buildField("GST %", gstCtrl, f6, f7, number: true),

            buildField("HSN Code", hsnCtrl, f7, f8),
            buildField("Distributor Name", distributorCtrl, f8, f9),
            buildField("Distributor Bill No", billNoCtrl, f9, null),

            const SizedBox(height: 20),

            ElevatedButton(onPressed: save, child: Text("Save"))
          ],
        ),
      ),
    );
  }
}
