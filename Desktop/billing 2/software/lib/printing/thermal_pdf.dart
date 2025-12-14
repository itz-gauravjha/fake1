import 'dart:typed_data';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

Future<Uint8List> buildThermalPDF(
  List<Map<String, dynamic>> items,
  double total,
) async {
  final pdf = pw.Document();

  // 58mm thermal printers use EXACT WIDTH = 384 px
  const double paperWidth = 384;

  pdf.addPage(
    pw.Page(
      pageFormat: PdfPageFormat(
        paperWidth,
        double.infinity,
        marginAll: 4,
      ),
      build: (pw.Context context) {
        return pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            pw.Center(
              child: pw.Text(
                "MY MEDICAL STORE",
                style: pw.TextStyle(
                  fontSize: 18,
                  fontWeight: pw.FontWeight.bold,
                ),
              ),
            ),

            pw.Center(child: pw.Text("Near Railway Station")),
            pw.Center(child: pw.Text("Mob: 9876543210")),
            pw.SizedBox(height: 10),
            pw.Divider(),

            // HEADER
            pw.Row(
              mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
              children: [
                pw.Text("Item", style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
                pw.Text("Qty", style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
                pw.Text("Amt", style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
              ],
            ),
            pw.Divider(),

            // ITEMS
            ...items.map(
              (e) => pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                children: [
                  pw.Expanded(child: pw.Text(e["name"], maxLines: 1)),
                  pw.Text(e["qty"].toString()),
                  pw.Text("₹${e["amount"].toStringAsFixed(2)}"),
                ],
              ),
            ),

            pw.Divider(),

            pw.Row(
              mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
              children: [
                pw.Text(
                  "TOTAL",
                  style: pw.TextStyle(fontSize: 16, fontWeight: pw.FontWeight.bold),
                ),
                pw.Text(
                  "₹${total.toStringAsFixed(2)}",
                  style: pw.TextStyle(fontSize: 16, fontWeight: pw.FontWeight.bold),
                ),
              ],
            ),

            pw.SizedBox(height: 20),
            pw.Center(
              child: pw.Text(
                "Software by GK SOFTWARE",
                style: pw.TextStyle(
                  fontSize: 10,
                  color: PdfColors.grey600,
                ),
              ),
            ),
          ],
        );
      },
    ),
  );

  return pdf.save();
}
