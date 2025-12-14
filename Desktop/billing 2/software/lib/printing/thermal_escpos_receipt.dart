import 'dart:typed_data';
import 'package:esc_pos_utils_plus/esc_pos_utils_plus.dart';

Future<Uint8List> buildEscPosReceipt({
  required List<Map<String, dynamic>> items,
  required double total,
}) async {
  final profile = await CapabilityProfile.load();
  final generator = Generator(PaperSize.mm58, profile);

  List<int> bytes = [];

  bytes += generator.text(
    'MY MEDICAL STORE',
    styles: const PosStyles(
      align: PosAlign.center,
      bold: true,
      height: PosTextSize.size2,
      width: PosTextSize.size2,
    ),
  );

  bytes += generator.text(
    'Near Railway Station\nPhone: 9876543210',
    styles: const PosStyles(align: PosAlign.center),
  );

  bytes += generator.hr();

  bytes += generator.row([
    PosColumn(text: 'Item', width: 6),
    PosColumn(text: 'Qty', width: 2),
    PosColumn(text: 'Amt', width: 4),
  ]);

  for (var e in items) {
    bytes += generator.row([
      PosColumn(text: e["name"], width: 6),
      PosColumn(text: e["qty"].toString(), width: 2),
      PosColumn(text: "₹${e["amount"].toStringAsFixed(2)}", width: 4),
    ]);
  }

  bytes += generator.hr();

  bytes += generator.text(
    "TOTAL: ₹${total.toStringAsFixed(2)}",
    styles: const PosStyles(
      bold: true,
      align: PosAlign.right,
    ),
  );

  bytes += generator.feed(2);

  bytes += generator.text(
    "Software by GK SOFTWARE",
    styles: const PosStyles(
      align: PosAlign.center,
      height: PosTextSize.size1,
    ),
  );

  bytes += generator.cut();

  return Uint8List.fromList(bytes);
}
