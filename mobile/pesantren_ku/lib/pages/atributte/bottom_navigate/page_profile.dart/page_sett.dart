import 'package:flutter/material.dart';
import 'package:page_transition/page_transition.dart';
import 'package:pesantren_ku/main.dart';
import 'package:pesantren_ku/utils/config/config.dart';
import 'package:pesantren_ku/utils/localization/localization_constans.dart';
import 'package:pesantren_ku/utils/theme/theme_mode_custom.dart';
import 'package:pesantren_ku/widget/custom_back_button.dart';
import 'package:pesantren_ku/widget/full_page_selection.dart';
import 'package:provider/provider.dart';

class PageSett extends StatefulWidget {
  const PageSett({super.key});

  @override
  State<PageSett> createState() => _PageSettState();
}

class _PageSettState extends State<PageSett> {
  late String _language = '';

  void _changeLanguage(Locale locale) {
    setLocale(locale.toString());
    MainContainer.setLocale(context, locale);
  }

  @override
  void initState() {
    super.initState();
    getLocale().then((Locale? l) {
      if (l.toString() == 'en_US') {
        setState(() {
          _language = getTranslated(context, 'inggris');
        });
      } else {
        setState(() {
          _language = getTranslated(context, 'indonesia');
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: ConfigColor.colorGreen1,
        elevation: 0,
        shadowColor: ConfigColor.colorMenu,
        leading: const ButtonBack(),
        title: Text(
          getTranslated(context, 'pengaturan'),
          style: TextStyle(
            fontSize: 18,
            letterSpacing: 0.5,
            color: ConfigColor.colorWhite,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      backgroundColor: Theme.of(context).colorScheme.background,
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  PageTransition<dynamic>(
                    child: FullPageSelection(
                      listTile: <String>[
                        getTranslated(context, 'indonesia'),
                        getTranslated(context, 'inggris'),
                      ],
                      title: getTranslated(context, 'pilih_bahasa'),
                    ),
                    type: PageTransitionType.fade,
                  ),
                ).then(
                  (dynamic cb) {
                    if (cb != null) {
                      setState(() => _language = cb as String);
                      if (cb == getTranslated(context, 'indonesia')) {
                        _changeLanguage(const Locale('id', 'ID'));
                      } else {
                        _changeLanguage(const Locale('en', 'US'));
                      }
                    }
                  },
                );
              },
              child: Card(
                child: Container(
                  decoration: BoxDecoration(
                    color: Theme.of(context).primaryColor,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: ConfigColor.colorWhite),
                  ),
                  height: 70,
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  width: MediaQuery.of(context).size.width,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(20, 0, 20, 0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: <Widget>[
                        Row(
                          children: <Widget>[
                            Icon(
                              Icons.language,
                              color: Theme.of(context).iconTheme.color,
                            ),
                            Padding(
                              padding: const EdgeInsets.only(left: 5),
                              child: Text(
                                getTranslated(context, 'bahasa'),
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyMedium!
                                    .copyWith(fontSize: 14),
                                textAlign: TextAlign.center,
                              ),
                            )
                          ],
                        ),
                        Padding(
                          padding: const EdgeInsets.only(right: 5),
                          child: Text(
                            _language,
                            style: Theme.of(context).textTheme.bodyMedium,
                            textScaleFactor: 1.0,
                          ),
                        )
                      ],
                    ),
                  ),
                ),
              ),
            ),
            Card(
              child: Container(
                decoration: BoxDecoration(
                  color: Theme.of(context).primaryColor,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: ConfigColor.colorWhite),
                ),
                padding: const EdgeInsets.symmetric(vertical: 10),
                width: MediaQuery.of(context).size.width,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: <Widget>[
                      Row(
                        children: <Widget>[
                          Icon(
                            Theme.of(context).brightness == Brightness.light
                                ? Icons.wb_sunny_sharp
                                : Icons.dark_mode_outlined,
                            color: Theme.of(context).iconTheme.color,
                          ),
                          Padding(
                            padding: const EdgeInsets.only(left: 5),
                            child: Text(
                              getTranslated(context, 'tema'),
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium!
                                  .copyWith(fontSize: 14),
                              textAlign: TextAlign.center,
                            ),
                          )
                        ],
                      ),
                      Padding(
                        padding: const EdgeInsets.only(right: 5),
                        child: Switch(
                          thumbColor:
                              Theme.of(context).brightness == Brightness.dark
                                  ? MaterialStateProperty.all<Color>(
                                      ConfigColor.colorPrimary,
                                    )
                                  : null,
                          trackColor:
                              Theme.of(context).brightness == Brightness.dark
                                  ? MaterialStateProperty.all<Color>(
                                      ConfigColor.colorWhite,
                                    )
                                  : null,
                          value:
                              Theme.of(context).brightness == Brightness.dark,
                          onChanged: (bool value) async {
                            await context
                                .read<ThemeModeCustom>()
                                .changeTheme(darkMode: value);
                          },
                          activeTrackColor:
                              ConfigColor.colorPrimary.withOpacity(0.3),
                          activeColor: ConfigColor.colorWhite,
                        ),
                      )
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
