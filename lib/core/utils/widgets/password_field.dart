import 'package:flutter/material.dart';
import 'package:fruits_hub_dashboard/features/add_product/presentation/view/widgets/custom_text_field.dart';

class PasswordField extends StatefulWidget {
  const PasswordField({super.key, this.onSaved});

  final void Function(String?)? onSaved;

  @override
  State<PasswordField> createState() => _PasswordFieldState();
}

class _PasswordFieldState extends State<PasswordField> {
  bool isObscure = true;
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CustomTextField(
        text: 'كلمة المرور',
        keyboardType: TextInputType.text,
        obscureText: isObscure,
        suffixIcon: Padding(
          padding: EdgeInsets.only(left: 22),
          child: IconButton(
            onPressed: () {
              setState(() {
                isObscure = !isObscure;
              });
            },
            icon: isObscure
                ? Icon(
                    Icons.visibility,
                    color: Color(0xffC9CECF),
                  )
                : Icon(
                    Icons.visibility_off,
                    color: Color(0xffC9CECF),
                  ),
          ),
        ),
        onSaved: widget.onSaved);
  }
}
