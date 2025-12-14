import 'dart:io';
import 'dart:typed_data';

Future<void> printToWindowsUSB(Uint8List bytes) async {
  final tmp = File("C:/print_escpos.bin"); // MUST BE RAW BYTES
  await tmp.writeAsBytes(bytes);

  // Use Windows "print" command
  await Process.run(
    "cmd",
    ["/c", "print /d:LPT1 C:\\print_escpos.bin"],
  );
}
