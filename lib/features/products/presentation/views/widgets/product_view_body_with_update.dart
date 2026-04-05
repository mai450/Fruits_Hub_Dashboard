import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fruits_hub_dashboard/core/helper_functions/build_error_bar.dart';
import 'package:fruits_hub_dashboard/core/utils/widgets/custom_progress_hud.dart';
import 'package:fruits_hub_dashboard/features/products/presentation/manger/cubits/get_products/get_products_cubit.dart';
import 'package:fruits_hub_dashboard/features/products/presentation/views/widgets/product_view_body_bloc_builder.dart';

import '../../manger/cubits/update_product/update_product_cubit.dart';

class ProductsViewBodyWithUpdate extends StatelessWidget {
  const ProductsViewBodyWithUpdate({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<UpdateProductCubit, UpdateProductState>(
      listener: (context, state) {
        if (state is UpdateProductSuccess) {
          context.read<GetProductsCubit>().getProducts();
          buildSnakBar(context, 'تم تحديث المنتج بنجاح');
        } else if (state is UpdateProductFailure) {
          buildSnakBar(context, state.message);
        }
      },
      builder: (context, state) {
        return CustomProgressHud(
          isLoading: state is UpdateProductLoading,
          child: ProductViewBodyBlocBuilder(),
        );
      },
    );
  }
}
