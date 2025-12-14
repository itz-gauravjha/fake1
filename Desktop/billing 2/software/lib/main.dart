import 'package:flutter/material.dart';
import 'database/app_database.dart';
import 'sync/sync_manager.dart';
import 'ui/home/home_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  final db = AppDatabase();
  final syncManager = SyncManager(db);
  syncManager.start();

  runApp(MyApp(db: db));
}

class MyApp extends StatelessWidget {
  final AppDatabase db;

  const MyApp({super.key, required this.db});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Medical Billing Software",
      debugShowCheckedModeBanner: false,
      home: HomeScreen(db: db), // ✔ Only one home
    );
  }
}
