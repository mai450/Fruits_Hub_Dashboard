import 'package:flutter/material.dart';
import 'package:fruits_hub_dashboard/core/utils/app_text_styles.dart';
import 'package:fruits_hub_dashboard/features/dashboard/presentation/views/widgets/best_selling_bloc_builder.dart';

class BestSelling extends StatelessWidget {
  const BestSelling({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
        width: MediaQuery.sizeOf(context).width * 0.25,
        padding: EdgeInsets.symmetric(horizontal: 25, vertical: 16),
        decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.grey.shade200)),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('الاكثر مبيعاً', style: TextStyles.semiBold16),
          const SizedBox(
            height: 20,
          ),
          BestSellingBlocBuilder(),
        ]));
  }
}
