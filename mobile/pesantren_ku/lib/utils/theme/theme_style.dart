import 'package:flutter/material.dart';

import '../../utils/config/config.dart';

class ThemeDataCustom {
  ThemeDataCustom();

  //tema terang
  static ThemeData light = ThemeData(
    brightness: Brightness.light,
    primarySwatch: ConfigColor.colorPrimaryMaterial,
    canvasColor: Colors.transparent,
    primaryColor: Colors.white,
    colorScheme: ColorScheme(
      brightness: Brightness.light,
      primary: Colors.white,
      onPrimary: Colors.white,
      secondary: ConfigColor.colorPrimaryMaterial,
      onSecondary: ConfigColor.colorPrimaryMaterial,
      error: ConfigColor.colorRed,
      onError: ConfigColor.colorRed,
      background: ConfigColor.colorWhite,
      onBackground: ConfigColor.colorWhite,
      surface: ConfigColor.colorWhite,
      onSurface: ConfigColor.colorWhite,
    ),
    textSelectionTheme: TextSelectionThemeData(
      cursorColor: ConfigColor.colorPrimary,
      selectionColor: ConfigColor.colorPrimary,
      selectionHandleColor: ConfigColor.colorPrimary,
    ),
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: Colors.white,
    ),
    textTheme: TextTheme(
      headlineSmall: TextStyle(
        fontFamily: Config.defaultFont,
        color: ConfigColor.colorBlack,
        fontWeight: FontWeight.w500,
        fontSize: 14.0,
      ),
      headlineMedium: TextStyle(
        fontFamily: Config.defaultFont,
        fontWeight: FontWeight.w500,
        color: ConfigColor.colorBlack,
        fontSize: 16.0,
      ),
      headlineLarge: TextStyle(
        fontFamily: Config.defaultFont,
        fontWeight: FontWeight.w600,
        color: ConfigColor.colorPrimary,
        fontSize: 19.0,
      ),
      displayLarge: TextStyle(
        fontFamily: Config.defaultFont,
        color: Colors.black,
        fontWeight: FontWeight.normal,
        fontSize: 22.0,
      ),
      bodyMedium: TextStyle(
        fontFamily: Config.defaultFont,
        color: ConfigColor.colorBlack,
        fontWeight: FontWeight.w400,
        fontSize: 14.0,
      ),
      bodyLarge: TextStyle(
        fontFamily: Config.defaultFont,
        fontWeight: FontWeight.w400,
        color: ConfigColor.colorBlack.withOpacity(0.64),
        fontSize: 16.0,
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ButtonStyle(
        foregroundColor: MaterialStateProperty.all<Color>(Colors.white),
        backgroundColor: MaterialStateProperty.all<Color>(Colors.white),
        elevation: MaterialStateProperty.all<double>(0.0),
        padding:
            MaterialStateProperty.all<EdgeInsets>(const EdgeInsets.all(10)),
        shape: MaterialStateProperty.all<RoundedRectangleBorder>(
          RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
            side: const BorderSide(color: Colors.white),
          ),
        ),
      ),
    ),
    iconTheme: IconThemeData(
      color: Colors.black.withOpacity(0.35),
    ),
    inputDecorationTheme: InputDecorationTheme(
      fillColor: Colors.white,
      errorStyle: TextStyle(
        fontSize: 13.0,
        fontWeight: FontWeight.w300,
        color: ConfigColor.colorRed,
      ),
      floatingLabelBehavior: FloatingLabelBehavior.never,
      enabledBorder: const OutlineInputBorder(
        borderRadius: BorderRadius.all(
          Radius.circular(10.0),
        ),
      ),
      disabledBorder: const OutlineInputBorder(
        borderRadius: BorderRadius.all(
          Radius.circular(10.0),
        ),
      ),
      focusedBorder: const OutlineInputBorder(
        borderRadius: BorderRadius.all(
          Radius.circular(10.0),
        ),
      ),
      errorBorder: const OutlineInputBorder(
        borderRadius: BorderRadius.all(
          Radius.circular(10.0),
        ),
      ),
      hintStyle: const TextStyle(
        fontSize: 14.0,
        fontWeight: FontWeight.w100,
        color: Colors.black26,
      ),
      labelStyle: TextStyle(
        fontSize: 14.0,
        fontWeight: FontWeight.w300,
        color: ConfigColor.colorMenu,
      ),
      helperStyle: TextStyle(
        fontSize: 14.0,
        fontWeight: FontWeight.w300,
        color: ConfigColor.colorMenu,
      ),
      iconColor: ConfigColor.colorMenu,
      contentPadding: const EdgeInsets.all(10),
      isDense: true,
    ),
    dividerTheme: DividerThemeData(
      thickness: 1.0,
      space: 17,
      color: const Color(0xff969191).withOpacity(0.17),
    ),
    cardTheme: CardTheme(
      color: ConfigColor.colorWhite,
      shadowColor: Colors.black45,
      elevation: 10,
      margin: const EdgeInsets.fromLTRB(10, 20, 10, 0),
      shape: RoundedRectangleBorder(
        side: const BorderSide(color: Colors.white70),
        borderRadius: BorderRadius.circular(10),
      ),
    ),
  );

  //tema gelap
  static ThemeData dark = ThemeData(
    brightness: Brightness.dark,
    primarySwatch: ConfigColor.colorPrimaryMaterial,
    canvasColor: Colors.transparent,
    primaryColor: ConfigColor.colorBlack5,
    colorScheme: ColorScheme(
      brightness: Brightness.dark,
      primary: ConfigColor.colorBlack5,
      onPrimary: ConfigColor.colorBlack5,
      secondary: ConfigColor.colorPrimaryMaterial,
      onSecondary: ConfigColor.colorPrimaryMaterial,
      error: ConfigColor.colorRed,
      onError: ConfigColor.colorRed,
      background: ConfigColor.colorBlack6,
      onBackground: ConfigColor.colorBlack6,
      surface: ConfigColor.colorBlack6,
      onSurface: ConfigColor.colorBlack6,
    ),
    textSelectionTheme: TextSelectionThemeData(
      cursorColor: ConfigColor.colorPrimary,
      selectionColor: ConfigColor.colorPrimary,
      selectionHandleColor: ConfigColor.colorPrimary,
    ),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: ConfigColor.colorBlack4,
    ),
    textTheme: TextTheme(
      headlineSmall: TextStyle(
        fontFamily: Config.defaultFont,
        color: ConfigColor.colorWhite,
        fontWeight: FontWeight.w500,
        fontSize: 14.0,
      ),
      headlineMedium: TextStyle(
        fontFamily: Config.defaultFont,
        fontWeight: FontWeight.w500,
        color: ConfigColor.colorWhite,
        fontSize: 16.0,
      ),
      headlineLarge: TextStyle(
        fontFamily: Config.defaultFont,
        fontWeight: FontWeight.w600,
        color: ConfigColor.colorPrimary,
        fontSize: 19.0,
      ),
      displayLarge: TextStyle(
        fontFamily: Config.defaultFont,
        color: ConfigColor.colorWhite.withOpacity(0.87),
        fontWeight: FontWeight.normal,
        fontSize: 22.0,
      ),
      bodyMedium: TextStyle(
        fontFamily: Config.defaultFont,
        color: ConfigColor.colorWhite.withOpacity(0.65),
        fontWeight: FontWeight.w400,
        fontSize: 14.0,
      ),
      bodyLarge: TextStyle(
        fontFamily: Config.defaultFont,
        fontWeight: FontWeight.w400,
        color: ConfigColor.colorWhite.withOpacity(0.30),
        fontSize: 16.0,
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ButtonStyle(
        foregroundColor:
            MaterialStateProperty.all<Color>(Colors.white.withOpacity(0.87)),
        backgroundColor:
            MaterialStateProperty.all<Color>(Colors.white.withOpacity(0.87)),
        elevation: MaterialStateProperty.all<double>(0.0),
        padding:
            MaterialStateProperty.all<EdgeInsets>(const EdgeInsets.all(10)),
        shape: MaterialStateProperty.all<RoundedRectangleBorder>(
          RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
            side: const BorderSide(color: Colors.white),
          ),
        ),
      ),
    ),
    iconTheme: IconThemeData(
      color: ConfigColor.colorWhite.withOpacity(0.35),
    ),
    inputDecorationTheme: InputDecorationTheme(
      fillColor: Colors.white,
      errorStyle: TextStyle(
        fontSize: 13.0,
        fontWeight: FontWeight.w300,
        color: ConfigColor.colorRed,
      ),
      floatingLabelBehavior: FloatingLabelBehavior.never,
      enabledBorder: const OutlineInputBorder(
        borderRadius: BorderRadius.all(
          Radius.circular(10.0),
        ),
      ),
      disabledBorder: const OutlineInputBorder(
        borderRadius: BorderRadius.all(
          Radius.circular(10.0),
        ),
      ),
      focusedBorder: const OutlineInputBorder(
        borderRadius: BorderRadius.all(
          Radius.circular(10.0),
        ),
      ),
      errorBorder: const OutlineInputBorder(
        borderRadius: BorderRadius.all(
          Radius.circular(10.0),
        ),
      ),
      hintStyle: const TextStyle(
        fontSize: 14.0,
        fontWeight: FontWeight.w100,
        color: Colors.black26,
      ),
      labelStyle: TextStyle(
        fontSize: 14.0,
        fontWeight: FontWeight.w300,
        color: ConfigColor.colorMenu,
      ),
      helperStyle: TextStyle(
        fontSize: 14.0,
        fontWeight: FontWeight.w300,
        color: ConfigColor.colorMenu,
      ),
      iconColor: ConfigColor.colorMenu,
      contentPadding: const EdgeInsets.all(10),
      isDense: true,
    ),
    dividerTheme: DividerThemeData(
      thickness: 1.0,
      space: 17,
      color: const Color(0xff969191).withOpacity(0.17),
    ),
    cardTheme: CardTheme(
      color: ConfigColor.colorBlack3,
      elevation: 10,
      margin: const EdgeInsets.fromLTRB(10, 20, 10, 0),
      shape: RoundedRectangleBorder(
        side: BorderSide(color: ConfigColor.colorBlack3),
        borderRadius: BorderRadius.circular(10),
      ),
    ),
  );
}
