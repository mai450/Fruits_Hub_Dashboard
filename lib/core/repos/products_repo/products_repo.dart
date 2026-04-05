import 'package:dartz/dartz.dart';
import '../../entites/product_entity.dart';
import '../../errors/failures.dart';

abstract class ProductsRepo {
  Future<Either<Failure, void>> addProduct(ProductEntity addProductInputEntity);
  Future<Either<Failure, List<ProductEntity>>> getProducts();
  Future<Either<Failure, List<ProductEntity>>> getBestSellingProducts();
  Future<Either<Failure, void>> updateProduct(
      {required ProductEntity product, required String id});

  Future<Either<Failure, void>> deleteProduct({required String id});
}
