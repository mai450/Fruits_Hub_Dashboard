import 'package:fruits_hub_dashboard/features/orders/domain/entites/order_entity.dart';
import 'package:fruits_hub_dashboard/features/orders/domain/entites/order_product_entity.dart';
import 'package:fruits_hub_dashboard/features/orders/domain/entites/shipping_address_entity.dart';

import '../enums/stautes_enum.dart';

OrderEntity dummyOrder = OrderEntity(
  orderNum: 1153133,
  orderCount: 2,
  orderId: 'order_12345',
  uId: 'user_12345',
  date: DateTime.now().toString(),
  price: 299.99,
  status: StatusEnum.delivered,
  paymentMethod: 'Cash on Delivery',
  createdAt: DateTime.now(),
  shippingAddressModel: ShippingAddressEntity(
    name: 'Mai Awad',
    phone: '01012345678',
    city: 'Cairo',
    address: 'Nasr City, Street 10, Building 5',
  ),
  products: [
    OrderProductEntity(
      code: 'p1',
      name: 'Organic Apples',
      quantity: 2,
      price: 50.0,
      imageURL:
          'https://png.pngtree.com/background/20250107/original/pngtree-nice-background-beautiful-h5-wallpaper-imag-picture-image_15489299.jpg',
    ),
    OrderProductEntity(
      code: 'p2',
      name: 'Fresh Bananas',
      quantity: 3,
      price: 30.0,
      imageURL:
          'https://png.pngtree.com/background/20250107/original/pngtree-nice-background-beautiful-h5-wallpaper-imag-picture-image_15489299.jpg',
    ),
  ],
);
