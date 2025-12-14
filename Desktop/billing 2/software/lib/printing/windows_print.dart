import 'dart:typed_data';
import 'package:pdf/pdf.dart';
import 'package:printing/printing.dart';

Future<void> printPDF(Uint8List pdfBytes) async {
  await Printing.layoutPdf(
    onLayout: (_) async => pdfBytes,
    format: PdfPageFormat(
      384,            // EXACT thermal printer width
      double.infinity,
      marginAll: 0,
    ),
    usePrinterSettings: false,   // ❌ prevents Windows scaling
  );
}
