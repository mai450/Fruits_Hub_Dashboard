import 'package:flutter/material.dart';
import 'package:fruits_hub_dashboard/core/utils/app_colors.dart';
import 'package:fruits_hub_dashboard/core/utils/app_text_styles.dart';
import 'package:fruits_hub_dashboard/features/add_product/presentation/view/add_product_view.dart';

class AddProductButton extends StatelessWidget {
  const AddProductButton({super.key});
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      child: TextButton(
        onPressed: () {
          Navigator.pushNamed(context, AddProductView.routeName);
        },
        style: TextButton.styleFrom(
          backgroundColor: AppColors.primaryColor,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        ),
        child: Row(
          children: [
            Icon(Icons.add, color: Colors.white),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Text(
                'اضافة منتج',
                style: TextStyles.bold13.copyWith(color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
