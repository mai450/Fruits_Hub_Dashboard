import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fruits_hub_dashboard/core/helper_functions/analytics_functions.dart';
import 'package:fruits_hub_dashboard/core/utils/app_colors.dart';
import 'package:fruits_hub_dashboard/core/utils/app_text_styles.dart';
import 'package:fruits_hub_dashboard/features/orders/presentation/views/manager/cubits/get_orders/get_orders_cubit.dart';

class SalesLineChart extends StatelessWidget {
  const SalesLineChart({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GetOrdersCubit, GetOrdersState>(
        builder: (context, state) {
      if (state is GetOrdersSuccess) {
        final spots = mapOrdersToMonthlySales(state.orders);
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('المبيعات الشهرية', style: TextStyles.bold16),
            const SizedBox(height: 15),
            AspectRatio(
              aspectRatio: 3.4,
              child: LineChart(
                LineChartData(
                  gridData: FlGridData(show: true),
                  titlesData: FlTitlesData(
                    show: true,
                    leftTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 40, // مهم جدًا
                      ),
                    ),
                    topTitles: const AxisTitles(
                        sideTitles: SideTitles(showTitles: false)),
                    rightTitles: const AxisTitles(
                        sideTitles: SideTitles(showTitles: false)),
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        interval: 1,
                        reservedSize: 42,
                        getTitlesWidget: (value, meta) {
                          final index = value.toInt();
                          if (index < 0 || index > 11) {
                            return const SizedBox.shrink();
                          }
                          return Padding(
                            padding: const EdgeInsets.only(top: 8),
                            child: Text(
                              arabicMonths[index],
                              style: const TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                  borderData: FlBorderData(show: false),
                  lineTouchData: LineTouchData(
                    enabled: true,
                    touchTooltipData: LineTouchTooltipData(
                      getTooltipColor: (value) => Colors.grey.shade200,
                      getTooltipItems: (touchedSpots) {
                        return touchedSpots.map((spot) {
                          final month = arabicMonths[spot.x.toInt()];
                          return LineTooltipItem(
                            '$month\n${spot.y.toStringAsFixed(0)} ج.م',
                            const TextStyle(color: Colors.black),
                          );
                        }).toList();
                      },
                    ),
                  ),
                  lineBarsData: [
                    LineChartBarData(
                      color: AppColors.lightPrimaryColor,
                      spots: spots,
                      isCurved: true,
                      barWidth: 2,
                      dotData: FlDotData(
                        show: true,
                        getDotPainter: (spot, percent, barData, index) =>
                            FlDotCirclePainter(
                                radius: 4,
                                color: Colors.white,
                                strokeColor: AppColors.primaryColor,
                                strokeWidth: 3),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        );
      }
      return Container();
    });
  }
}

const List<String> arabicMonths = [
  'يناير',
  'فبراير',
  'مارس',
  'أبريل',
  'مايو',
  'يونيو',
  'يوليو',
  'أغسطس',
  'سبتمبر',
  'أكتوبر',
  'نوفمبر',
  'ديسمبر',
];
