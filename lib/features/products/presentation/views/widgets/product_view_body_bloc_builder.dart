import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fruits_hub_dashboard/core/utils/widgets/custom_loading_view.dart';
import 'package:fruits_hub_dashboard/features/products/presentation/views/widgets/products_view_body.dart';

import '../../manger/cubits/get_products/get_products_cubit.dart';

class ProductViewBodyBlocBuilder extends StatelessWidget {
  const ProductViewBodyBlocBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GetProductsCubit, GetProductsState>(
      builder: (context, state) {
        if (state is GetProductsSuccess) {
          if (state.products.isEmpty) {
            return ProductsViewBody(
              product: [],
            );
          } else {
            return ProductsViewBody(
              product: state.products,
            );
          }
        } else if (state is GetProductsFailure) {
          return Text(state.message);
        } else {
          return const Center(child: CustomLoadingView());
        }
      },
    );
  }
}
