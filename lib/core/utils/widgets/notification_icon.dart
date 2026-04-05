import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../app_imgs.dart';

class NotificationIcon extends StatelessWidget {
  const NotificationIcon({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 34,
      width: 34,
      decoration: BoxDecoration(
          color: Color(0xffEEF8ED), borderRadius: BorderRadius.circular(50)),
      child: Center(child: SvgPicture.asset(Assets.imagesNotification)),
    );
  }
}
