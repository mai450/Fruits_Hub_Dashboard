import 'package:flutter/material.dart';

class ContentContainer extends StatelessWidget {
  const ContentContainer(
      {super.key,
      required this.child,
      this.width,
      this.alignment = Alignment.centerRight,
      this.height});
  final Widget child;
  final double? width, height;
  final AlignmentGeometry alignment;
  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: alignment,
      child: Container(
          padding: const EdgeInsets.all(20),
          width: width,
          height: height,
          decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.grey)),
          child: child),
    );
  }
}
