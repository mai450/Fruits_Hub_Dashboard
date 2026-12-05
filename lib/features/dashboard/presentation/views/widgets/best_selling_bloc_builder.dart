import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fruits_hub_dashboard/core/utils/app_colors.dart';
import 'package:fruits_hub_dashboard/core/utils/app_text_styles.dart';

import '../../../../products/presentation/manger/cubits/get_products/get_products_cubit.dart';

class BestSellingBlocBuilder extends StatelessWidget {
  const BestSellingBlocBuilder({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GetProductsCubit, GetProductsState>(
      builder: (context, state) {
        if (state is GetProductsSuccess) {
          return ListView.builder(
              itemCount: state.bestSellingProducts.length,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemBuilder: (context, index) {
                return ListTile(
                  leading: SizedBox(
                    width: 50,
                    height: 50,
                    child: Image.network(
                      state.bestSellingProducts[index].imageURL ??
                          'https://impactify.io/wp-content/uploads/2024/05/placeholder-5.png',
                      fit: BoxFit.contain,
                    ),
                  ),
                  title: Text(state.bestSellingProducts[index].name,
                      style: TextStyles.semiBold13),
                  subtitle: Text(state.bestSellingProducts[index].categoryName,
                      style:
                          TextStyles.regular13.copyWith(color: Colors.black45)),
                  trailing: Text(
                    state.bestSellingProducts[index].price.toString(),
                    style: TextStyles.bold16
                        .copyWith(color: AppColors.primaryColor),
                  ),
                );
              });
        } else if (state is GetProductsFailure) {
          log(state.message);
          return Text(state.message);
        } else {
          return const SizedBox();
        }
      },
    );
  }
}
