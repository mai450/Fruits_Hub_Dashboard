import 'dart:typed_data';

import 'package:firebase_storage/firebase_storage.dart';
import 'package:fruits_hub_dashboard/core/services/storage_services.dart';

class FireStorageServices implements StorageServices {
  final storage = FirebaseStorage.instance.ref();

  @override
  Future<String> uploadFile(
      Uint8List fileBytes, String fileName, String path) async {
    var fileRef = storage.child('$path/$fileName');
    await fileRef.putData(fileBytes);
    final fileUrl = await fileRef.getDownloadURL();

    return fileUrl;
  }
}
