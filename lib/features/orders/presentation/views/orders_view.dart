import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fruits_hub_dashboard/core/services/get_it.dart';
import 'package:fruits_hub_dashboard/features/orders/domain/repos/orders_repo.dart';
import 'package:fruits_hub_dashboard/features/orders/presentation/views/manager/cubits/get_orders/get_orders_cubit.dart';
import 'package:fruits_hub_dashboard/features/orders/presentation/views/widgets/orders_view_body_bloc_builder.dart';
import 'package:fruits_hub_dashboard/features/orders/presentation/views/widgets/update_order_bloc_consumer.dart';

import 'manager/cubits/update_order/update_order_cubit.dart';

class OrdersView extends StatelessWidget {
  const OrdersView({super.key});
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(providers: [
      BlocProvider(
        create: (context) => GetOrdersCubit(
          getIt.get<OrdersRepo>(),
        ),
      ),
      BlocProvider(
        create: (context) => UpdateOrderCubit(
          getIt.get<OrdersRepo>(),
        ),
      ),
    ], child: UpdateOrderBlocConsumer(child: OrdersViewBodyBlocBuilder()));
  }
}
