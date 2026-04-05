import 'package:flutter/material.dart';
import 'package:fruits_hub_dashboard/core/enums/stautes_enum.dart';
import 'package:fruits_hub_dashboard/core/utils/app_text_styles.dart';
import 'package:fruits_hub_dashboard/core/utils/widgets/drop_down_menu.dart';
import 'package:fruits_hub_dashboard/features/orders/domain/entites/order_entity.dart';
import 'package:fruits_hub_dashboard/features/orders/presentation/views/manager/cubits/update_order/update_order_cubit.dart';

Future<dynamic> orderDetialsDialog(BuildContext context, OrderEntity order,
    Map<StatusEnum, Color> statusColors, UpdateOrderCubit updateOrderCubit) {
  return showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Row(
            children: [
              Text('تفاصيل الطلب رقم ${order.orderNum}'),
              Spacer(),
              IconButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  icon: Icon(Icons.close)),
            ],
          ),
          content: Column(mainAxisSize: MainAxisSize.min, children: [
            Row(
              children: [
                Text('تاريخ الطلب: '),
                Text(order.date.toString()),
              ],
            ),
            Row(
              children: [
                Text('عدد العناصر: '),
                Text(order.products.length.toString()),
              ],
            ),
            Row(
              children: [
                Text('حالة الطلب: '),
                Text(
                  order.status.arabicName.toString(),
                  style: TextStyles.semiBold13
                      .copyWith(color: statusColors[order.status]),
                ),
              ],
            ),
            DataTable(
                columns: [
                  DataColumn(label: Text('اسم المنتج')),
                  DataColumn(label: Text('العدد')),
                  DataColumn(label: Text('السعر')),
                ],
                rows: order.products.map((product) {
                  return DataRow(cells: [
                    DataCell(Text(product.name)),
                    DataCell(Text(product.quantity.toString())),
                    DataCell(Text(product.price.toString())),
                  ]);
                }).toList()),
            Row(children: [
              Text('حالة الطلب: '),
              SizedBox(
                width: 20,
              ),
              DropDownMenu(
                value: order.status.name,
                onChanged: (String? newValue) {
                  final newStatus = StatusEnum.values.firstWhere(
                    (e) => e.name == newValue,
                  );

                  updateOrderCubit.updateOrder(
                    status: newStatus,
                    orderId: order.orderId.toString(),
                  );

                  Navigator.pop(context);
                },
                items: StatusEnum.values
                    .map<DropdownMenuItem<String>>((StatusEnum value) {
                  return DropdownMenuItem<String>(
                    value: value.name,
                    child: Text(value.arabicName),
                  );
                }).toList(),
              ),
            ]),
          ]),
        );
      });
}
