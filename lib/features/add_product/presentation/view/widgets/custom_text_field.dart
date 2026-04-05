import 'package:flutter/material.dart';

import '../../../../../core/utils/app_text_styles.dart';

class CustomTextField extends StatelessWidget {
  const CustomTextField({
    super.key,
    this.text,
    this.suffixIcon,
    this.obscureText,
    required this.keyboardType,
    this.onSaved,
    this.maxLines = 1,
    this.controller,
    this.labelText,
  });
  final String? text;
  final Widget? suffixIcon;
  final bool? obscureText;
  final TextInputType keyboardType;
  final void Function(String?)? onSaved;
  final int? maxLines;
  final TextEditingController? controller;
  final String? labelText;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'هذا الحقل مطلوب';
        }
        return null;
      },
      maxLines: maxLines,
      controller: controller,
      onSaved: onSaved,
      keyboardType: keyboardType,
      obscureText: obscureText ?? false,
      decoration: InputDecoration(
        labelText: labelText,
        hintText: text,
        hintStyle: TextStyles.bold13.copyWith(color: Color(0xff949D9E)),
        filled: true,
        fillColor: const Color.fromARGB(255, 244, 244, 244),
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
          color: const Color.fromARGB(255, 244, 244, 244),
        ),
      );
}
