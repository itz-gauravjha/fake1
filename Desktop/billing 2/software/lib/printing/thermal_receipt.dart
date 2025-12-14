import 'dart:typed_data';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

Future<Uint8List> buildThermalReceipt({
  required List<Map<String, dynamic>> items,
  required double total,
}) async {
  final pdf = pw.Document();

  pdf.addPage(
    pw.Page(
      pageFormat: const PdfPageFormat(
        78 * PdfPageFormat.mm,   // 78mm thermal printer width
        double.infinity,         // expand height automatically
        marginAll: 5,
      ),
      build: (context) {
        return pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            pw.Center(
              child: pw.Text(
                "MY MEDICAL STORE",
                style: pw.TextStyle(
                  fontSize: 16,
                  fontWeight: pw.FontWeight.bold,
                ),
              ),
            ),
            pw.Center(
              child: pw.Text(
                "Near Railway Station\nPhone: 9876543210",
                textAlign: pw.TextAlign.center,
              ),
            ),

            pw.SizedBox(height: 8),
            pw.Text("---------------------------------------"),

            // ------------------ ITEMS TABLE ---------------------
            pw.Table(
              border: pw.TableBorder(), // FIXED: valid for PDF
              columnWidths: {
                0: const pw.FlexColumnWidth(2),
                1: const pw.FlexColumnWidth(1),
                2: const pw.FlexColumnWidth(1),
              },
              children: [
                pw.TableRow(
                  children: [
                    pw.Text("Item", style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
                    pw.Text("Qty", style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
                    pw.Text("Amt", style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
                  ],
                ),
                ...items.map((e) {
                  return pw.TableRow(
                    children: [
                      pw.Text(e["name"]),
                      pw.Text(e["qty"].toString()),
                      pw.Text("₹${e["amount"].toStringAsFixed(2)}"),
                    ],
                  );
                })
              ],
            ),

            pw.SizedBox(height: 8),
            pw.Text("---------------------------------------"),

            pw.Text(
              "TOTAL: ₹${total.toStringAsFixed(2)}",
              style: pw.TextStyle(fontSize: 14, fontWeight: pw.FontWeight.bold),
            ),

            pw.SizedBox(height: 10),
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
