import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '../../../../../../core/repos/products_repo/products_repo.dart';
import '../../../../../../core/entites/product_entity.dart';

part 'get_products_state.dart';

class GetProductsCubit extends Cubit<GetProductsState> {
  GetProductsCubit(this.productRepo) : super(GetProductsInitial());
  final ProductsRepo productRepo;

  int productsLenght = 0;

  Future<void> getProducts() async {
    emit(GetProductsLoading());

    try {
      final productsResult = await productRepo.getProducts();
      final bestSellingResult = await productRepo.getBestSellingProducts();

      productsResult.fold(
        (l) => emit(GetProductsFailure(l.message)),
        (products) {
          bestSellingResult.fold(
            (l) => emit(GetProductsFailure(l.message)),
            (bestSelling) {
              productsLenght = products.length;

              emit(GetProductsSuccess(
                products: products,
                bestSellingProducts: bestSelling,
              ));
            },
          );
        },
      );
    } catch (e) {
      emit(GetProductsFailure(e.toString()));
    }
  }
}
