import 'package:flutter/material.dart';
import 'package:fruits_hub_dashboard/core/utils/widgets/content_container.dart';
import 'package:fruits_hub_dashboard/core/entites/product_entity.dart';
import 'package:fruits_hub_dashboard/features/products/presentation/views/widgets/products_table.dart';

import '../../../../../core/utils/app_text_styles.dart';
import 'add_product_button.dart';

class ProductsViewBody extends StatelessWidget {
  const ProductsViewBody({super.key, required this.product});
  final List<ProductEntity> product;
  @override
  Widget build(BuildContext context) {
    return ContentContainer(
        width: MediaQuery.of(context).size.width * 0.8,
        child: SingleChildScrollView(
          child: Column(children: [
            Row(
              children: [
                Text('المنتجات', style: TextStyles.bold19),
                Spacer(),
                AddProductButton(),
              ],
            ),
            
            ProductsTable(product: product)
          ]),
        ));
  }
}
