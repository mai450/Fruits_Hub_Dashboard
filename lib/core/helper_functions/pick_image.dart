import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';

Future<(Uint8List?, String?)> pickImage() async {
  FilePickerResult? result = await FilePicker.platform.pickFiles(
    type: FileType.image,
  );

  if (result != null) {
    final fileBytes = result.files.first.bytes;
    final fileName = result.files.first.name;
    return (fileBytes!, fileName);
  }
  return (null, null);
}
