import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fruits_hub_dashboard/core/utils/app_text_styles.dart';
import 'package:fruits_hub_dashboard/core/utils/widgets/content_container.dart';
import '../../../../../core/utils/widgets/custom_button.dart';
import '../../../../../core/utils/widgets/password_field.dart';
import '../../../../add_product/presentation/view/widgets/custom_text_field.dart';
import '../../cubits/signup_cubit/signup_cubit.dart';
import 'dont_have_account.dart';

class SignUpViewBody extends StatefulWidget {
  const SignUpViewBody({super.key});

  @override
  State<SignUpViewBody> createState() => _SignUpViewBodyState();
}

class _SignUpViewBodyState extends State<SignUpViewBody> {
  final GlobalKey<FormState> formKey = GlobalKey();
  AutovalidateMode autovalidateMode = AutovalidateMode.disabled;
  late String email, password, name;
  late bool isTermsAccepted = false;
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
                  'إنشاء حساب',
                  style: TextStyles.bold23,
                ),
                SizedBox(
                  height: 16,
                ),
                Text(
                  'إعداد حساب لوحة التحكم الإدارية الخاصة بك',
                  style: TextStyles.semiBold13.copyWith(color: Colors.black45),
                ),
                SizedBox(
                  height: 32,
                ),
                CustomTextField(
                  text: 'الاسم كامل',
                  keyboardType: TextInputType.emailAddress,
                  onSaved: (value) {
                    name = value!;
                  },
                ),
                SizedBox(
                  height: 16,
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
                SizedBox(
                  height: 32,
                ),
                CustomButton(
                    width: double.infinity,
                    height: 48,
                    onPressed: () {
                      if (formKey.currentState!.validate()) {
                        formKey.currentState!.save();

                        context.read<SignupCubit>().signUpWithEmailAndPassword(
                            email: email,
                            password: password,
                            name: name,
                            phoneNumber: '01000000000');
                      } else {
                        autovalidateMode = AutovalidateMode.always;
                        setState(() {});
                      }
                    },
                    text: 'إنشاء حساب جديد'),
                SizedBox(
                  height: 26,
                ),
                DontHaveAccount(
                  text: 'تمتلك حساب بالفعل؟',
                  textButton: 'تسجيل دخول',
                  onPressed: () {
                    Navigator.pop(context);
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
