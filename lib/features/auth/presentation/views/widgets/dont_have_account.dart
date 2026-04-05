import 'package:flutter/material.dart';

import '../../../../../core/utils/app_colors.dart';
import '../../../../../core/utils/app_text_styles.dart';

class DontHaveAccount extends StatelessWidget {
  const DontHaveAccount(
      {super.key,
      required this.text,
      required this.textButton,
      required this.onPressed});

  final String text;
  final String textButton;
  final void Function() onPressed;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          text,
          style: TextStyles.semiBold16.copyWith(
            color: Color(0xff949D9E),
          ),
        ),
        TextButton(
          onPressed: onPressed,
          child: Text(
            textButton,
            style:
                TextStyles.semiBold16.copyWith(color: AppColors.primaryColor),
          ),
        )
      ],
    );
  }
}
