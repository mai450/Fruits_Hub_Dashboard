import 'package:flutter/material.dart';
import 'package:fruits_hub_dashboard/core/utils/app_text_styles.dart';

class DropDownMenu extends StatelessWidget {
  const DropDownMenu({
    super.key,
    this.value,
    this.onChanged,
    this.items,
    this.hintText,
    this.isExpanded = false,
  });
  final String? value;
  final void Function(String?)? onChanged;
  final List<DropdownMenuItem<String>>? items;
  final String? hintText;
  final bool isExpanded;
  @override
  Widget build(BuildContext context) {
    return DropdownButtonHideUnderline(
      child: DropdownButton<String>(
        value: value,
        elevation: 16,
        style: TextStyles.semiBold13,
        onChanged: onChanged,
        items: items,
        hint: Text(
          hintText ?? '',
          style: TextStyles.bold13.copyWith(color: Color(0xff949D9E)),
        ),
        isExpanded: isExpanded,
      ),
    );
  }
}
