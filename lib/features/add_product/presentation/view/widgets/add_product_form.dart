import 'dart:developer';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fruits_hub_dashboard/core/helper_functions/build_error_bar.dart';
import 'package:fruits_hub_dashboard/core/utils/widgets/secondary_custom_button.dart';
import 'package:fruits_hub_dashboard/core/entites/review_entity.dart';
import 'package:fruits_hub_dashboard/features/add_product/presentation/manger/cubits/add_product_cubit/add_product_cubit.dart';
import 'package:fruits_hub_dashboard/features/add_product/presentation/view/widgets/calories_inputs.dart';
import 'package:fruits_hub_dashboard/features/add_product/presentation/view/widgets/custom_text_field.dart';

import '../../../../../core/utils/app_text_styles.dart';
import '../../../../../core/utils/widgets/custom_button.dart';
import '../../../../../core/utils/widgets/lists.dart';
import '../../../../../core/entites/product_entity.dart';
import 'featured_item.dart';
import 'image_picker_container.dart';
import 'organic_item.dart';

class AddProductForm extends StatefulWidget {
  const AddProductForm({super.key});
  static const routeName = 'AddProductForm';
  @override
  State<AddProductForm> createState() => _AddProductFormState();
}

class _AddProductFormState extends State<AddProductForm> {
  GlobalKey<FormState> formKey = GlobalKey();
  AutovalidateMode autovalidateMode = AutovalidateMode.disabled;
  late String productName, productCode, productDescription;
  late num productPrice;
  late int expDate;
  late int numOfCalories;
  late double unitAmount;
  Uint8List? imageFileBytes;
  String? imageFileName;
  bool isFeatured = false;
  bool isOrganic = false;

  @override
  void initState() {
    super.initState();
    numOfCalories = 0;
    unitAmount = 0.0;
  }

  String? _selectedValue;
  String? selectedCategory;

  @override
  Widget build(BuildContext context) {
    return Form(
        key: formKey,
        autovalidateMode: autovalidateMode,
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          SizedBox(
              height: 80,
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('اسم المنتج', style: TextStyles.bold13),
                        SizedBox(height: 10),
                        CustomTextField(
                          text: 'ادخل اسم المنتج',
                          keyboardType: TextInputType.text,
                          onSaved: (value) {
                            productName = value!;
                          },
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    width: 40,
                  ),
                  Expanded(
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('كود المنتج', style: TextStyles.bold13),
                          SizedBox(height: 10),
                          CustomTextField(
                            text: 'ادخل كود المنتج',
                            keyboardType: TextInputType.text,
                            onSaved: (value) {
                              productCode = value!.toLowerCase();
                            },
                          ),
                        ]),
                  ),
                ],
              )),
          SizedBox(height: 15),
          Text('الوصف', style: TextStyles.bold13),
          SizedBox(height: 10),
          CustomTextField(
            text: 'ادخل وصف المنتج',
            maxLines: 5,
            keyboardType: TextInputType.text,
            onSaved: (value) {
              productDescription = value!;
            },
          ),
          SizedBox(height: 15),
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('السعر', style: TextStyles.bold13),
                    SizedBox(height: 10),
                    CustomTextField(
                      text: '0.00',
                      keyboardType: TextInputType.number,
                      onSaved: (value) {
                        productPrice = num.parse(value!);
                      },
                    ),
                  ],
                ),
              ),
              SizedBox(
                width: 40,
              ),
              Expanded(
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('أشهر انتهاء الصلاحية', style: TextStyles.bold13),
                      SizedBox(height: 10),
                      CustomTextField(
                        text: 'ادخل المدة المناسبة',
                        keyboardType: TextInputType.text,
                        onSaved: (value) {
                          expDate = int.parse(value!);
                        },
                      ),
                    ]),
              ),
            ],
          ),
          SizedBox(height: 15),
          CaloriesInputs(
            numOfCalories: (value) {
              numOfCalories = value;
            },
            unitAmount: (value) {
              unitAmount = value;
            },
            unitType: unitType,
            selectedValue: (value) {
              _selectedValue = value;
            },
            categoriesName: categoriesName,
            selectedCategory: (value) {
              selectedCategory = value;
            },
          ),
          SizedBox(height: 15),
          Text('صورة المنتج', style: TextStyles.bold13),
          SizedBox(height: 10),
          ImagePickerContainer(
            onFileChanged: (bytes, name) {
              imageFileBytes = bytes!;
              imageFileName = name!;
            },
          ),
          SizedBox(height: 10),
          Row(
            children: [
              FeaturedItem(
                onChecked: (value) {
                  isFeatured = value;
                },
              ),
              Spacer(),
              OrganicItem(
                onChecked: (value) {
                  isOrganic = value;
                },
              ),
              SizedBox(
                width: 30,
              ),
            ],
          ),
          SizedBox(height: 30),
          Row(
            children: [
              Expanded(
                child: CustomButton(
                    width: double.infinity,
                    height: 50,
                    text: 'اضافة',
                    onPressed: () {
                      if (imageFileBytes != null &&
                          _selectedValue != null &&
                          selectedCategory != null) {
                        if (formKey.currentState!.validate()) {
                          formKey.currentState!.save();
                          ProductEntity addProductInputEntity = ProductEntity(
                              name: productName,
                              code: productCode,
                              description: productDescription,
                              price: productPrice,
                              fileBytes: imageFileBytes,
                              fileName: imageFileName,
                              isFeatured: isFeatured,
                              expDate: expDate,
                              numOfCalories: numOfCalories,
                              unitAmount: unitAmount,
                              unitType: _selectedValue!,
                              isOrganic: isOrganic,
                              categoryName: selectedCategory!,
                              reviews: [
                                ReviewEntity(
                                  image:
                                      'https://media.istockphoto.com/id/814423752/photo/eye-of-model-with-colorful-art-make-up-close-up.jpg?s=612x612&w=0&k=20&c=l15OdMWjgCKycMMShP8UK94ELVlEGvt7GmB_esHWPYE=',
                                  name: 'maiii',
                                  reviewDesc: 'jjsjndksnkdnknbkbsdkjb',
                                  ratting: 5,
                                  date: DateTime.now().toString(),
                                ),
                              ]);
                          log(addProductInputEntity.name);
                          context
                              .read<AddProductCubit>()
                              .addProduct(addProductInputEntity);

                          Navigator.pop(context);
                        } else {
                          autovalidateMode = AutovalidateMode.always;
                          setState(() {});
                        }
                      } else {
                        if (imageFileBytes != null && _selectedValue != null) {
                          buildSnakBar(
                              context, ' ادخل صورة المنتج و نوع الوحدة');
                        } else if (imageFileBytes == null) {
                          buildSnakBar(context, 'ادخل صورة المنتج');
                        } else if (_selectedValue == null) {
                          buildSnakBar(context, 'ادخل نوع الوحدة');
                        } else if (selectedCategory == null) {
                          buildSnakBar(context, 'ادخل الفئة');
                        }
                      }
                    }),
              ),
              SizedBox(width: 20),
              Expanded(
                child: SecondaryCustomButton(
                    height: 50,
                    width: double.infinity,
                    text: 'الغاء',
                    onPressed: () {
                      Navigator.pop(context);
                    }),
              ),
            ],
          ),
        ]));
  }
}
