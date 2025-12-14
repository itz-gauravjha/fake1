import 'dart:io';
import 'dart:typed_data';
import 'package:path_provider/path_provider.dart';

Future<String> savePdfToDocuments(Uint8List bytes, String invoiceNo) async {
  final dir = Directory("${Platform.environment['USERPROFILE']}\\Documents\\Billing");

  if (!dir.existsSync()) {
    dir.createSync(recursive: true);
  }

  final file = File("${dir.path}/Invoice_$invoiceNo.pdf");
  await file.writeAsBytes(bytes);

  return file.path;
}
