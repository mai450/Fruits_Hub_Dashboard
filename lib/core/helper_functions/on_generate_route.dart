import 'package:flutter/material.dart';
import 'package:fruits_hub_dashboard/features/auth/presentation/views/sign_up_view.dart';
import 'package:fruits_hub_dashboard/features/auth/presentation/views/signin_view.dart';

import '../../features/add_product/presentation/view/add_product_view.dart';
import '../../features/home/presentation/views/home_view.dart';

Route<dynamic> onGenerateRoute(RouteSettings settings) {
  switch (settings.name) {
    case HomeView.routeName:
      return MaterialPageRoute(builder: (_) => const HomeView());
    case LoginView.routeName:
      return MaterialPageRoute(builder: (_) => const LoginView());
    case SignUpView.routeName:
      return MaterialPageRoute(builder: (_) => const SignUpView());

    case AddProductView.routeName:
      return MaterialPageRoute(builder: (_) => const AddProductView());

    default:
      return MaterialPageRoute(builder: (_) => const Placeholder());
  }
}
