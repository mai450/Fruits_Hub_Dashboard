part of 'get_all_users_data_cubit.dart';

sealed class GetAllUsersDataState extends Equatable {
  const GetAllUsersDataState();

  @override
  List<Object> get props => [];
}

final class GetUserDataInitial extends GetAllUsersDataState {}

final class GetUserDataLoading extends GetAllUsersDataState {}

final class GetUserDataFailure extends GetAllUsersDataState {
  final String message;
  const GetUserDataFailure({required this.message});
}

final class GetUserDataSuccess extends GetAllUsersDataState {
  final List<UserEntity> users;
  final int usersCount;
  const GetUserDataSuccess({required this.users, required this.usersCount});
  @override
  List<Object> get props => [users, usersCount];
}
