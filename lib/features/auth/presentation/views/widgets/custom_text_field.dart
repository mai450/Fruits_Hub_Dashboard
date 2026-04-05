import 'package:flutter/material.dart';

import '../../../../../core/utils/app_text_styles.dart';

class CustomTextField extends StatelessWidget {
  const CustomTextField(
      {super.key,
      required this.text,
      this.suffixIcon,
      required this.keyboardType,
      this.onSaved,
      this.obscureText = false});

  final String text;
  final Widget? suffixIcon;
  final bool? obscureText;
  final TextInputType keyboardType;
  final void Function(String?)? onSaved;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'هذا الحقل مطلوب';
        }
        return null;
      },
      onSaved: onSaved,
      keyboardType: keyboardType,
      obscureText: obscureText!,
      decoration: InputDecoration(
        hintText: text,
        hintStyle: TextStyles.bold13.copyWith(color: Color(0xff949D9E)),
        filled: true,
        fillColor: Color(0xffF9FAFA),
        border: outlineInputBorder(),
        focusedBorder: outlineInputBorder(),
        enabledBorder: outlineInputBorder(),
        suffixIcon: suffixIcon,
      ),
    );
  }

  OutlineInputBorder outlineInputBorder() => OutlineInputBorder(
        borderRadius: BorderRadius.circular(4),
        borderSide: BorderSide(
          color: Color(0xffE6E9EA),
        ),
      );
}
