import 'package:bloc/bloc.dart';
import 'package:fruits_hub_dashboard/core/repos/images_repo/images_repo.dart';
import 'package:fruits_hub_dashboard/core/repos/products_repo/products_repo.dart';
import 'package:meta/meta.dart';

import '../../../../../../core/entites/product_entity.dart';

part 'add_product_state.dart';

class AddProductCubit extends Cubit<AddProductState> {
  AddProductCubit(this.imagesRepo, this.productsRepo)
      : super(AddProductInitial());
  final ImagesRepo imagesRepo;
  final ProductsRepo productsRepo;

  Future<void> addProduct(ProductEntity addProductInputEntity) async {
    emit(AddProductLoading());

    var result = await imagesRepo.uploadImage(
      fileBytes: addProductInputEntity.fileBytes!,
      fileName: addProductInputEntity.fileName!,
    );
    result.fold((l) {
      emit(AddProductFailure(message: l.message));
    }, (url) async {
      addProductInputEntity.imageURL = url;

      var result = await productsRepo.addProduct(addProductInputEntity);
      result.fold((l) {
        emit(AddProductFailure(message: l.message));
      }, (r) => emit(AddProductSuccess()));
    });
  }
}
