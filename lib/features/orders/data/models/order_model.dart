import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../../core/enums/stautes_enum.dart';
import '../../domain/entites/order_entity.dart';
import 'order_product_model.dart';
import 'shipping_address_model.dart';

class OrderModel {
  final int? orderNum;
  final int? orderCount;
  final String? orderId;
  final String date;
  final double price;
  final String uId;
  final List<OrderProductModel> products;
  final ShippingAddressModel shippingAddressModel;
  final String paymentMethod;
  final String status;
  final DateTime createdAt;

  OrderModel(
      {required this.products,
      required this.uId,
      required this.orderId,
      required this.date,
      required this.orderNum,
      required this.orderCount,
      required this.status,
      required this.price,
      required this.shippingAddressModel,
      required this.paymentMethod,
      required this.createdAt});
  factory OrderModel.fromJson(Map<String, dynamic> json) => OrderModel(
        orderNum: json['orderNum'],
        orderCount: json['orderCount'],
        price: json['price'],
        uId: json['uId'],
        date: json['date'],
        orderId: json['orderId'],
        products: List<OrderProductModel>.from(json['products']
            .map((e) => OrderProductModel.fromJson(e))
            .toList()),
        shippingAddressModel:
            ShippingAddressModel.fromJson(json['shippingAddressModel']),
        paymentMethod: json['paymentMethod'],
        status: json['status'],
        createdAt: (json['createdAt'] as Timestamp).toDate(),
      );

  toJson() => {
        'price': price,
        'uId': uId,
        'orderId': orderId,
        'status': StatusEnum.pending.arabicName,
        'products': products.map((e) => e.toJson()).toList(),
        'shippingAddressModel': shippingAddressModel.toJson(),
        'paymentMethod': paymentMethod,
        'orderNum': orderNum,
        'orderCount': orderCount,
        'createdAt': Timestamp.fromDate(createdAt),
      };

  toEntity() => OrderEntity(
      orderNum: orderNum,
      orderCount: orderCount,
      orderId: orderId,
      date: date,
      price: price,
      uId: uId,
      products: products.map((e) => e.toEntity()).toList(),
      shippingAddressModel: shippingAddressModel.toEntity(),
      paymentMethod: paymentMethod,
      status: fetchStatus(),
      createdAt: createdAt);

  StatusEnum fetchStatus() {
    return StatusEnum.values.firstWhere((element) {
      var enumStatue = element.arabicName.toString();
      return enumStatue == status;
    });
  }
}
