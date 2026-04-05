import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fruits_hub_dashboard/core/utils/app_text_styles.dart';
import 'package:fruits_hub_dashboard/features/orders/domain/entites/order_entity.dart';
import 'package:fruits_hub_dashboard/features/orders/presentation/views/widgets/order_detials_dialog.dart';

import '../../../../../core/enums/stautes_enum.dart';
import '../manager/cubits/update_order/update_order_cubit.dart';

class OrdersTable extends StatefulWidget {
  const OrdersTable({super.key, required this.order});

  final List<OrderEntity> order;

  @override
  State<OrdersTable> createState() => _OrdersTableState();
}

class _OrdersTableState extends State<OrdersTable> {
  @override
  Widget build(BuildContext context) {
    final sortedOrder = widget.order
      ..sort((a, b) => a.orderCount!.compareTo(b.orderCount!));

    final updateOrderCubit = context.watch<UpdateOrderCubit>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('جميع الطلبات', style: TextStyles.semiBold13),
              SizedBox(height: 10),
              DataTable(
                columns: const [
                  DataColumn(
                      label: Flexible(
                          child: FittedBox(
                              fit: BoxFit.scaleDown, child: Text('العدد')))),
                  DataColumn(
                      label: Flexible(
                          child: FittedBox(
                              fit: BoxFit.scaleDown,
                              child: Text('رقم الطلب ')))),
                  DataColumn(
                      label: Flexible(
                          child: FittedBox(
                              fit: BoxFit.scaleDown,
                              child: Text('اسم العميل')))),
                  DataColumn(
                      label: Flexible(
                          child: FittedBox(
                              fit: BoxFit.scaleDown,
                              child: Text('رقم التليفون')))),
                  DataColumn(
                      label: Flexible(
                          child: FittedBox(
                              fit: BoxFit.scaleDown, child: Text('العنوان')))),
                  DataColumn(
                      label: Flexible(
                          child: FittedBox(
                              fit: BoxFit.scaleDown,
                              child: Text('طريقه الدفع')))),
                  DataColumn(
                      label: Flexible(
                          child: FittedBox(
                              fit: BoxFit.scaleDown, child: Text('العناصر')))),
                  DataColumn(
                      label: Flexible(
                          child: FittedBox(
                              fit: BoxFit.scaleDown,
                              child: Text('المجموع الكلي')))),
                  DataColumn(
                      label: Flexible(
                          child: FittedBox(
                              fit: BoxFit.scaleDown, child: Text('الحالة')))),
                ],
                rows: sortedOrder.map((order) {
                  return DataRow(cells: [
                    DataCell(Text(order.orderCount!.toString())),
                    DataCell(Text(order.orderNum!.toString())),
                    DataCell(
                      Text(order.shippingAddressModel.name!),
                    ),
                    DataCell(
                      Text(order.shippingAddressModel.phone!),
                    ),
                    DataCell(
                      Text(order.shippingAddressModel.toString()),
                    ),
                    DataCell(
                      Text(order.paymentMethod),
                    ),
                    DataCell(
                      GestureDetector(
                        onTap: () {
                          orderDetialsDialog(
                              context, order, statusColors, updateOrderCubit);
                        },
                        child: Icon(Icons.remove_red_eye_outlined),
                      ),
                    ),
                    DataCell(Text("${order.price} جنيه")),
                    DataCell(Container(
                        padding: const EdgeInsets.all(8.0),
                        decoration: BoxDecoration(
                          color: statusColors[order.status] ?? Colors.grey,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(order.status.arabicName,
                            style: TextStyles.semiBold13))),
                  ]);
                }).toList(),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
