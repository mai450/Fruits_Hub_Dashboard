import 'package:flutter/material.dart';
import 'package:fruits_hub_dashboard/core/utils/app_text_styles.dart';
import 'package:fruits_hub_dashboard/features/add_product/presentation/view/widgets/custom_check_box.dart';

class OrganicItem extends StatefulWidget {
  const OrganicItem({
    super.key,
    required this.onChecked,
  });

  final void Function(bool) onChecked;
  @override
  State<OrganicItem> createState() => _OrganicItemState();
}

class _OrganicItemState extends State<OrganicItem> {
  bool isChecked = false;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      child: Row(
        children: [
          CustomCheckBox(
            isChecked: isChecked,
            onChecked: (value) {
              isChecked = value;
              widget.onChecked(value);
              setState(() {});
            },
          ),
          SizedBox(width: 10),
          Text('منتج عضوي', style: TextStyles.bold13),
        ],
      ),
    );
  }
}
