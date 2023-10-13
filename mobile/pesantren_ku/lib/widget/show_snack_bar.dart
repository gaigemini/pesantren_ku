import 'package:flutter/material.dart';
import 'package:pesantren_ku/utils/config/config.dart';

void showSnackBar(BuildContext context, String message, {int duration = 2, Color? backgroundColor, SnackBarAction? snackBarAction}){
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      duration: Duration(seconds: duration),
      backgroundColor: backgroundColor ?? ConfigColor.colorPrimary,
      content: Text(
        message,
        textAlign: TextAlign.center,
      ),
      action: snackBarAction,
    ),
  );
}
