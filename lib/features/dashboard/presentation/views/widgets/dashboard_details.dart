import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fruits_hub_dashboard/features/home/presentation/manger/cubits/get_revenue/get_revenue_cubit.dart';
import 'package:fruits_hub_dashboard/features/dashboard/presentation/views/widgets/dashboard_container.dart';
import 'package:fruits_hub_dashboard/features/orders/presentation/views/manager/cubits/get_orders/get_orders_cubit.dart';
import 'package:fruits_hub_dashboard/features/products/presentation/manger/cubits/get_products/get_products_cubit.dart';
import 'package:fruits_hub_dashboard/features/users/presentation/views/manager/cubits/get_all_users_data_cubit/get_all_users_data_cubit.dart';

class DashBoardDetails extends StatelessWidget {
  const DashBoardDetails({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        BlocBuilder<GetRevenueCubit, GetRevenueState>(
          buildWhen: (previous, current) => current is GetRevenueSuccess,
          builder: (context, state) {
            if (state is GetRevenueSuccess) {
              return DashBoardContainer(
                text: 'إجمالي الإيرادات',
                icon: Icons.monetization_on_outlined,
                number: state.revenue.toString(),
              );
            }
            return Container();
          },
        ),
        SizedBox(width: 20),
        DashBoardContainer(
          text: 'عدد المنتجات',
          icon: Icons.store,
          number: context.watch<GetProductsCubit>().productsLenght.toString(),
        ),
        SizedBox(width: 20),
        DashBoardContainer(
          text: 'عدد الطلبات',
          icon: Icons.shopping_cart_outlined,
          number: context.watch<GetOrdersCubit>().orderLenght.toString(),
        ),
        SizedBox(width: 20),
        DashBoardContainer(
          text: 'عدد المستخدمين',
          icon: Icons.person,
          number: context.watch<GetAllUsersDataCubit>().usersCount.toString(),
        ),
      ],
    );
  }
}
