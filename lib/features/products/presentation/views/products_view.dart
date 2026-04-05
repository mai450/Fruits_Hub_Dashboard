import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fruits_hub_dashboard/core/services/get_it.dart';
import 'package:fruits_hub_dashboard/features/products/presentation/manger/cubits/get_products/get_products_cubit.dart';
import 'package:fruits_hub_dashboard/features/products/presentation/manger/cubits/update_product/update_product_cubit.dart';
import 'package:fruits_hub_dashboard/features/products/presentation/views/widgets/product_view_body_with_update.dart';
import '../../../../core/repos/products_repo/products_repo.dart';

class ProductsView extends StatelessWidget {
  const ProductsView({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) =>
              GetProductsCubit(getIt.get<ProductsRepo>())..getProducts(),
        ),
        BlocProvider(
          create: (context) => UpdateProductCubit(getIt.get<ProductsRepo>()),
        ),
      ],
      child: ProductsViewBodyWithUpdate(),
    );
  }
}
