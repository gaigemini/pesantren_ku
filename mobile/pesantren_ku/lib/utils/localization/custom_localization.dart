// ignore_for_file: unused_field

import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CustomLocalizations {
  final Locale locale;

  late Map<String, String> _localizedValues;

  CustomLocalizations(this.locale);

  static CustomLocalizations? of(BuildContext context) =>
      Localizations.of<CustomLocalizations>(context, CustomLocalizations);

  static const LocalizationsDelegate<CustomLocalizations> delegate =
      _CustomLocalizationsDelegate();

  Future<bool> load() async {
    final String jsonString =
        await rootBundle.loadString('assets/lang/${locale.toString()}.json');
    final Map<String, dynamic> jsonMap =
        json.decode(jsonString) as Map<String, dynamic>;
    _localizedValues = jsonMap.map((String key, dynamic value) =>
        MapEntry<String, String>(key, value.toString()));
    return true;
  }

  String? translate(String key) => _localizedValues[key];
}

class _CustomLocalizationsDelegate
    extends LocalizationsDelegate<CustomLocalizations> {
  const _CustomLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) =>
      <String>['en_US', 'id_ID'].contains(locale.toString());

  @override
  Future<CustomLocalizations> load(Locale locale) async {
    final CustomLocalizations localizations = CustomLocalizations(locale);
    await localizations.load();
    return localizations;
  }

  @override
  bool shouldReload(_CustomLocalizationsDelegate old) => false;
}
