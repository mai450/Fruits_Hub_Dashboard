import 'package:dartz/dartz.dart';
import 'package:fruits_hub_dashboard/core/enums/stautes_enum.dart';
import 'package:fruits_hub_dashboard/features/orders/domain/entites/order_entity.dart';

import '../../../../core/errors/failures.dart';

abstract class OrdersRepo {
  Stream<Either<Failure, List<OrderEntity>>> getOrders();

  Future<Either<Failure, void>> updateOrderStatus(
      {required StatusEnum status, required String orderId});
}
