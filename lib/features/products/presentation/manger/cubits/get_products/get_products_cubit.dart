import 'dart:async';
import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '../../../../../../core/repos/products_repo/products_repo.dart';
import '../../../../../../core/entites/product_entity.dart';

part 'get_products_state.dart';

class GetProductsCubit extends Cubit<GetProductsState> {
  GetProductsCubit(this.productRepo) : super(GetProductsInitial());
  final ProductsRepo productRepo;
  StreamSubscription? subscription;

  int productsLenght = 0;

  // Future<void> getProducts() async {
  //   emit(GetProductsLoading());

  //   try {
  //     final productsResult =  productRepo.getProducts();
  //     final bestSellingResult =  productRepo.getBestSellingProducts();

  //     productsResult.fold(
  //       (l) => emit(GetProductsFailure(l.message)),
  //       (products) {
  //         bestSellingResult.fold(
  //           (l) => emit(GetProductsFailure(l.message)),
  //           (bestSelling) {
  //             productsLenght = products.length;

  //             emit(GetProductsSuccess(
  //               products: products,
  //               bestSellingProducts: bestSelling,
  //             ));
  //           },
  //         );
  //       },
  //     );
  //   } catch (e) {
  //     emit(GetProductsFailure(e.toString()));
  //   }
  // }

  void getProducts() {
    emit(GetProductsLoading());

    subscription = productRepo.getProducts().listen((productsResult) {
      log("🔥 Products Stream Fired");
      productsResult.fold(
        (failure) {
          emit(GetProductsFailure(failure.message));
        },
        (products) async {
          log("Products Count = ${products.length}");
          productsLenght = products.length;

          /// ترتيب المنتجات حسب عدد المبيعات
          final bestSelling = List<ProductEntity>.from(products)
            ..sort(
              (a, b) => b.sellingCount.compareTo(a.sellingCount),
            );

          emit(
            GetProductsSuccess(
              products: products,
              bestSellingProducts: bestSelling.take(10).toList(),
            ),
          );
        },
      );
    });
  }

  @override
  Future<void> close() {
    subscription?.cancel();
    return super.close();
  }
}
