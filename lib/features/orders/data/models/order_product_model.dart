import '../../domain/entites/order_product_entity.dart';

class OrderProductModel {
  final int quantity;
  final String name;
  final num price;
  final String code;
  String? imageURL;

  OrderProductModel(
      {required this.quantity,
      required this.name,
      required this.price,
      required this.code,
      this.imageURL});
  factory OrderProductModel.fromJson(Map<String, dynamic> json) =>
      OrderProductModel(
        quantity: json['quantity'],
        name: json['name'],
        price: json['price'],
        code: json['code'],
        imageURL: json['imageURL'],
      );
  toJson() => {
        'quantity': quantity,
        'name': name,
        'price': price,
        'code': code,
        'imageURL': imageURL
      };

  OrderProductEntity toEntity() => OrderProductEntity(
      quantity: quantity,
      name: name,
      price: price,
      code: code,
      imageURL: imageURL);
}
