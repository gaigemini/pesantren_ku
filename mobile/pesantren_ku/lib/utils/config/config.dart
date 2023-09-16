import 'package:flutter/material.dart';

part 'config_color.dart';

enum Environment { production, development }

enum TokenLabel { none, xa, tokenId }

enum FetchDataMethod { get, post, put, delete }

class Config {
  Config();
  static String defaultFont = 'Poppins';
  static Environment env = Environment.development;

  static String domain = env == Environment.production
      ? ''
      : 'https://api-alkitab.herokuapp.com/v2/';
}
