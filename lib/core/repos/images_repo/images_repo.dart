import 'dart:typed_data';

import 'package:dartz/dartz.dart';
import 'package:fruits_hub_dashboard/core/errors/failures.dart';

abstract class ImagesRepo {
  Future<Either<Failure, String>> uploadImage({
    required Uint8List fileBytes,
    required String fileName,
  });
}
