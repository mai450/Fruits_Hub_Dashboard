import 'package:flutter/material.dart';

void buildSnakBar(BuildContext context, String errMessage) {
  ScaffoldMessenger.of(context)
      .showSnackBar(SnackBar(content: Text(errMessage)));
}
