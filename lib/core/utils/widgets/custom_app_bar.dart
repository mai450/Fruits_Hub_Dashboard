import 'package:flutter/material.dart';

import '../app_text_styles.dart';

AppBar customAppBar(context, {required String title, List<Widget>? actions}) {
  return AppBar(
    backgroundColor: Colors.white,
    elevation: 0,
    centerTitle: true,
    leading: IconButton(
      onPressed: () {
        Navigator.pop(context);
      },
      icon: Icon(Icons.arrow_back_ios_new_rounded),
    ),
    title: Text(
      title,
      style: TextStyles.bold19,
    ),
    actions: actions,
  );
}
