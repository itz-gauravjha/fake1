import 'package:flutter/material.dart';
import '../../../database/app_database.dart';
import '../../../database/dao/medicine_dao.dart';

class EditMedicinePage extends StatefulWidget {
  final AppDatabase db;
  final Medicine medicine;

  const EditMedicinePage({
    super.key,
    required this.db,
    required this.medicine,
  });

  @override
  State<EditMedicinePage> createState() => _EditMedicinePageState();
}

class _EditMedicinePageState extends State<EditMedicinePage> {
  late TextEditingController nameCtrl;
  late TextEditingController qtyCtrl;
  late TextEditingController expiryCtrl;
  late TextEditingController ppCtrl;
  late TextEditingController spCtrl;
  late TextEditingController gstCtrl;
  late TextEditingController hsnCtrl;

  late MedicineDao dao;

  @override
  void initState() {
    super.initState();
    dao = MedicineDao(widget.db);

    final m = widget.medicine;

    nameCtrl = TextEditingController(text: m.name);
    qtyCtrl = TextEditingController(text: m.qty.toString());
    expiryCtrl = TextEditingController(text: m.expiryDate);
    ppCtrl = TextEditingController(text: m.purchasePrice.toString());
    spCtrl = TextEditingController(text: m.sellingPrice.toString());
    gstCtrl = TextEditingController(text: m.gstPercent.toString());
    hsnCtrl = TextEditingController(text: m.hsnCode ?? "");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Edit Medicine")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            TextField(
              controller: nameCtrl,
              decoration: const InputDecoration(labelText: "Medicine Name"),
            ),
            TextField(
              controller: qtyCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: "Quantity"),
            ),
            TextField(
              controller: expiryCtrl,
              decoration: const InputDecoration(labelText: "Expiry Date (yyyy-mm-dd)"),
            ),
            TextField(
              controller: ppCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: "Purchase Price"),
            ),
            TextField(
              controller: spCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: "Selling Price"),
            ),
            TextField(
              controller: gstCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: "GST %"),
            ),
            TextField(
              controller: hsnCtrl,
              decoration: const InputDecoration(labelText: "HSN Code"),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () async {
                await dao.updateMedicineFields(
                  guid: widget.medicine.guid,
                  name: nameCtrl.text,
                  qty: int.tryParse(qtyCtrl.text),
                  expiryDate: expiryCtrl.text,
                  purchasePrice: double.tryParse(ppCtrl.text),
                  sellingPrice: double.tryParse(spCtrl.text),
                  gstPercent: double.tryParse(gstCtrl.text),
                  hsnCode: hsnCtrl.text.isEmpty ? null : hsnCtrl.text,
                );

                Navigator.pop(context);
              },
              child: const Text("Save Changes"),
            )
          ],
        ),
      ),
    );
  }
}
