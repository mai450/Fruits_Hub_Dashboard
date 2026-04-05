import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fruits_hub_dashboard/core/entites/product_entity.dart';
import 'package:fruits_hub_dashboard/features/products/presentation/manger/cubits/update_product/update_product_cubit.dart';

void deleteProductDialog(BuildContext perentContext, ProductEntity product) {
  showDialog(
    context: perentContext,
    builder: (context) {
      return AlertDialog(
        title: Text('هل تريد حذف المنتج؟'),
        content: Text('لن يتم استعادة المنتج بعد الحذف'),
        actions: [
          TextButton(
            child: Text('لا'),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
          TextButton(
            child: Text('نعم'),
            onPressed: () {
              perentContext
                  .read<UpdateProductCubit>()
                  .deleteProduct(id: product.id!);
              Navigator.pop(context);
            },
          ),
        ],
      );
    },
  );
}
