import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
part 'config_color.dart';
part 'config_enum.dart';
part 'config_image.dart';
class Config {
  Config();
  static String defaultFont = 'Poppins';
  static Environment env = Environment.production;

  static String isAbsenString = 'is_absen';
  static GoogleSignIn googleSignIn = GoogleSignIn(
    scopes: <String>[
      'email',
    ],
  );

  //App domain API
  static String domain = env == Environment.production ? 'https://pujakesuma.gnusa.id/service/' : '';
}
