import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fruits_hub_dashboard/core/utils/app_colors.dart';
import 'package:fruits_hub_dashboard/core/utils/app_text_styles.dart';
import 'package:fruits_hub_dashboard/features/auth/presentation/cubits/sign_out_cubit/sign_out_cubit.dart';
import 'package:fruits_hub_dashboard/features/auth/presentation/views/signin_view.dart';

class SignOutButton extends StatelessWidget {
  const SignOutButton({
    super.key,
    required this.isExpanded,
  });

  final bool isExpanded;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        showDialog(
          context: context,
          builder: (dialogcontext) {
            return AlertDialog(
                title: Text(
                  'هل ترغب في تسجيل الخروج ؟',
                  style: TextStyles.bold16,
                ),
                content: Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        child: Container(
                            padding: EdgeInsets.all(10),
                            decoration: BoxDecoration(
                                color: AppColors.primaryColor,
                                borderRadius: BorderRadius.circular(12)),
                            child: Text(
                              'تأكيد',
                              style: TextStyles.bold16
                                  .copyWith(color: Colors.white),
                              textAlign: TextAlign.center,
                            )),
                        onTap: () {
                          context.read<SignOutCubit>().signOut();
                          Navigator.pushNamed(context, LoginView.routeName);
                        },
                      ),
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: GestureDetector(
                        onTap: () {
                          Navigator.of(context).pop();
                        },
                        child: Container(
                          padding: EdgeInsets.all(10),
                          decoration: BoxDecoration(
                              border: Border.all(color: AppColors.primaryColor),
                              borderRadius: BorderRadius.circular(12)),
                          child: Text(
                            'لا ارغب',
                            style: TextStyles.bold16.copyWith(
                              color: AppColors.primaryColor,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ),
                    ),
                  ],
                ));
          },
        );
      },
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 8),
        padding: EdgeInsets.symmetric(horizontal: 12, vertical: 12),
        decoration: BoxDecoration(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: AppColors.primaryColor),
        ),
        child: Row(
          children: [
            Center(
              child: Icon(
                Icons.logout_outlined,
                size: 18,
                color: AppColors.primaryColor,
              ),
            ),
            if (isExpanded) ...[
              const SizedBox(width: 12),
              Expanded(
                child: Center(
                  child: Text(
                    'تسجيل الخروج',
                    style: TextStyle(
                      color: AppColors.primaryColor,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
