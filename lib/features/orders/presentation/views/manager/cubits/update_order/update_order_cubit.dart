import 'package:bloc/bloc.dart';
import 'package:fruits_hub_dashboard/features/orders/domain/repos/orders_repo.dart';
import 'package:meta/meta.dart';

import '../../../../../../../core/enums/stautes_enum.dart';

part 'update_order_state.dart';

class UpdateOrderCubit extends Cubit<UpdateOrderState> {
  UpdateOrderCubit(this.ordersRepo) : super(UpdateOrderInitial());

  final OrdersRepo ordersRepo;

  Future<void> updateOrder(
      {required StatusEnum status, required String orderId}) async {
    emit(UpdateOrderLoading());
    final result =
        await ordersRepo.updateOrderStatus(status: status, orderId: orderId);
    result.fold((l) {
      emit(UpdateOrderFailure(message: l.message));
    }, (r) {
      emit(UpdateOrderSuccess());
    });
  }
}
