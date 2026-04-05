import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fruits_hub_dashboard/features/auth/domain/repos/auth_repo.dart';
import 'package:fruits_hub_dashboard/features/auth/presentation/views/widgets/signup_view_body_bloc_consumer.dart';

import '../../../../core/services/get_it.dart';
import '../cubits/signup_cubit/signup_cubit.dart';

class SignUpView extends StatelessWidget {
  const SignUpView({super.key});
  static const routeName = 'sign-up';
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SignupCubit(getIt.get<AuthRepo>()),
      child: Scaffold(body: SafeArea(child: SignupBodyBlocConsumer())),
    );
  }
}
