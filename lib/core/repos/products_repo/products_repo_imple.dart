import 'dart:developer';

import 'package:dartz/dartz.dart';
import 'package:fruits_hub_dashboard/core/repos/products_repo/products_repo.dart';

import '../../models/product_model.dart';
import '../../entites/product_entity.dart';
import '../../errors/failures.dart';
import '../../services/data_base_services.dart';
import '../../utils/backend_endpoint.dart';

class ProductsRepoImple implements ProductsRepo {
  final DataBaseServices databaseServices;
  ProductsRepoImple({required this.databaseServices});
  @override
  Future<Either<Failure, void>> addProduct(
      ProductEntity addProductInputEntity) async {
    try {
      final productModel = ProductModel.fromEntity(addProductInputEntity);
      final productData = productModel.toJson();
      await databaseServices.addData(
          path: BackendEndpoint.addProducts,
          docId: productModel.id,
          data: productData);
      log('product uploaded sussefully');

      return Right(null);
    } catch (e) {
      log('error in addProduct :${e.toString()}');
      return Left(ServerFailure('حدث خطأ ما اثناء اضافة المنتج'));
    }
  }

  @override
  Stream<Either<Failure, List<ProductEntity>>> getProducts() async* {
    try {
      await for (var (data as List<Map<String, dynamic>>)
          in databaseServices.streamData(
        path: BackendEndpoint.getProducts,
      )) {
        List<ProductEntity> products =
            data.map((e) => ProductModel.fromJson(e).toEntity()).toList();
        yield right(products);
      }
    } catch (e) {
      yield left(ServerFailure(
          'لقد حدث خطأ ما اثناء جلب المنتجات. يرجى المحاولة مرة أخرى.'));
    }
  }

  // @override
  // Stream<Either<Failure, List<ProductEntity>>> getBestSellingProducts() async* {
  //   try {
  //     await for (var data in databaseServices.streamData(
  //       path: BackendEndpoint.getProducts,
  //       query: {
  //         'limit': 10,
  //         'orderBy': 'sellingCount',
  //         'descending': true,
  //       },
  //     )) {
  //       List<ProductEntity> products =
  //           data.map((e) => ProductModel.fromJson(e).toEntity()).toList();
  //       yield right(products);
  //     }
  //   } catch (e) {
  //     log(e.toString());
  //     yield left(ServerFailure(
  //         'لقد حدث خطأ ما اثناء جلب المنتجات. يرجى المحاولة مرة أخرى.'));
  //   }
  // }

  @override
  Future<Either<Failure, void>> updateProduct(
      {required ProductEntity product, required String id}) async {
    try {
      await databaseServices.updateData(
        path: BackendEndpoint.updateProduct,
        docId: id,
        data: {
          'code': product.code,
          'name': product.name,
          'price': product.price,
          'description': product.description,
          'fileBytes': product.fileBytes,
          'fileName': product.fileName,
          'isFeatured': product.isFeatured,
          'expDate': product.expDate,
          'isOrganic': product.isOrganic,
          'numOfCalories': product.numOfCalories,
          'unitAmount': product.unitAmount,
          'unitType': product.unitType,
          'categoryName': product.categoryName,
        },
      );
      return Right(null);
    } catch (e) {
      return Left(ServerFailure('حدث خطأ ما اثناء تحديث حالة الطلب'));
    }
  }

  @override
  Future<Either<Failure, void>> deleteProduct({required String id}) async {
    try {
      await databaseServices.deleteData(
        path: BackendEndpoint.deleteProduct,
        docId: id,
      );
      return Right(null);
    } catch (e) {
      return Left(ServerFailure('حدث خطأ ما اثناء حذف المنتج'));
    }
  }
}
