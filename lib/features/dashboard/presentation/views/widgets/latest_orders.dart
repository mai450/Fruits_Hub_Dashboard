import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fruits_hub_dashboard/core/enums/stautes_enum.dart';
import 'package:fruits_hub_dashboard/core/utils/app_colors.dart';
import 'package:fruits_hub_dashboard/core/utils/app_text_styles.dart';
import 'package:fruits_hub_dashboard/features/orders/presentation/views/manager/cubits/get_orders/get_orders_cubit.dart';

class LatestOrders extends StatelessWidget {
  const LatestOrders({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.sizeOf(context).width * 0.292,
      padding: EdgeInsets.symmetric(horizontal: 25, vertical: 16),
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.grey.shade200)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('الطلبات الأخيرة', style: TextStyles.semiBold16),
          const SizedBox(
            height: 20,
          ),
          BlocBuilder<GetOrdersCubit, GetOrdersState>(
            builder: (context, state) {
              if (state is GetOrdersSuccess) {
                return ListView.builder(
                    itemCount: state.orders.length,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index) {
                      return Column(
                        children: [
                          Row(
                            children: [
                              Text(
                                  "#${state.orders[index].orderNum.toString()}",
                                  style: TextStyles.semiBold16),
                              Spacer(),
                              Text(
                                  "${state.orders[index].price.toString()} جنية",
                                  style: TextStyles.semiBold16.copyWith(
                                      color: AppColors.secondaryColor)),
                            ],
                          ),
                          Row(
                            children: [
                              Text(
                                  state.orders[index].shippingAddressModel
                                          .name ??
                                      'اسم العميل',
                                  style: TextStyles.regular13
                                      .copyWith(color: Colors.black45)),
                              Spacer(),
                              Container(
                                  padding: const EdgeInsets.all(8.0),
                                  decoration: BoxDecoration(
                                    color: statusColors[
                                            state.orders[index].status] ??
                                        Colors.grey,
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Text(
                                      state.orders[index].status.arabicName,
                                      style: TextStyles.semiBold13)),
                              SizedBox(
                                width: 8,
                              ),
                              Text(r'منذ 2 ساعات',
                                  style: TextStyles.regular13
                                      .copyWith(color: Colors.black45)),
                            ],
                          ),
                          // Divider(),
                          SizedBox(
                            height: 10,
                          )
                        ],
                      );
                    });
              } else {
                return const Center(child: SizedBox());
              }
            },
          ),
        ],
      ),
    );
  }
}
