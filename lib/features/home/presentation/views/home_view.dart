import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fruits_hub_dashboard/core/repos/products_repo/products_repo.dart';
import 'package:fruits_hub_dashboard/core/services/get_it.dart';
import 'package:fruits_hub_dashboard/features/auth/domain/repos/auth_repo.dart';
import 'package:fruits_hub_dashboard/features/auth/presentation/cubits/sign_out_cubit/sign_out_cubit.dart';
import 'package:fruits_hub_dashboard/features/home/presentation/manger/cubits/get_revenue/get_revenue_cubit.dart';
import 'package:fruits_hub_dashboard/features/home/presentation/views/widgets/home_view_body.dart';
import 'package:fruits_hub_dashboard/features/orders/domain/repos/orders_repo.dart';
import 'package:fruits_hub_dashboard/features/products/presentation/manger/cubits/get_products/get_products_cubit.dart';
import 'package:fruits_hub_dashboard/features/users/presentation/views/manager/cubits/get_all_users_data_cubit/get_all_users_data_cubit.dart';

import '../../../orders/presentation/views/manager/cubits/get_orders/get_orders_cubit.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  static const routeName = 'home-view';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (context) =>
                GetAllUsersDataCubit(getIt.get<AuthRepo>())..getAllUsersData(),
          ),
          BlocProvider(
            create: (context) =>
                GetProductsCubit(getIt.get<ProductsRepo>())..getProducts(),
          ),
          BlocProvider(
            create: (context) =>
                GetOrdersCubit(getIt.get<OrdersRepo>())..getOrders(),
          ),
          BlocProvider(
            create: (context) =>
                GetRevenueCubit(getIt.get<OrdersRepo>())..getRevenus(),
          ),
          BlocProvider(
            create: (context) => SignOutCubit(getIt.get<AuthRepo>()),
          ),
        ],
        child: HomeViewBody(),
      ),
    );
  }
}
