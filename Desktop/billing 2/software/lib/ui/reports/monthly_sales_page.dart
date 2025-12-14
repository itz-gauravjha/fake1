import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../database/app_database.dart';
import '../../database/dao/invoice_dao.dart';

class MonthlySalesPage extends StatefulWidget {
  final AppDatabase db;
  const MonthlySalesPage({super.key, required this.db});

  @override
  State<MonthlySalesPage> createState() => _MonthlySalesPageState();
}

class _MonthlySalesPageState extends State<MonthlySalesPage> {
  late InvoiceDao dao;
  Map<String, double> monthlyData = {};

  @override
  void initState() {
    super.initState();
    dao = InvoiceDao(widget.db);
    _loadData();
  }

  Future<void> _loadData() async {
    final data = await dao.getMonthlySales();
    setState(() => monthlyData = data);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Monthly Sales Report"),
        leading: const BackButton(),
      ),
      body: monthlyData.isEmpty
          ? const Center(child: Text("No sales data"))
          : Padding(
              padding: const EdgeInsets.all(16),
              child: BarChart(_chartData()),
            ),
    );
  }

  BarChartData _chartData() {
    final months = monthlyData.keys.toList();
    final values = monthlyData.values.toList();

    return BarChartData(
      alignment: BarChartAlignment.spaceAround,
      maxY: values.reduce((a, b) => a > b ? a : b) * 1.2,
      titlesData: FlTitlesData(
        leftTitles: AxisTitles(
          sideTitles: SideTitles(showTitles: true),
        ),
        bottomTitles: AxisTitles(
          sideTitles: SideTitles(
            showTitles: true,
            getTitlesWidget: (value, _) {
              final i = value.toInt();
              if (i < 0 || i >= months.length) return const SizedBox();
              return Text(months[i].substring(5)); // month number
            },
          ),
        ),
      ),
      barGroups: List.generate(months.length, (i) {
        return BarChartGroupData(
          x: i,
          barRods: [
            BarChartRodData(
              toY: values[i],
              width: 22,
              borderRadius: BorderRadius.circular(4),
              color: Colors.blue,
            )
          ],
        );
      }),
    );
  }
}
