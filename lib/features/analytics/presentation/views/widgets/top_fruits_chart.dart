import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fruits_hub_dashboard/core/helper_functions/analytics_functions.dart';
import 'package:fruits_hub_dashboard/core/utils/app_text_styles.dart';
import 'package:fruits_hub_dashboard/core/utils/widgets/content_container.dart';
import 'package:fruits_hub_dashboard/features/orders/presentation/views/manager/cubits/get_orders/get_orders_cubit.dart';

class TopFruitsChart extends StatelessWidget {
  const TopFruitsChart({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(child: BlocBuilder<GetOrdersCubit, GetOrdersState>(
      builder: (context, state) {
        if (state is GetOrdersSuccess) {
          final sales = getFruitsSales(state.orders);
          final topFruits = getTopFruits(sales);
          return ContentContainer(
              child: TopFruitsBarChart(
            topFruits: topFruits,
          ));
        }

        return const Text('فشل تحميل البيانات');
      },
    ));
  }
}

class TopFruitsBarChart extends StatelessWidget {
  final List<MapEntry<String, int>> topFruits;

  const TopFruitsBarChart({
    super.key,
    required this.topFruits,
  });

  @override
  Widget build(BuildContext context) {
    final colors = [
      Colors.red,
      Colors.green,
      Colors.orange,
      Colors.blue,
      Colors.purple,
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('أكثر المنتجات مبيعا', style: TextStyles.bold16),
        const SizedBox(height: 15),
        SizedBox(
          height: 200,
          child: BarChart(
            BarChartData(
              barGroups: List.generate(topFruits.length, (index) {
                final fruit = topFruits[index];

                return BarChartGroupData(
                  x: index,
                  barRods: [
                    BarChartRodData(
                      toY: fruit.value.toDouble(),
                      color: colors[index % colors.length],
                      width: 22,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ],
                );
              }),
              titlesData: FlTitlesData(
                leftTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: true,
                    reservedSize: 40,
                    getTitlesWidget: (value, meta) {
                      return Text(value.toInt().toString());
                    },
                  ),
                ),
                topTitles:
                    const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                rightTitles:
                    const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                bottomTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: true,
                    reservedSize: 60,
                    getTitlesWidget: (value, meta) {
                      final index = value.toInt();
                      if (index < 0 || index >= topFruits.length) {
                        return const SizedBox.shrink();
                      }
                      return Padding(
                        padding: const EdgeInsets.only(top: 8, left: 8),
                        child: SizedBox(
                          width: 50,
                          child: Text(
                            topFruits[index].key,
                            style: const TextStyle(fontSize: 12),
                            textAlign: TextAlign.center,
                            maxLines: 2, // 👈 يكسر على سطرين
                            overflow: TextOverflow.visible,
                            softWrap: true,
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
              borderData: FlBorderData(show: false),
              gridData: FlGridData(show: true),
              barTouchData: BarTouchData(
                enabled: true,
                touchTooltipData: BarTouchTooltipData(
                  getTooltipColor: (_) => Colors.grey.shade200,
                  getTooltipItem: (group, groupIndex, rod, rodIndex) {
                    final fruit = topFruits[group.x.toInt()];
                    return BarTooltipItem(
                      '${fruit.key}\n${fruit.value} بيع',
                      const TextStyle(color: Colors.black),
                    );
                  },
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
