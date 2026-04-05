import 'dart:typed_data';

import 'package:fruits_hub_dashboard/core/utils/backend_endpoint.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'storage_services.dart';

class SupabaseStorageServices implements StorageServices {
  static late Supabase supabase;

  static initSupabase() async {
    supabase = await Supabase.initialize(
      url: supabaseUrl,
      anonKey: supabaseKey,
    );
  }

  static createBucket(String bucketName) async {
    var buckets = await supabase.client.storage.listBuckets();

    bool isBucketExist = false;

    for (var bucket in buckets) {
      if (bucket.id == bucketName) {
        isBucketExist = true;
        break;
      }
    }
    if (!isBucketExist) {
      await supabase.client.storage.createBucket(bucketName);
    }
  }

  @override
  Future<String> uploadFile(
      Uint8List fileBytes, String fileName, String path) async {
    await supabase.client.storage
        .from('fruits_images')
        .uploadBinary('$path/$fileName', fileBytes);

    final publicUrl = supabase.client.storage
        .from('fruits_images')
        .getPublicUrl('$path/$fileName');

    return publicUrl;
  }
}
