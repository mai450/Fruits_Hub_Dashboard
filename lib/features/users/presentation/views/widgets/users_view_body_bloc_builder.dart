import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fruits_hub_dashboard/core/utils/widgets/custom_loading_view.dart';
import 'package:fruits_hub_dashboard/features/users/presentation/views/manager/cubits/get_all_users_data_cubit/get_all_users_data_cubit.dart';
import 'package:fruits_hub_dashboard/features/users/presentation/views/widgets/users_view_body.dart';

class UsersViewBodyBlocBuilder extends StatelessWidget {
  const UsersViewBodyBlocBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GetAllUsersDataCubit, GetAllUsersDataState>(
      builder: (context, state) {
        if (state is GetUserDataSuccess) {
          if (state.users.isEmpty) {
            return UsersViewBody(
              users: [],
            );
          } else {
            return UsersViewBody(
              users: state.users,
            );
          }
        } else if (state is GetUserDataFailure) {
          return Center(child: Text(state.message));
        } else {
          return const Center(child: CustomLoadingView());
        }
      },
    );
  }
}
