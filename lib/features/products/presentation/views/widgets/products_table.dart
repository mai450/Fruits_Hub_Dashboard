import 'package:flutter/material.dart';
import 'package:fruits_hub_dashboard/core/entites/product_entity.dart';
import 'package:fruits_hub_dashboard/features/products/presentation/views/widgets/delete_product_dialog.dart';

import 'show_update_product_dialog.dart';

class ProductsTable extends StatelessWidget {
  const ProductsTable({super.key, required this.product});

  final List<ProductEntity> product;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 10),
        DataTable(
          columns: const [
            DataColumn(
                label: Flexible(
                    child: FittedBox(
                        fit: BoxFit.scaleDown, child: Text('الصورة')))),
            DataColumn(
                label: Flexible(
                    child: FittedBox(
                        fit: BoxFit.scaleDown, child: Text('اسم المنتج')))),
            DataColumn(
                label: Flexible(
                    child: FittedBox(
                        fit: BoxFit.scaleDown, child: Text('الكود')))),
            DataColumn(
                label: Flexible(
                    child: FittedBox(
                        fit: BoxFit.scaleDown, child: Text('الفئه')))),
            DataColumn(
                label: Flexible(
                    child: FittedBox(
                        fit: BoxFit.scaleDown, child: Text('السعر')))),
            DataColumn(
                label: Flexible(
                    child: FittedBox(
                        fit: BoxFit.scaleDown, child: Text('تاريخ الانتهاء')))),
            DataColumn(
                label: Flexible(
                    child:
                        FittedBox(fit: BoxFit.scaleDown, child: Text('مميز')))),
            DataColumn(
                label: Flexible(
                    child: FittedBox(
                        fit: BoxFit.scaleDown, child: Text('الإجراءات')))),
          ],
          rows: product.map((product) {
            return DataRow(cells: [
              DataCell(
                Image.network(
                  product.imageURL ??
                      'https://impactify.io/wp-content/uploads/2024/05/placeholder-5.png',
                  width: 40,
                  height: 40,
                ),
              ),
              DataCell(Text(product.name)),
              DataCell(
                Text(product.code),
              ),
              DataCell(
                Text(product.categoryName),
              ),
              DataCell(
                Text(product.price.toString()),
              ),
              DataCell(
                Text('${product.expDate.toString()} شهر'),
              ),
              DataCell(
                Text(product.isFeatured ? 'مميز' : 'غير مميز'),
              ),
              DataCell(
                Row(
                  children: [
                    GestureDetector(
                      onTap: () {
                        showEditProductDialog(context, product);
                      },
                      child: Icon(
                        Icons.edit,
                        color: Colors.green,
                        size: 20,
                      ),
                    ),
                    SizedBox(width: 5),
                    GestureDetector(
                      onTap: () {
                        deleteProductDialog(context, product);
                      },
                      child: Icon(
                        Icons.delete_outline,
                        color: Colors.red,
                        size: 20,
                      ),
                    ),
                  ],
                ),
              ),
            ]);
          }).toList(),
        ),
      ],
    );
  }
}
