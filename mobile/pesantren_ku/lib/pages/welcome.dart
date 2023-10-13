import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:pesantren_ku/pages/login.dart';
import 'package:pesantren_ku/utils/animation_navigator.dart';
import 'package:pesantren_ku/utils/change_statusbar_color.dart';
import 'package:pesantren_ku/utils/config/config.dart';
import 'package:pesantren_ku/utils/localization/custom_localization.dart';
import 'package:pesantren_ku/utils/localization/localization_constants.dart';
import 'package:pesantren_ku/utils/theme/theme_style.dart';
import 'package:pesantren_ku/widget/button.dart';
import 'package:pesantren_ku/widget/fullpage_sellection.dart';
import 'package:pesantren_ku/widget/popup.dart';

class Welcome extends StatefulWidget{

  //Function for set Local attribute in _MyAppState class from other class
  static void setLocale(BuildContext context, Locale locale){
    final _WelcomeState? state = context.findAncestorStateOfType<_WelcomeState>();
    state?.setLocale(locale);
  }

  @override
  _WelcomeState createState() => _WelcomeState();
}

class _WelcomeState extends State<Welcome> {

  //Define default Locale variable
  Locale? _locale;

  //function for set local attribute class from parent class (MyApp)
  void setLocale(Locale locale){
    setState(() => _locale = locale);
  }

  //like initStete function, this function run for provide code when class was loaded
  @override
  void didChangeDependencies() {
    getLocale().then((Locale? locale){
      setState(() {
        _locale = locale;
      });
    });
    super.didChangeDependencies();
  }

  @override
  Widget build(BuildContext context) {

    changeStatusBarColor(
        statusBarIconBrightness: Brightness.light,
    );

    return MaterialApp(
        title: 'Pesantrenku',
        theme: ThemeDataCustom.light,
        darkTheme: ThemeDataCustom.dark,
        debugShowCheckedModeBanner : false,
        //Add default locale class to MaterialApp locale attribute
        locale: _locale,
        supportedLocales: const<Locale>[
          Locale('en', 'US'),
          Locale('id', 'ID')
        ],
        //Add buildup delegate and custom delegate that we made
        localizationsDelegates: const <LocalizationsDelegate<dynamic>>[
          CustomLocalizations.delegate, //Custom delegate
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate
        ],
        //Create callback logic for locale
        localeResolutionCallback: (Locale? locale, Iterable<Locale> supportedLocales){
          for(final Locale supportedLocale in supportedLocales){
            if(supportedLocale.languageCode == locale?.languageCode && supportedLocale.countryCode == locale?.countryCode){
              return supportedLocale;
            }
          }
          return supportedLocales.first; //if default locale not support, use first local in supportedLocales list (english)
        },
        home: const WelcomePage(),
    );
  }
}

class WelcomePage extends StatefulWidget {
  const WelcomePage({super.key});
  @override
  _WelcomePageState createState() => _WelcomePageState();
}

class _WelcomePageState extends State<WelcomePage> {

  void _changeLanguage(Locale locale){
    setLocale(locale.toString());
    Welcome.setLocale(context, locale);
  }

  _WelcomePageState();

