import 'package:flutter/material.dart';
import 'package:pharmacy_app/utils/constants.dart';

void showSnackBar(BuildContext context, String msg) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(
        margin: EdgeInsets.all(10),
        duration: const Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
        backgroundColor: AppConstants.lightGreenColor,
        shape: const StadiumBorder(),
        content: Text(
          msg,
          style: const TextStyle(color: AppConstants.blackColor),
        )));
}
