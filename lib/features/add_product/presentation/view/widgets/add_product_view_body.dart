import 'package:flutter/material.dart';
import 'package:fruits_hub_dashboard/core/utils/widgets/content_container.dart';
import 'package:fruits_hub_dashboard/features/add_product/presentation/view/widgets/add_product_form.dart';

import '../../../../../core/utils/app_text_styles.dart';

class AddProductViewBody extends StatelessWidget {
  const AddProductViewBody({super.key});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: ContentContainer(
          alignment: Alignment.center,
          width: MediaQuery.of(context).size.width * 0.6,
          child: SingleChildScrollView(
              child: Column(
            children: [
              Row(
                children: [
                  Text('اضافة منتج جديد', style: TextStyles.semiBold16),
                  Spacer(),
                  IconButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    icon: Icon(Icons.close),
                  ),
                ],
              ),
              SizedBox(height: 30),
              AddProductForm(),
            ],
          ))),
    );
  }
}
