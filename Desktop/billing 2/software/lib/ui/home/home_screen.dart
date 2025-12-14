import 'package:flutter/material.dart';
import 'package:software/database/app_database.dart';
import 'package:software/ui/billing/billing_screen.dart';
import 'package:software/ui/medicine/medicine_screen.dart';
import 'package:software/ui/reports/monthly_sales_page.dart';

class HomeScreen extends StatelessWidget {
  final AppDatabase db;

  const HomeScreen({super.key, required this.db});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildTopNav(context),
      body: const Center(
        child: Text(
          "Welcome to Medical Billing Software",
          style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  // -----------------------------------------------------------
  // TOP NAVIGATION BAR + HOVER MENU
  // -----------------------------------------------------------
  PreferredSizeWidget _buildTopNav(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.blue, // 👈 AppBar background color
      title: const Text(
        "Medical Billing Software",
        style: TextStyle(
          color: Colors.white,        // 👈 AppBar title text color
          fontWeight: FontWeight.bold,
        ),
      ),
      actions: [
        _navButton(context, "Dashboard", () => HomeScreen(db: db)),
        _navButton(context, "Medicine Entry", () => MedicineEntryScreen(db: db)),
        _navButton(context, "Billing POS", () => BillingScreen(db: db)),
        _navButton(context, "Monthly Sales", () => MonthlySalesPage(db: db)), // ✅ NEW
        _navDropdown(context),
      ],

    );
  }


  // Simple Navigation Button
  Widget _navButton(BuildContext ctx, String label, Widget Function() page) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: TextButton(
        onPressed: () {
          Navigator.push(
            ctx,
            MaterialPageRoute(builder: (_) => page()),
          );
        },
        child: Text(label, style: const TextStyle(color: Colors.white)),
      ),
    );
  }

  // -----------------------------------------------------------
  // HOVER DROPDOWN MENU (Inventory, Reports, Settings)
  // -----------------------------------------------------------
  Widget _navDropdown(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: PopupMenuButton<String>(
        color: Colors.white,
        tooltip: "More Pages",
        onSelected: (value) {
          if (value == "Inventory") {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => MedicineEntryScreen(db: db)),
            );
          }

          if (value == "MonthlySales") {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => MonthlySalesPage(db: db)),
            );
          }

          if (value == "Settings") {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text("Settings Coming Soon")),
            );
          }
        },
        itemBuilder: (context) => const [
          PopupMenuItem(value: "Inventory", child: Text("📦 Inventory")),
          PopupMenuItem(value: "MonthlySales", child: Text("📊 Monthly Sales")),
          PopupMenuItem(value: "Settings", child: Text("⚙ Settings")),
        ],
      ),
    );
  }
}
