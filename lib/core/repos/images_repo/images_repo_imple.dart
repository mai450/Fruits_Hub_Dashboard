import 'dart:developer';
import 'dart:typed_data';

import 'package:dartz/dartz.dart';
import 'package:fruits_hub_dashboard/core/errors/failures.dart';
import 'package:fruits_hub_dashboard/core/repos/images_repo/images_repo.dart';
import 'package:fruits_hub_dashboard/core/services/storage_services.dart';
import 'package:fruits_hub_dashboard/core/utils/backend_endpoint.dart';

class ImagesRepoImple implements ImagesRepo {
  final StorageServices storageServices;

  ImagesRepoImple({required this.storageServices});
  @override
  Future<Either<Failure, String>> uploadImage({
    required Uint8List fileBytes,
    required String fileName,
  }) async {
    try {
      String url = await storageServices.uploadFile(
          fileBytes, fileName, BackendEndpoint.images);
      log('image uploaded with url: $url');
      return Right(url);
    } catch (e) {
      log('Error in ImagesRepoImple.uploadImage : ${e.toString()}');
      return Left(ServerFailure('حدث خطأ ما اثناء رفع الصورة'));
    }
  }
}
