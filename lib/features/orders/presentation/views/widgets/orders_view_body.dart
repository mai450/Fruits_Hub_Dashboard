import 'package:flutter/material.dart';
import 'package:fruits_hub_dashboard/core/utils/app_text_styles.dart';
import 'package:fruits_hub_dashboard/features/orders/domain/entites/order_entity.dart';
import 'package:fruits_hub_dashboard/features/orders/presentation/views/widgets/orders_table.dart';

import '../../../../../core/utils/widgets/content_container.dart';

class OrdersViewBody extends StatelessWidget {
  const OrdersViewBody({super.key, required this.order});

  final List<OrderEntity> order;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('الطلبات', style: TextStyles.bold19),
        SizedBox(height: 10),
        Text('إدارة وتتبع جميع طلبات العملاء',
            style: TextStyles.semiBold13.copyWith(color: Colors.black45)),
        SizedBox(height: 20),
        ContentContainer(
            width: MediaQuery.of(context).size.width * 0.8,
            child: OrdersTable(order: order)),
      ],
    );
  }
}
