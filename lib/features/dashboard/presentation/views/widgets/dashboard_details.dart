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
            return DashBoardContainer(
              text: 'إجمالي الإيرادات',
              icon: Icons.monetization_on_outlined,
              number: '0',
            );
          },
        ),
        SizedBox(width: 20),
        BlocBuilder<GetProductsCubit, GetProductsState>(
          builder: (context, state) {
            if (state is GetProductsSuccess) {
              return DashBoardContainer(
                text: 'عدد المنتجات',
                icon: Icons.store,
                number: state.products.length.toString(),
              );
            }

            return const DashBoardContainer(
                text: 'عدد المنتجات', icon: Icons.store, number: '0');
          },
        ),
        // DashBoardContainer(
        //   text: 'عدد المنتجات',
        //   icon: Icons.store,
        //   number: context.watch<GetProductsCubit>().productsLenght.toString(),
        // ),
        SizedBox(width: 20),
        DashBoardContainer(
          text: 'عدد الطلبات',
          icon: Icons.shopping_cart_outlined,
          number: context.watch<GetOrdersCubit>().orderLenght.toString(),
        ),
        SizedBox(width: 20),
        // DashBoardContainer(
        //   text: 'عدد المستخدمين',
        //   icon: Icons.person,
        //   number: context.watch<GetAllUsersDataCubit>().usersCount.toString(),
        // ),
        BlocBuilder<GetAllUsersDataCubit, GetAllUsersDataState>(
          builder: (context, state) {
            if (state is GetUserDataSuccess) {
              final count =
                  state.users.where((u) => u.userName != 'admin').length;

              return DashBoardContainer(
                text: 'عدد المستخدمين',
                icon: Icons.person,
                number: count.toString(),
              );
            }

            return const DashBoardContainer(
              text: 'عدد المستخدمين',
              icon: Icons.person,
              number: '0',
            );
          },
        )
      ],
    );
  }
}
