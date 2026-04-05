import 'package:flutter/material.dart';
import 'package:fruits_hub_dashboard/core/utils/app_text_styles.dart';
import 'package:fruits_hub_dashboard/core/utils/widgets/content_container.dart';
import 'package:fruits_hub_dashboard/features/dashboard/presentation/views/widgets/dashboard_details.dart';
import 'package:fruits_hub_dashboard/features/analytics/presentation/views/widgets/fruits_chart.dart';
import 'package:fruits_hub_dashboard/features/analytics/presentation/views/widgets/sales_chart.dart';
import 'package:fruits_hub_dashboard/features/analytics/presentation/views/widgets/top_fruits_chart.dart';

class AnalyticsView extends StatelessWidget {
  const AnalyticsView({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text('نظرة عامة على لوحة التحكم', style: TextStyles.bold19),
      const SizedBox(
        height: 10,
      ),
      Text('مرحباً بعودتك! إليك ما يحدث في متجرك اليوم',
          style: TextStyles.semiBold13.copyWith(color: Colors.black45)),
      const SizedBox(
        height: 40,
      ),
      DashBoardDetails(),
      SizedBox(
        height: 30,
      ),
      ContentContainer(child: SalesLineChart()),
      const SizedBox(height: 30),
      Row(
        children: [
          TopFruitsChart(),
          SizedBox(width: 20),
          FruitsChart(),
        ],
      ),
    ]));
  }
}
