import 'dart:developer';

import 'package:dartz/dartz.dart';
import 'package:fruits_hub_dashboard/core/enums/stautes_enum.dart';

import 'package:fruits_hub_dashboard/core/errors/failures.dart';
import 'package:fruits_hub_dashboard/core/services/data_base_services.dart';
import 'package:fruits_hub_dashboard/features/orders/data/models/order_model.dart';

import 'package:fruits_hub_dashboard/features/orders/domain/entites/order_entity.dart';

import '../../../../core/utils/backend_endpoint.dart';
import '../../domain/repos/orders_repo.dart';

class OrdersRepoImple implements OrdersRepo {
  final DataBaseServices dataBaseServices;

  OrdersRepoImple({required this.dataBaseServices});
  @override
  Stream<Either<Failure, List<OrderEntity>>> getOrders() async* {
    try {
      await for (var data
          in dataBaseServices.streamData(path: BackendEndpoint.getOrders)) {
        List<OrderEntity> orders = (data as List<dynamic>)
            .map<OrderEntity>((e) => OrderModel.fromJson(e).toEntity())
            .toList();
        yield Right(orders);
      }
    } catch (e) {
      log(e.toString());
      yield Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> updateOrderStatus(
      {required StatusEnum status, required String orderId}) async {
    try {
      await dataBaseServices.updateData(
        path: BackendEndpoint.updateOrders,
        docId: orderId,
        data: {'status': status.arabicName},
      );
      return Right(null);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
