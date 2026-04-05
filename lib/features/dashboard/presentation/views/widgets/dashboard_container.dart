import 'package:flutter/material.dart';
import 'package:fruits_hub_dashboard/core/utils/app_text_styles.dart';

class DashBoardContainer extends StatelessWidget {
  const DashBoardContainer({
    super.key,
    required this.text,
    required this.icon,
    required this.number,
  });
  final String text;
  final IconData icon;
  final String number;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.grey.shade200)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(text, style: TextStyles.regular16),
              SizedBox(width: 40),
              Icon(
                icon,
                size: 18,
                color: Colors.grey,
              ),
            ],
          ),
          const SizedBox(
            height: 20,
          ),
          Text(number, style: TextStyles.bold23),
        ],
      ),
    );
  }
}
