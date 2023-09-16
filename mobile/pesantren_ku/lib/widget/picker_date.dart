// ignore_for_file: always_use_package_imports

import 'package:flutter/material.dart';
import 'package:pesantren_ku/utils/config/config.dart';

///fungsi yang mengembalikan data [DateTime] sesuai yang dipilih pengguna.
Future<DateTime?> picketDate({
  required BuildContext context,
  required DateTime initialDate,
  required DateTime firstDate,
  required DateTime lastDate,
}) async {
  final DateTime? picked = await showDatePicker(
    context: context,
    initialDate: initialDate,
    firstDate: firstDate,
    lastDate: lastDate,
    builder: (BuildContext context, Widget? child) {
      return Theme(
        data: Theme.of(context).copyWith(
          colorScheme: ColorScheme.light(
            primary: ConfigColor.colorBlack,
            onSurface: Colors.black.withOpacity(0.7),
          ),
          textButtonTheme: TextButtonThemeData(
            style: TextButton.styleFrom(
              foregroundColor: Colors.black,
              textStyle: Theme.of(context).textTheme.bodyMedium,
            ),
          ),
          textTheme: Theme.of(context).textTheme.copyWith(
                bodyMedium: Theme.of(context).textTheme.bodyMedium,
              ),
        ),
        child: child!,
      );
    },
  );
  return picked;
}
