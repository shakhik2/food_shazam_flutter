import 'dart:typed_data';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';

class PickedVideo {
  final Uint8List? bytes; // Used for upload + web preview
  final String? filePath; // Used for mobile preview
  final String fileName;

  PickedVideo({
    required this.bytes,
    required this.filePath,
    required this.fileName,
  });
}

class VideoPickerService {
  static Future<PickedVideo?> pickVideo() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.video,
      withData: true, // Important for web + upload
    );

    if (result == null || result.files.isEmpty) return null;

    final file = result.files.first;

    return PickedVideo(
      bytes: file.bytes,
      filePath: kIsWeb ? null : file.path,
      fileName: file.name,
    );
  }
}
