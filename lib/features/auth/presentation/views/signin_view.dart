import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fruits_hub_dashboard/core/services/get_it.dart';
import 'package:fruits_hub_dashboard/features/auth/domain/repos/auth_repo.dart';
import 'package:fruits_hub_dashboard/features/auth/presentation/cubits/signin_cubit/signin_cubit.dart';

import 'widgets/signin_view_body_bloc_consumer.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key});
  static const routeName = 'login';
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SigninCubit(getIt.get<AuthRepo>()),
      child: Scaffold(
        body: SafeArea(child: SigninViewBodyBlocConsumer()),
      ),
    );
  }
}
