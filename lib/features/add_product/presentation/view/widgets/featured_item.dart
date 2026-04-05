import 'package:flutter/material.dart';
import 'package:fruits_hub_dashboard/core/utils/app_text_styles.dart';
import 'package:fruits_hub_dashboard/features/add_product/presentation/view/widgets/custom_check_box.dart';

class FeaturedItem extends StatefulWidget {
  const FeaturedItem({
    super.key,
    required this.onChecked,
  });

  final void Function(bool) onChecked;
  @override
  State<FeaturedItem> createState() => _FeaturedItemState();
}

class _FeaturedItemState extends State<FeaturedItem> {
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
          Text('المنتج مفعل', style: TextStyles.bold13),
        ],
      ),
    );
  }
}
