import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fruits_hub_dashboard/core/services/get_it.dart';
import 'package:fruits_hub_dashboard/features/auth/domain/repos/auth_repo.dart';
import 'package:fruits_hub_dashboard/features/users/presentation/views/manager/cubits/get_all_users_data_cubit/get_all_users_data_cubit.dart';

import 'package:fruits_hub_dashboard/features/users/presentation/views/widgets/users_view_body_bloc_builder.dart';

class UsersView extends StatelessWidget {
  const UsersView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => GetAllUsersDataCubit(
        getIt.get<AuthRepo>(),
      )..getAllUsersData(),
      child: UsersViewBodyBlocBuilder(),
    );
  }
}
