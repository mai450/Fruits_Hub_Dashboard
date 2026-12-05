import 'dart:async';
import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:fruits_hub_dashboard/features/auth/domain/entites/user_entity.dart';
import 'package:fruits_hub_dashboard/features/auth/domain/repos/auth_repo.dart';

part 'get_all_users_data_state.dart';

class GetAllUsersDataCubit extends Cubit<GetAllUsersDataState> {
  GetAllUsersDataCubit(this.authRepo) : super(GetUserDataInitial());
  final AuthRepo authRepo;

  List<UserEntity> usersList = [];

  int usersCount = 0;
  StreamSubscription? subscription;

  void getAllUsersData() {
    //   emit(GetUserDataLoading());
    //   final result = await authRepo.getAllUsers();
    //   result.fold(
    //     (failure) => emit(GetUserDataFailure(message: failure.message)),
    //     (user) {
    //       usersList = user;
    //       usersCount =
    //           usersCount = usersList.where((u) => u.userName != 'admin').length;

    //       emit(GetUserDataSuccess(
    //         users: usersList,
    //       ));

    //       emit(GetUserDataSuccess(
    //         users: user,
    //       ));
    //     },
    //   );
    // }

    emit(GetUserDataLoading());
    log('🔥 Stream Fired');
    subscription = authRepo.getAllUsers().listen((result) {
      result.fold(
        (failure) {
          emit(GetUserDataFailure(message: failure.message));
        },
        (users) {
          log('Users Count = ${users.length}');

          usersList = users;

          usersCount = users.where((u) => u.userName != 'admin').length;

          emit(GetUserDataSuccess(users: users, usersCount: usersCount));
        },
      );
    });
  }

  @override
  Future<void> close() {
    subscription?.cancel();
    return super.close();
  }
}