  @override
  void initState(){
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).primaryColor,
      appBar: AppBar(
          title: Padding(
            padding: const EdgeInsets.only(left: 15, top: 30),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                Text(
                  getTranslated(context,'welcome_header'),
                  style: Theme.of(context).textTheme.displayLarge,
                ),
                IconButton(icon: Icon(Icons.language_rounded, color: Theme.of(context).iconTheme.color), onPressed: (){
                  Navigator.push(
                    context,
                    MaterialPageRoute<String>(builder: (BuildContext context) => FullPageSelection(title: getTranslated(context,'pilih_bahasa'), listTile: <String>[
                      getTranslated(context,'indonesia'),
                      getTranslated(context,'inggris'),
                    ],),),
                  ).then((String? cb){
                    if(cb == 'Indonesia'){
                      _changeLanguage(const Locale('id', 'ID'));
                    } else {
                      _changeLanguage(const Locale('en', 'US'));
                    }
                  });
                },)
              ],
            ),
          ),
          backgroundColor: Theme.of(context).primaryColor,
          elevation: 0.0,
      ),
      body: Padding(
        padding: const EdgeInsets.only(top: 20),
        child: Flex(
          direction: Axis.vertical,
          children: <Widget>[
            Expanded(
              child: Scrollbar(
                child: ListView(
                  padding : const EdgeInsets.fromLTRB(30, 10, 30, 0),
                  physics: const BouncingScrollPhysics(),
                  children: <Widget>[
                    Text(
                      getTranslated(context,'ketentuan'),
                      style: Theme.of(context).textTheme.displayLarge,
                    ),
                    Text(
                      getTranslated(context,'ketentuan_dec'),
                      style: Theme.of(context).textTheme.bodyMedium,
                      textScaleFactor: 1.0,
                    ),
                    Text(
                      getTranslated(context,'kebijakan_pribadi'),
                      style: Theme.of(context).textTheme.displayLarge,
                    ),
                    Text(
                      getTranslated(context,'kebijakan_pribadi_dec'),
                      style: Theme.of(context).textTheme.bodyMedium,
                      textScaleFactor: 1.0,
                    ),
                    Text(
                      getTranslated(context,'penolakan'),
                      style: Theme.of(context).textTheme.displayLarge,
                    ),
                    Text(
                      getTranslated(context,'penolakan_dec'),
                      style: Theme.of(context).textTheme.bodyMedium,
                      textScaleFactor: 1.0,
                    ),
                    Text(
                      getTranslated(context,'keterbatasan'),
                      style: Theme.of(context).textTheme.displayLarge,
                    ),
                    Text(
                      getTranslated(context,'keterbatasan_dec'),
                      style: Theme.of(context).textTheme.bodyMedium,
                      textScaleFactor: 1.0,
                    ),
                    Text(
                      getTranslated(context,'revisi'),
                      style: Theme.of(context).textTheme.displayLarge,
                    ),
                    Text(
                      getTranslated(context,'revisi_dec'),
                      style: Theme.of(context).textTheme.bodyMedium,
                      textScaleFactor: 1.0,
                    ),
                    Text(
                      getTranslated(context,'links'),
                      style: Theme.of(context).textTheme.displayLarge,
                    ),
                    Text(
                      getTranslated(context,'links_dec'),
                      style: Theme.of(context).textTheme.bodyMedium,
                      textScaleFactor: 1.0,
                    ),
                    Text(
                      getTranslated(context,'syarat_pengguna'),
                      style: Theme.of(context).textTheme.displayLarge,
                    ),
                    Text(
                      getTranslated(context,'syarat_pengguna_dec'),
                      style: Theme.of(context).textTheme.bodyMedium,
                      textScaleFactor: 1.0,
                    ),
                    Text(
                      getTranslated(context,'hukum'),
                      style: Theme.of(context).textTheme.displayLarge,
                    ),
                    Text(
                      getTranslated(context,'hukum_dec'),
                      style: Theme.of(context).textTheme.bodyMedium,
                      textScaleFactor: 1.0,
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(30, 20, 30, 10),
              child: Flex(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                direction: Axis.horizontal,
                children: <Widget>[
                  SizedBox(
                    width: MediaQuery.of(context).size.width/2-40,
                    child: ButtonCustom(
                        label: getTranslated(context,'batal'),
                        backgroundColor: Colors.white,
                        fontColor: ConfigColor.colorBlack,
                        onPressed: () async { //pushAndRemoveUntil
                          popup(
                              context: context,
                              subTitle: getTranslated(context,'keluar_alert'),
                              onYes: (){
                                exit(0);
                              },
                          );
                        },
                    ),
                  ),
                  SizedBox(
                    width: MediaQuery.of(context).size.width/2-40,
                    child: ButtonCustom(
                        label: getTranslated(context,'saya_setuju'),
                        fontColor: Colors.white,
                        onPressed: () {
                          Navigator.push(
                            context,
                            AnimationNavigator(child: const LoginBody()),
                          );
                        },
                    ),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Text(
          'Copyright © 2023 Pesantrenku, All rights reserved.',
          style: Theme.of(context).textTheme.bodyMedium!.copyWith(
            fontSize: 10,
            fontWeight: FontWeight.w500,
          ),
          textAlign: TextAlign.center,
          textScaleFactor: 1.0,
        ),
      ),
    );
  }
}
