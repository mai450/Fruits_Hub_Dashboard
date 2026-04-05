import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fruits_hub_dashboard/core/helper_functions/analytics_functions.dart';
import 'package:fruits_hub_dashboard/core/utils/app_text_styles.dart';
import 'package:fruits_hub_dashboard/core/utils/widgets/content_container.dart';
import 'package:fruits_hub_dashboard/features/analytics/presentation/views/widgets/legend_item.dart';
import 'package:fruits_hub_dashboard/features/products/presentation/manger/cubits/get_products/get_products_cubit.dart';

class FruitsChart extends StatelessWidget {
  const FruitsChart({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(child: BlocBuilder<GetProductsCubit, GetProductsState>(
      builder: (context, state) {
        if (state is GetProductsSuccess) {
          final counts = countProductsByCategory(state.products);

          final percentages = calculatePercentages(counts);

          return ContentContainer(
            child: FruitsPieChart(
              percentages: percentages,
            ),
          );
        }

        if (state is GetProductsFailure) {
          return Text(
            state.message,
            style: const TextStyle(color: Colors.red),
          );
        }

        return Container();
      },
    ));
  }
}

class FruitsPieChart extends StatelessWidget {
  final Map<String, double> percentages;

  const FruitsPieChart({
    super.key,
    required this.percentages,
  });

  @override
  Widget build(BuildContext context) {
    final List<Color> colors = [
      Colors.red,
      Colors.green,
      Colors.orange,
      Colors.purple,
      Colors.blue,
      Colors.yellow,
      Colors.pink,
    ];

    final entries = percentages.entries.toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('نسبة المنتجات', style: TextStyles.bold16),
        const SizedBox(height: 15),
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(
              height: 200,
              width: 200,
              child: PieChart(
                PieChartData(
                  sectionsSpace: 4,
                  centerSpaceRadius: 50,
                  sections: List.generate(entries.length, (i) {
                    final entry = entries[i];
                    final color = colors[i % colors.length];

                    return PieChartSectionData(
                      value: entry.value,
                      color: color,
                      radius: 25,
                      title: '',
                    );
                  }),
                ),
              ),
            ),
            const SizedBox(width: 30),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: List.generate(entries.length, (i) {
                  final entry = entries[i];
                  final color = colors[i % colors.length];

                  return LegendItem(
                    color: color,
                    text: '${entry.key} — ${entry.value.toStringAsFixed(1)}%',
                  );
                }),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
