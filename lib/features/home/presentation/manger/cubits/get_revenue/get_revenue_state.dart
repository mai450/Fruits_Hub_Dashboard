part of 'get_revenue_cubit.dart';

sealed class GetRevenueState extends Equatable {
  const GetRevenueState();

  @override
  List<Object> get props => [];
}

final class GetRevenueInitial extends GetRevenueState {}

final class GetRevenueLoading extends GetRevenueState {}

final class GetRevenueSuccess extends GetRevenueState {
  final double revenue;
  const GetRevenueSuccess({required this.revenue});
}

final class GetRevenueFailure extends GetRevenueState {
  final String message;
  const GetRevenueFailure({required this.message});
}
