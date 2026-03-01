//file_helper_web.dart
import 'dart:typed_data';

Future<Uint8List> readFileBytes(String path) async {
  // On web, path is not available; bytes come from FilePicker directly
  throw UnsupportedError('Use bytes from FilePicker on web.');
}
