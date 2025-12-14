// In 'printing/thermal_receipt_builder.dart'

import 'dart:typed_data';

// You would typically use a library like 'esc_pos_utils'
// For simplicity, this uses an assumed function `generateEscPosBytes`
// which you would replace with your actual ESC/POS logic.

Uint8List buildThermalReceipt({
  required List<Map<String, dynamic>> cartItems,
  required double grandTotal,
}) {
  // --- ESC/POS COMMAND GENERATION (Conceptual) ---
  // In a real app, you would use a package like 'flutter_esc_pos_utils'
  // to build a list of commands (bytes) for your thermal printer.

  List<int> bytes = [];

  // 1. Initial commands (e.g., initialize, center text)
  // bytes.addAll(Generator.init()); // Example from esc_pos-utils
  bytes.addAll([0x1B, 0x40]); // ESC @ - Initialize printer

  // 2. Header
  bytes.addAll(_textCenter('MY MEDICAL SHOP'));
  bytes.addAll(_textCenter('CASH MEMO'));
  bytes.addAll(_textLine('--------------------------------'));
  bytes.addAll(_textLeft('Date: ${DateTime.now().toLocal().toString().split(' ')[0]}'));
  bytes.addAll(_textLine('--------------------------------'));

  // 3. Items Table
  bytes.addAll(_textLine('Item        Qty Rate  Amount'));
  bytes.addAll(_textLine('--------------------------------'));

  for (var item in cartItems) {
    String name = item["name"].padRight(12).substring(0, 12);
    String qty = item["qty"].toString().padLeft(3);
    String rate = item["rate"].toStringAsFixed(2).padLeft(6);
    String amount = item["amount"].toStringAsFixed(2).padLeft(8);

    bytes.addAll(_textLeft('$name$qty$rate$amount'));
  }

  // 4. Footer
  bytes.addAll(_textLine('--------------------------------'));
  bytes.addAll(_textRight('TOTAL: \$${grandTotal.toStringAsFixed(2)}'));
  bytes.addAll(_textLine('\n')); // Newline
  bytes.addAll(_textCenter('Thank You!'));
  bytes.addAll(_textLine('\n\n\n'));

  // 5. Final commands (e.g., cut paper)
  // bytes.addAll(Generator.cut());
  bytes.addAll([0x1D, 0x56, 0x42, 0x01]); // Full cut

  return Uint8List.fromList(bytes);
}

// Simple placeholder utility functions (to be replaced by a real ESC/POS library)
List<int> _textLine(String text) => _textLeft(text + '\n');
List<int> _textLeft(String text) => text.codeUnits;
List<int> _textCenter(String text) => [0x1B, 0x61, 0x01] + text.codeUnits + [0x1B, 0x61, 0x00, 0x0A]; // ESC a 1 (center) + text + ESC a 0 (left) + LF
List<int> _textRight(String text) => [0x1B, 0x61, 0x02] + text.codeUnits + [0x1B, 0x61, 0x00, 0x0A]; // ESC a 2 (right) + text + ESC a 0 (left) + LF