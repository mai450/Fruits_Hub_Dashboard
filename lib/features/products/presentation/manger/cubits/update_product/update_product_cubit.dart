import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:fruits_hub_dashboard/core/repos/products_repo/products_repo.dart';
import 'package:fruits_hub_dashboard/core/entites/product_entity.dart';

part 'update_product_state.dart';

class UpdateProductCubit extends Cubit<UpdateProductState> {
  UpdateProductCubit(this.productsRepo) : super(UpdateProductInitial());

  final ProductsRepo productsRepo;

  Future<void> updateProduct({
    required ProductEntity product,
    required String id,
  }) async {
    emit(UpdateProductLoading());
    var result = await productsRepo.updateProduct(product: product, id: id);
    result.fold((l) => emit(UpdateProductFailure(message: l.message)),
        (r) => emit(UpdateProductSuccess()));
  }

  Future<void> deleteProduct({required String id}) async {
    emit(UpdateProductLoading());
    var result = await productsRepo.deleteProduct(id: id);
    result.fold((l) => emit(UpdateProductFailure(message: l.message)),
        (r) => emit(UpdateProductSuccess()));
  }
}
