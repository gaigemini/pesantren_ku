// ignore_for_file: depend_on_referenced_packages

import 'package:flutter/material.dart';
import 'package:pesantren_ku/models/verification_model.dart';
import 'package:pesantren_ku/pages/atributte/bottom_navigate/page_bottom.dart';
import 'package:pesantren_ku/pages/email_verification.dart';
import 'package:pesantren_ku/pages/welcome.dart';
import 'package:pesantren_ku/services/drift/drift_database.dart';
import 'package:pesantren_ku/utils/change_prefs.dart';
import 'package:pesantren_ku/utils/change_statusbar_color.dart';
import 'package:pesantren_ku/utils/localization/custom_localization.dart';
import 'package:pesantren_ku/utils/localization/localization_constans.dart';
import 'package:pesantren_ku/utils/provider/profile.dart';
import 'package:pesantren_ku/utils/theme/theme_mode_custom.dart';
import 'package:pesantren_ku/utils/theme/theme_style.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';
import 'package:shared_preferences/shared_preferences.dart';

// void main() {
//   SystemChrome.setSystemUIOverlayStyle(
//     SystemUiOverlayStyle(statusBarColor: ConfigColor.colorGreen1),
//   );
//   runApp(const MyApp());
// }

final AppDatabase appDatabase = AppDatabase();
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final SharedPreferences prefs = await SharedPreferences.getInstance();
  final VerificationModel verificationModel = await getPrefsVerification();

  //navigasi ke verifikasi email jika sebelumnya pengguna belum melakukan verifikasi email
  if(verificationModel.date!=''){
    final DateTime verDate = DateTime.parse(verificationModel.date);
    final DateTime now = DateTime.now();
    if(verDate.difference(now).inSeconds > 0){
      runApp(EmailVerification(verificationModel: verificationModel),);
      return;
    } else {
      //hapus cache verifikasi
      clearPrefsVerification();
    }
  }

  //check apakah pengguna sudah login atau belum
  if(prefs.getString('token') != null){
    runApp(const MyApp());
  } else {
    runApp(Welcome());
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: <SingleChildWidget>[
        ChangeNotifierProvider<ThemeModeCustom>(create: (_) => ThemeModeCustom()),
        ChangeNotifierProvider<ProfileProvider>(create: (_) => ProfileProvider()),
        ChangeNotifierProvider<LoginProvider>(create: (_) => LoginProvider()),
        Provider<AcaraPartisipanDao>(create: (_) => appDatabase.acaraPartisipanDao),
        Provider<AcaraDao>(create: (_) => appDatabase.acaraDao),
        Provider<BeritaDao>(create: (_) => appDatabase.beritaDao),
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
                initialRoute: '/',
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
                //home: const PageSplashScreen(),
                home: const PageBottom(),
              )
            : const Center(
                child: CircularProgressIndicator(),
              );
      },
    );
  }
}
