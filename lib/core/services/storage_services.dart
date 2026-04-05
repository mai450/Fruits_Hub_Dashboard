import 'dart:typed_data';

abstract class StorageServices {
  Future<String> uploadFile(Uint8List fileBytes, String fileName, String path);
}
