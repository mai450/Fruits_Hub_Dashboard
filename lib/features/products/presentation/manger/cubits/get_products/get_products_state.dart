part of 'get_products_cubit.dart';

sealed class GetProductsState extends Equatable {
  const GetProductsState();

  @override
  List<Object> get props => [];
}

final class GetProductsInitial extends GetProductsState {}

final class GetProductsLoading extends GetProductsState {}

class GetProductsSuccess extends GetProductsState {
  final List<ProductEntity> products;
  final List<ProductEntity> bestSellingProducts;

  const GetProductsSuccess({
    required this.products,
    required this.bestSellingProducts,
  });
  @override
  List<Object> get props => [
        products,
        bestSellingProducts,
      ];
}

final class GetProductsFailure extends GetProductsState {
  final String message;
  const GetProductsFailure(this.message);
}
