import 'package:esc_pos_utils_plus/esc_pos_utils_plus.dart';

Future<List<int>> buildThermalReceipt({
  required List<Map<String, dynamic>> items,
  required double total,
}) async {
  final profile = await CapabilityProfile.load();
  final generator = Generator(PaperSize.mm58, profile);

  List<int> bytes = [];

  // HEADER
  bytes += generator.text(
    'MY MEDICAL SHOP',
    styles: PosStyles(bold: true, width: PosTextSize.size2),
    linesAfter: 1,
  );

  bytes += generator.text('Address Line 1, City');
  bytes += generator.text('Phone: 9876543210');
  bytes += generator.hr();

  // ITEMS
  for (var item in items) {
    bytes += generator.row([
      PosColumn(
        text: item['name'],
        width: 6,
      ),
      PosColumn(
        text: '${item["qty"]}',
        width: 2,
      ),
      PosColumn(
        text: '${item["rate"]}',
        width: 2,
      ),
      PosColumn(
        text: _amount(item).toStringAsFixed(2),
        width: 2,
      ),
    ]);
  }

  bytes += generator.hr();
  bytes += generator.text(
    'TOTAL: ₹${total.toStringAsFixed(2)}',
    styles: PosStyles(bold: true),
  );

  bytes += generator.hr(ch: '=');

  // FOOTER
  bytes += generator.text(
    'Software by XYZ Solutions',
    styles: PosStyles(align: PosAlign.center),
  );

  bytes += generator.cut();

  return bytes;
}

double _amount(Map<String, dynamic> row) {
  double qty = row["qty"].toDouble();
  double rate = row["rate"].toDouble();
  double disc = row["discount"].toDouble();
  double gst = row["gst"].toDouble();

  double base = qty * rate;
  double afterDisc = base - base * disc / 100;
  double finalPrice = afterDisc + afterDisc * gst / 100;
  return finalPrice;
}

