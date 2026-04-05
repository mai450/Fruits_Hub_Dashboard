import 'package:flutter/material.dart';
import 'package:fruits_hub_dashboard/core/utils/widgets/custom_loading_view.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';

class CustomProgressHud extends StatelessWidget {
  const CustomProgressHud(
      {super.key, required this.child, required this.isLoading});

  final Widget child;
  final bool isLoading;
  @override
  Widget build(BuildContext context) {
    return ModalProgressHUD(
        progressIndicator: const CustomLoadingView(),
        inAsyncCall: isLoading,
        child: child);
  }
}
