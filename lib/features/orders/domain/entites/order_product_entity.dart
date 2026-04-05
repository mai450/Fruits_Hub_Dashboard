class OrderProductEntity {
  final int quantity;
  final String name;
  final num price;
  final String code;
  String? imageURL;

  OrderProductEntity(
      {required this.quantity,
      required this.name,
      required this.price,
      required this.code,
      this.imageURL});
}
