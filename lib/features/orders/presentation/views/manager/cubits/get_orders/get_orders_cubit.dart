import 'dart:async';
import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:fruits_hub_dashboard/features/orders/domain/entites/order_entity.dart';
import 'package:fruits_hub_dashboard/features/orders/domain/repos/orders_repo.dart';
import 'package:meta/meta.dart';

part 'get_orders_state.dart';

class GetOrdersCubit extends Cubit<GetOrdersState> {
  GetOrdersCubit(this.ordersRepo) : super(GetOrdersInitial());
  final OrdersRepo ordersRepo;
  StreamSubscription? subscription;
  int orderLenght = 0;
  void getOrders() {
    emit(GetOrdersLoading());
    subscription = ordersRepo.getOrders().listen((order) {
      order.fold((l) {
        emit(GetOrdersFailure(message: l.message));
      }, (r) {
        log('عدد الطلبات = ${r.length}');
        orderLenght = r.length;
        emit(GetOrdersSuccess(orders: r));
      });
    });
  }

  @override
  Future<void> close() {
    subscription?.cancel();
    return super.close();
  }
}
