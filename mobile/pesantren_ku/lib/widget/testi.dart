// ignore_for_file: deprecated_member_use, library_private_types_in_public_api

import 'package:flutter/material.dart';
import 'package:pesantren_ku/utils/config/config.dart';
import 'package:pesantren_ku/utils/localization/localization_constans.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Testi extends StatefulWidget {
  const Testi({super.key});
  @override
  _TestiState createState() => _TestiState();
}

class _TestiState extends State<Testi> {
  bool? darkMode;

  Future<void> _getTheme() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() => darkMode = prefs.getBool('theme-qp'));
  }

  Future<void> _setTheme(bool d) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setBool('theme-qp', d);
    setState(() => darkMode = d);
  }

  _TestiState();

  @override
  void initState() {
    super.initState();

    _getTheme();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: darkMode == null
          ? Theme.of(context).colorScheme.background
          : (darkMode == true
              ? ConfigColor.colorBlack
              : ConfigColor.colorWhite),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 50, 20, 5),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                Row(
                  children: <Widget>[
                    IconButton(
                      padding: const EdgeInsets.only(right: 20),
                      icon: Icon(
                        Icons.cancel,
                        size: 30,
                        color: darkMode == null
                            ? Theme.of(context).iconTheme.color
                            : (darkMode == true
                                ? ConfigColor.colorWhite
                                : ConfigColor.colorBlack),
                      ),
                      onPressed: () {
                        Navigator.pop(context);
                      },
                    ),
                    Text(
                      getTranslated(context, 'Detail Qr Code'),
                      style: Theme.of(context).textTheme.headline6!.copyWith(
                            fontSize: 18,
                            color: darkMode == null
                                ? null
                                : (darkMode == true
                                    ? ConfigColor.colorWhite
                                    : ConfigColor.colorBlack),
                          ),
                      textAlign: TextAlign.left,
                    ),
                  ],
                ),
                IconButton(
                  icon: Icon(
                      darkMode != null
                          ? (darkMode == true
                              ? Icons.light_mode_rounded
                              : Icons.dark_mode_rounded)
                          : Theme.of(context).brightness == Brightness.dark
                              ? Icons.light_mode_rounded
                              : Icons.dark_mode_rounded,
                      color: darkMode == null
                          ? Theme.of(context).iconTheme.color
                          : (darkMode == true
                              ? ConfigColor.colorWhite
                              : ConfigColor.colorBlack)),
                  onPressed: () async {
                    _setTheme(darkMode != null
                        ? (darkMode == true ? false : true)
                        : (Theme.of(context).brightness == Brightness.dark
                            ? false
                            : true));
                  },
                )
              ],
            ),
          ),
          Expanded(
            child: Container(
              width: MediaQuery.of(context).size.width,
              decoration: BoxDecoration(
                color: darkMode == null
                    ? Theme.of(context).primaryColor
                    : (darkMode == true ? Colors.black : Colors.white),
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(30),
                  topRight: Radius.circular(30),
                ),
              ),
              child: ListView(
                padding: const EdgeInsets.only(bottom: 20),
                children: <Widget>[
                  Container(
                    width: MediaQuery.of(context).size.width,
                    decoration: BoxDecoration(
                      color: darkMode == null
                          ? Theme.of(context).primaryColor
                          : (darkMode == true ? Colors.black : Colors.white),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: Theme.of(context).brightness == Brightness.light
                            ? ConfigColor.colorWhite.withOpacity(0.3)
                            : Colors.grey.withOpacity(0.5),
                      ),
                    ),
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      children: <Widget>[
                        ClipRRect(
                          borderRadius: BorderRadius.circular(10.0),
                          child: Image.asset(
                            'assets/images/man.png',
                            height: 64.0,
                          ),
                        ),
                        const SizedBox(height: 20),
                        Text(
                          'User Rizky',
                          style: Theme.of(context)
                              .textTheme
                              .headlineMedium!
                              .copyWith(
                                color: darkMode == null
                                    ? null
                                    : (darkMode == true
                                        ? ConfigColor.colorWhite
                                        : ConfigColor.colorBlack),
                              ),
                          textAlign: TextAlign.left,
                        ),
                        const SizedBox(height: 5),
                        Text(
                          'Bandung, Jawa Barat',
                          style:
                              Theme.of(context).textTheme.bodyMedium!.copyWith(
                                    color: darkMode == null
                                        ? null
                                        : (darkMode == true
                                            ? ConfigColor.colorWhite
                                            : ConfigColor.colorBlack),
                                  ),
                          textAlign: TextAlign.left,
                        ),
                      ],
                    ),
                  ),
                  Container(
                    width: MediaQuery.of(context).size.width,
                    padding: const EdgeInsets.all(20),
                    margin: const EdgeInsets.symmetric(vertical: 30),
                    decoration: BoxDecoration(
                      color: darkMode == null
                          ? Theme.of(context).primaryColor
                          : (darkMode == true ? Colors.black : Colors.white),
                      borderRadius: const BorderRadius.all(Radius.circular(20)),
                    ),
                    child: Column(
                      children: <Widget>[
                        Container(
                          width: MediaQuery.of(context).size.width,
                          decoration: BoxDecoration(
                            color: darkMode == null
                                ? Theme.of(context).primaryColor
                                : (darkMode == true
                                    ? Colors.black
                                    : Colors.white),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: Theme.of(context).brightness ==
                                      Brightness.light
                                  ? ConfigColor.colorWhite.withOpacity(0.3)
                                  : Colors.grey.withOpacity(0.3),
                            ),
                          ),
                          padding: const EdgeInsets.all(20),
                          child: QrImageView(
                            foregroundColor: darkMode == null
                                ? Theme.of(context).textTheme.bodyText1!.color
                                : (darkMode == true
                                    ? ConfigColor.colorWhite
                                    : ConfigColor.colorBlack),
                            data: 'Simpel QR Code',
                            version: QrVersions.auto,
                            size: 320,
                            gapless: false,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
