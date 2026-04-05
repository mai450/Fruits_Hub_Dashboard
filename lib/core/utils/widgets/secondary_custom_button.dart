import 'package:flutter/material.dart';

import '../app_text_styles.dart';

class SecondaryCustomButton extends StatelessWidget {
  const SecondaryCustomButton(
      {super.key, this.onPressed, required this.text, this.height, this.width});
  final void Function()? onPressed;
  final String text;
  final double? height, width;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      width: width,
      child: TextButton(
        onPressed: onPressed,
        style: TextButton.styleFrom(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: BorderSide(color: Colors.black),
          ),
        ),
        child: Text(
          text,
          style: TextStyles.bold13.copyWith(color: Colors.black),
        ),
      ),
    );
  }
}
