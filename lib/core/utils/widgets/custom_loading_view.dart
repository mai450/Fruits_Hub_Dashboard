import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class CustomLoadingView extends StatefulWidget {
  const CustomLoadingView({super.key});

  @override
  State<CustomLoadingView> createState() => _CustomLoadingViewState();
}

class _CustomLoadingViewState extends State<CustomLoadingView> {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: LottieBuilder.asset(
        'assets/lottie/Trail loading.json',
        width: 100,
        height: 100,
      ),
    );
  }
}
