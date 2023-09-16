// ignore_for_file: depend_on_referenced_packages

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:pesantren_ku/pages/atributte/page_splash/page_splash_screen.dart';
import 'package:pesantren_ku/utils/config/change_statusbar_color.dart';
import 'package:pesantren_ku/utils/config/config.dart';
import 'package:pesantren_ku/utils/localization/custom_localization.dart';
import 'package:pesantren_ku/utils/localization/localization_constans.dart';
import 'package:pesantren_ku/utils/theme/theme_mode_custom.dart';
import 'package:pesantren_ku/utils/theme/theme_style.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

void main() {
  SystemChrome.setSystemUIOverlayStyle(
    SystemUiOverlayStyle(statusBarColor: ConfigColor.colorGreen1),
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: <SingleChildWidget>[
        ChangeNotifierProvider<ThemeModeCustom>(
          create: (_) => ThemeModeCustom(),
        ),
      ],
      child: const MainContainer(),
    );
  }
}

class MainContainer extends StatefulWidget {
  static void setLocale(BuildContext context, Locale locale) {
    final _MainContainerState? state =
        context.findRootAncestorStateOfType<_MainContainerState>();
    state?.setLocale(locale);
  }

  const MainContainer({super.key});

  @override
  State<MainContainer> createState() => _MainContainerState();
}

class _MainContainerState extends State<MainContainer> {
  Locale? _locale;

  void setLocale(Locale locale) {
    setState(() => _locale = locale);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    getLocale().then((Locale? locale) {
      setState(() {
        _locale = locale;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<ThemeMode>(
      future: context.watch<ThemeModeCustom>().themeMode,
      builder: (_, AsyncSnapshot<ThemeMode> snapshot) {
        if (snapshot.data == ThemeMode.dark) {
          changeStatusBarColor(statusBarIconBrightness: Brightness.light);
        } else {
          changeStatusBarColor(statusBarIconBrightness: Brightness.dark);
        }
        return snapshot.hasData
            ? MaterialApp(
                theme: ThemeDataCustom.light,
                darkTheme: ThemeDataCustom.dark,
                themeMode: snapshot.data,
                debugShowCheckedModeBanner: false,
                locale: _locale,
                supportedLocales: const <Locale>[
                  Locale('en', 'US'),
                  Locale('id', 'ID')
                ],
                localizationsDelegates: const <LocalizationsDelegate<dynamic>>[
                  CustomLocalizations.delegate,
                  GlobalMaterialLocalizations.delegate,
                  GlobalWidgetsLocalizations.delegate,
                  GlobalCupertinoLocalizations.delegate,
                ],
                localeResolutionCallback:
                    (Locale? locale, Iterable<Locale> supportedLocales) {
                  for (final Locale supportedLocale in supportedLocales) {
                    if (supportedLocale.languageCode == locale?.languageCode &&
                        supportedLocale.countryCode == locale?.countryCode) {
                      return supportedLocale;
                    }
                  }
                  return supportedLocales.first;
                },
                home: const PageSplashScreen(),
                //home: const PageBottom(),
              )
            : const Center(
                child: CircularProgressIndicator(),
              );
      },
    );
  }
}
