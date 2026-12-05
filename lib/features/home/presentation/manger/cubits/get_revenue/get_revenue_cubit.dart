import 'dart:async';
import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:fruits_hub_dashboard/features/orders/domain/repos/orders_repo.dart';

part 'get_revenue_state.dart';

class GetRevenueCubit extends Cubit<GetRevenueState> {
  GetRevenueCubit(this.ordersRepo) : super(GetRevenueInitial());

  final OrdersRepo ordersRepo;

  StreamSubscription? subscription;

  void getRevenus() {
    emit(GetRevenueLoading());
    subscription = ordersRepo.getOrders().listen((order) {
      order.fold((l) {
        emit(GetRevenueFailure(message: l.message));
      }, (r) {
        log("Orders Count = ${r.length}");
        final totalRevenue = r
            .where((e) => e.status.arabicName == 'تم التسليم')
            .fold<double>(0, (sum, e) => sum + e.price);
        log("Revenue = $totalRevenue");

        emit(GetRevenueSuccess(revenue: totalRevenue));
      });
    });
  }

  @override
  Future<void> close() {
    subscription?.cancel();
    return super.close();
  }
}
