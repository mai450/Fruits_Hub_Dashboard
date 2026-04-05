import 'package:flutter/material.dart';
import 'package:fruits_hub_dashboard/core/utils/app_text_styles.dart';
import 'package:fruits_hub_dashboard/core/utils/widgets/drop_down_menu.dart';
import 'package:fruits_hub_dashboard/features/add_product/presentation/view/widgets/custom_text_field.dart';

class CaloriesInputs extends StatefulWidget {
  const CaloriesInputs(
      {super.key,
      required this.unitType,
      required this.selectedValue,
      required this.numOfCalories,
      required this.unitAmount,
      required this.categoriesName,
      required this.selectedCategory});
  final List<String> unitType;
  final ValueChanged<String> selectedValue;
  final List<String> categoriesName;
  final ValueChanged<String> selectedCategory;
  final ValueChanged<int> numOfCalories;
  final ValueChanged<double> unitAmount;

  @override
  State<CaloriesInputs> createState() => _CaloriesInputsState();
}

class _CaloriesInputsState extends State<CaloriesInputs> {
  late int numOfCalories;
  late double unitAmount;
  String? _selectedValue;
  String? selectedCategory;

  final TextEditingController caloriesController = TextEditingController();
  final TextEditingController unitAmountController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(
                    Icons.fitness_center,
                    size: 20,
                  ),
                  SizedBox(width: 5),
                  Text('السعرات الحرارية (لكل حصة)', style: TextStyles.bold13),
                ],
              ),
              SizedBox(height: 10),
              CustomTextField(
                controller: caloriesController,
                text: '0',
                keyboardType: TextInputType.number,
                suffixIcon: SizedBox(
                  child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        InkWell(
                            onTap: () {
                              setState(() {
                                numOfCalories =
                                    int.tryParse(caloriesController.text) ?? 0;
                                numOfCalories++;
                                caloriesController.text =
                                    numOfCalories.toString();
                              });
                            },
                            child: Icon(
                              Icons.arrow_drop_up_rounded,
                            )),
                        InkWell(
                            onTap: () {
                              setState(() {
                                numOfCalories =
                                    int.tryParse(caloriesController.text) ?? 0;
                                if (numOfCalories > 0) numOfCalories--;
                                caloriesController.text =
                                    numOfCalories.toString();
                              });
                            },
                            child: Icon(
                              Icons.arrow_drop_down_rounded,
                            )),
                      ]),
                ),
                onSaved: (value) {
                  numOfCalories = int.parse(value ?? '0');
                  widget.numOfCalories(numOfCalories);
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
              Row(
                children: [
                  Icon(
                    Icons.inventory_2,
                    size: 20,
                  ),
                  SizedBox(width: 5),
                  Text('مقدار الوحدة', style: TextStyles.bold13),
                ],
              ),
              SizedBox(height: 10),
              CustomTextField(
                text: '0.00',
                controller: unitAmountController,
                keyboardType: TextInputType.number,
                suffixIcon: SizedBox(
                  child: Column(children: [
                    InkWell(
                        onTap: () {
                          setState(() {
                            unitAmount =
                                double.tryParse(unitAmountController.text) ??
                                    0.00;
                            unitAmount += 0.01;
                            unitAmountController.text = unitAmount.toStringAsFixed(
                                2); // Formats the number to one decimal place.
                          });
                        },
                        child: Icon(
                          Icons.arrow_drop_up_rounded,
                        )),
                    SizedBox(height: 3),
                    InkWell(
                        onTap: () {
                          setState(() {
                            unitAmount =
                                double.tryParse(unitAmountController.text) ??
                                    0.00;
                            if (unitAmount > 0) {
                              unitAmount -= 0.01;
                            }
                            unitAmountController.text =
                                unitAmount.toStringAsFixed(2);
                          });
                        },
                        child: Icon(
                          Icons.arrow_drop_down_rounded,
                        )),
                  ]),
                ),
                onSaved: (value) {
                  unitAmount = double.parse(value ?? '0.00');
                  widget.unitAmount(unitAmount);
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
              Text('نوع الوحدة', style: TextStyles.bold13),
              SizedBox(height: 10),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 244, 244, 244),
                  border: Border.all(
                    color: const Color.fromARGB(255, 244, 244, 244),
                  ),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: DropDownMenu(
                  value: _selectedValue,
                  items: widget.unitType
                      .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                      .toList(),
                  onChanged: (value) {
                    setState(() {
                      _selectedValue = value!;
                      widget.selectedValue(_selectedValue!);
                    });
                  },
                  hintText: 'ادخل نوع الوحدة',
                  isExpanded: true,
                ),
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
              Text('الفئة', style: TextStyles.bold13),
              SizedBox(height: 10),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 244, 244, 244),
                  border: Border.all(
                    color: const Color.fromARGB(255, 244, 244, 244),
                  ),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: DropDownMenu(
                  value: selectedCategory,
                  items: widget.categoriesName
                      .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                      .toList(),
                  onChanged: (value) {
                    setState(() {
                      selectedCategory = value!;
                      widget.selectedCategory(selectedCategory!);
                    });
                  },
                  hintText: 'اختر الفئة',
                  isExpanded: true,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
