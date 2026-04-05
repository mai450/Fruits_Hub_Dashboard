import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fruits_hub_dashboard/core/helper_functions/build_error_bar.dart';
import 'package:fruits_hub_dashboard/features/home/presentation/manger/cubits/get_revenue/get_revenue_cubit.dart';
import 'package:fruits_hub_dashboard/features/orders/presentation/views/manager/cubits/update_order/update_order_cubit.dart';

import '../../../../../core/utils/widgets/custom_progress_hud.dart';

class UpdateOrderBlocConsumer extends StatelessWidget {
  const UpdateOrderBlocConsumer({super.key, required this.child});
  final Widget child;
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<UpdateOrderCubit, UpdateOrderState>(
      listener: (context, state) {
        if (state is UpdateOrderSuccess) {
          buildSnakBar(context, 'تم تحديث الطلب بنجاح');
          context.read<GetRevenueCubit>().getRevenus();
        }
        if (state is UpdateOrderFailure) {
          buildSnakBar(context, state.message);
        }
      },
      builder: (context, state) {
        return CustomProgressHud(
          isLoading: state is UpdateOrderLoading,
          child: child,
        );
      },
    );
  }
}
