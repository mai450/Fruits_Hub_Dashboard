import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fruits_hub_dashboard/core/utils/widgets/custom_button.dart';
import 'package:fruits_hub_dashboard/features/auth/presentation/cubits/signin_cubit/signin_cubit.dart';
import 'package:fruits_hub_dashboard/features/auth/presentation/views/sign_up_view.dart';
import 'package:fruits_hub_dashboard/features/auth/presentation/views/widgets/dont_have_account.dart';

import '../../../../../core/utils/app_text_styles.dart';
import '../../../../../core/utils/widgets/content_container.dart';
import '../../../../../core/utils/widgets/password_field.dart';
import '../../../../add_product/presentation/view/widgets/custom_text_field.dart';
import 'forgot_password.dart';

class SigninViewBody extends StatefulWidget {
  const SigninViewBody({super.key});

  @override
  State<SigninViewBody> createState() => _SigninViewBodyState();
}

class _SigninViewBodyState extends State<SigninViewBody> {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  AutovalidateMode autovalidateMode = AutovalidateMode.disabled;

  String? email, password;
  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        child: ContentContainer(
          alignment: Alignment.center,
          width: MediaQuery.of(context).size.width * 0.4,
          child: Form(
            key: formKey,
            autovalidateMode: autovalidateMode,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(
                  height: 24,
                ),
                Text(
                  'مرحباً بعودتك',
                  style: TextStyles.bold23,
                ),
                SizedBox(
                  height: 16,
                ),
                Text(
                  'سجل الدخول إلى لوحة التحكم الإدارية',
                  style: TextStyles.semiBold13.copyWith(color: Colors.black45),
                ),
                SizedBox(
                  height: 32,
                ),
                CustomTextField(
                  text: 'البريد الإلكتروني',
                  keyboardType: TextInputType.emailAddress,
                  onSaved: (value) {
                    email = value!;
                  },
                ),
                SizedBox(
                  height: 16,
                ),
                PasswordField(
                  onSaved: (value) {
                    password = value!;
                  },
                ),
                const ForgotPassword(),
                SizedBox(
                  height: 32,
                ),
                CustomButton(
                    width: double.infinity,
                    height: 48,
                    onPressed: () {
                      if (formKey.currentState!.validate()) {
                        formKey.currentState!.save();

                        context.read<SigninCubit>().signInWithEmailAndPassword(
                            email: email!, password: password!);
                      } else {
                        autovalidateMode = AutovalidateMode.always;
                        setState(() {});
                      }
                    },
                    text: 'تسجيل دخول'),
                SizedBox(
                  height: 32,
                ),
                DontHaveAccount(
                  text: 'ليس لديك حساب؟',
                  textButton: 'قم بإنشاء حساب',
                  onPressed: () {
                    Navigator.of(context).pushNamed(SignUpView.routeName);
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
