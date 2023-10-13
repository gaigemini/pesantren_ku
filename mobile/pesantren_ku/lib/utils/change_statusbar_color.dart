import 'package:flutter/services.dart';
import 'package:pesantren_ku/utils/config/config.dart';

void changeStatusBarColor({
  required Brightness statusBarIconBrightness,
  Color? statusBarColor,
  Color? systemNavigationBarColor,
}) {
  SystemChrome.setSystemUIOverlayStyle(
    SystemUiOverlayStyle(
      statusBarColor: statusBarColor ?? ConfigColor.colorGreen1,
      statusBarIconBrightness: statusBarIconBrightness,
    ),
  );
}
