import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fruits_hub_dashboard/features/orders/presentation/views/manager/cubits/get_orders/get_orders_cubit.dart';
import 'package:fruits_hub_dashboard/features/orders/presentation/views/widgets/orders_view_body.dart';
import '../../../../../core/utils/widgets/custom_loading_view.dart';

class OrdersViewBodyBlocBuilder extends StatefulWidget {
  const OrdersViewBodyBlocBuilder({
    super.key,
  });

  @override
  State<OrdersViewBodyBlocBuilder> createState() =>
      _OrdersViewBodyBlocBuilderState();
}

class _OrdersViewBodyBlocBuilderState extends State<OrdersViewBodyBlocBuilder> {
  @override
  void initState() {
    context.read<GetOrdersCubit>().getOrders();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GetOrdersCubit, GetOrdersState>(
      builder: (context, state) {
        if (state is GetOrdersSuccess) {
          if (state.orders.isEmpty) {
            return OrdersViewBody(
              order: [],
            );
          } else {
            return OrdersViewBody(
              order: state.orders,
            );
          }
        } else if (state is GetOrdersFailure) {
          return Center(child: Text(state.message));
        } else {
          return const Center(child: CustomLoadingView());
        }
      },
    );
  }
}
