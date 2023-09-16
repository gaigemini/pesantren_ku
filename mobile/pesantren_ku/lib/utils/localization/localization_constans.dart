import 'package:flutter/material.dart';
import 'package:pesantren_ku/utils/localization/custom_localization.dart';
import 'package:shared_preferences/shared_preferences.dart';

String getTranslated(BuildContext context, String key) =>
    CustomLocalizations.of(context)!.translate(key) ?? key;

const String languageCode = 'languageCode';

Future<void> setLocale(String language) async {
  final SharedPreferences prefs = await SharedPreferences.getInstance();
  await prefs.setString(languageCode, language);
  return;
}

Future<Locale?> getLocale() async {
  final SharedPreferences prefs = await SharedPreferences.getInstance();
  if (prefs.getString(languageCode) == null) {
    return null;
  } else {
    return Locale(prefs.getString(languageCode)!.split('_')[0],
        prefs.getString(languageCode)!.split('_')[1]);
  }
}
