import 'package:flutter/material.dart';
import '../../../database/app_database.dart';
import '../../../database/dao/medicine_dao.dart';

class MedicineListPage extends StatefulWidget {
  final AppDatabase db;

  const MedicineListPage({super.key, required this.db});

  @override
  State<MedicineListPage> createState() => _MedicineListPageState();
}

class _MedicineListPageState extends State<MedicineListPage> {
  late MedicineDao dao;

  @override
  void initState() {
    super.initState();
    dao = MedicineDao(widget.db);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Medicines Inventory"),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () {
              Navigator.pushNamed(context, "/add-medicine")
                  .then((_) => setState(() {})); // refresh list
            },
          )
        ],
      ),
      body: StreamBuilder(
        stream: dao.watchAllMedicines(),   // <--- stream list
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final medicines = snapshot.data!;

          if (medicines.isEmpty) {
            return const Center(child: Text("No Medicines Available"));
          }

          return ListView.builder(
            itemCount: medicines.length,
            itemBuilder: (_, i) {
              final m = medicines[i];
              return ListTile(
                title: Text(m.name),
                subtitle: Text("Batch: ${m.batchNo} | Qty: ${m.qty}"),
                trailing: IconButton(
                  icon: const Icon(Icons.delete),
                  onPressed: () async {
                    await dao.deleteMedicine(m.guid);
                  },
                ),
                onTap: () {
                  Navigator.pushNamed(context, "/edit-medicine",
                      arguments: m);
                },
              );
            },
          );
        },
      ),
    );
  }
}
