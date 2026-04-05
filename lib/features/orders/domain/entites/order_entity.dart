import 'package:fruits_hub_dashboard/features/orders/domain/entites/order_product_entity.dart';
import 'package:fruits_hub_dashboard/features/orders/domain/entites/shipping_address_entity.dart';

import '../../../../core/enums/stautes_enum.dart';

class OrderEntity {
  final int? orderNum;
  final int? orderCount;
  final String? orderId;
  final String date;
  final DateTime createdAt;
  final double price;
  final String uId;
  final List<OrderProductEntity> products;
  final ShippingAddressEntity shippingAddressModel;
  final String paymentMethod;
  StatusEnum status;

  OrderEntity(
      {required this.products,
      required this.orderCount,
      required this.orderNum,
      required this.orderId,
      required this.date,
      required this.uId,
      required this.status,
      required this.price,
      required this.shippingAddressModel,
      required this.paymentMethod,
      required this.createdAt});
}
