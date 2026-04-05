import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fruits_hub_dashboard/core/utils/app_colors.dart';
import 'package:fruits_hub_dashboard/core/utils/widgets/custom_button.dart';

import '../../../../../core/entites/product_entity.dart';
import '../../../../add_product/presentation/view/widgets/custom_text_field.dart';
import '../../manger/cubits/update_product/update_product_cubit.dart';

void showEditProductDialog(BuildContext perentContext, ProductEntity product) {
  final nameController = TextEditingController(text: product.name);
  final desController = TextEditingController(text: product.description);

  final priceController = TextEditingController(text: product.price.toString());
  final codeController = TextEditingController(text: product.code);
  final expDateController =
      TextEditingController(text: product.expDate.toString());

  bool isFeatured = product.isFeatured;
  Uint8List? imageFileBytes;
  String? imageFileName;

  showDialog(
    context: perentContext,
    builder: (context) {
      return StatefulBuilder(
        builder: (context, setState) {
          return AlertDialog(
            title: Row(
              children: [
                Text('تعديل المنتج'),
                Spacer(),
                IconButton(
                  icon: Icon(Icons.close),
                  onPressed: () => Navigator.pop(context),
                )
              ],
            ),
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(height: 20),
                  CustomTextField(
                      controller: nameController,
                      labelText: 'اسم المنتج',
                      keyboardType: TextInputType.text),
                  SizedBox(height: 10),
                  CustomTextField(
                      controller: desController,
                      labelText: 'وصف المنتج',
                      keyboardType: TextInputType.text),
                  SizedBox(height: 10),
                  CustomTextField(
                    controller: codeController,
                    keyboardType: TextInputType.number,
                    labelText: 'الكود',
                  ),
                  SizedBox(height: 10),
                  CustomTextField(
                    controller: priceController,
                    keyboardType: TextInputType.number,
                    labelText: 'السعر',
                  ),
                  SizedBox(height: 10),
                  CustomTextField(
                    controller: expDateController,
                    keyboardType: TextInputType.number,
                    labelText: 'تاريخ الانتهاء (شهر)',
                  ),
                  SizedBox(height: 10),
                  SwitchListTile(
                    title: Text('منتج مميز'),
                    value: isFeatured,
                    inactiveThumbColor: Colors.grey,
                    activeColor: AppColors.primaryColor,
                    onChanged: (value) {
                      setState(() {
                        isFeatured = value;
                      });
                    },
                  ),
                ],
              ),
            ),
            actions: [
              CustomButton(
                width: 100,
                onPressed: () {
                  perentContext.read<UpdateProductCubit>().updateProduct(
                        product: ProductEntity(
                          name: nameController.text,
                          code: codeController.text,
                          price: int.parse(priceController.text),
                          expDate: int.parse(expDateController.text),
                          isFeatured: isFeatured,
                          description: desController.text,
                          fileBytes: imageFileBytes,
                          fileName: imageFileName,
                          numOfCalories: product.numOfCalories,
                          unitAmount: product.unitAmount,
                          unitType: product.unitType,
                          categoryName: product.categoryName,
                        ),
                        id: product.id!,
                      );
                  Navigator.pop(context);
                },
                text: 'حفظ',
              ),
            ],
          );
        },
      );
    },
  );
}
