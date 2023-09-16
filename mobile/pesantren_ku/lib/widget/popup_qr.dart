// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:pesantren_ku/utils/config/config.dart';
import 'package:pesantren_ku/utils/localization/localization_constans.dart';
import 'package:pesantren_ku/utils/theme/theme_mode_custom.dart';
import 'package:provider/provider.dart';
import 'package:qr_flutter/qr_flutter.dart';

Widget profileQrPopup(BuildContext context) => DraggableScrollableSheet(
      minChildSize: 1,
      initialChildSize: 1,
      builder: (BuildContext context, ScrollController scrollController) {
        return Container(
          margin: const EdgeInsets.only(top: 40),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.background,
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(16),
              topRight: Radius.circular(16),
            ),
            boxShadow: <BoxShadow>[
              BoxShadow(
                color: ConfigColor.colorBlack,
                blurRadius: 45.0,
                spreadRadius: 1.0,
                offset: const Offset(0, -5),
              ),
            ],
          ),
          child: Column(
            children: <Widget>[
              DraggableScrollableActuator(
                child: Column(
                  children: <Widget>[
                    Container(
                      height: 2,
                      width: 24,
                      margin: const EdgeInsets.only(top: 12),
                      decoration: BoxDecoration(
                        color: ConfigColor.colorGray,
                        borderRadius:
                            const BorderRadius.all(Radius.circular(1)),
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: <Widget>[
                        const SizedBox(width: 70),
                        Padding(
                          padding: const EdgeInsets.all(16),
                          child: Text(
                            getTranslated(context, 'Detail QR'),
                            style: Theme.of(context)
                                .textTheme
                                .headlineSmall!
                                .copyWith(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 20,
                                ),
                            textScaleFactor: 1.0,
                          ),
                        ),
                        Switch(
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
                      ],
                    ),
                    const Divider(height: 0.0),
                  ],
                ),
              ),
              Expanded(
                child: ListView(
                  shrinkWrap: true,
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.all(16),
                  children: <Widget>[
                    Container(
                      width: MediaQuery.of(context).size.width,
                      decoration: BoxDecoration(
                        color: Theme.of(context).primaryColor,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color:
                              Theme.of(context).brightness == Brightness.light
                                  ? ConfigColor.colorWhite
                                  : Colors.grey.withOpacity(0.3),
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
                            style: Theme.of(context).textTheme.headlineMedium,
                            textAlign: TextAlign.left,
                          ),
                          const SizedBox(height: 5),
                          Text(
                            'Bandung, Jawa Barat',
                            style: Theme.of(context).textTheme.bodyMedium,
                            textAlign: TextAlign.left,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    Container(
                      width: MediaQuery.of(context).size.width,
                      decoration: BoxDecoration(
                        color: Theme.of(context).primaryColor,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color:
                              Theme.of(context).brightness == Brightness.light
                                  ? ConfigColor.colorWhite
                                  : Colors.grey.withOpacity(0.3),
                        ),
                      ),
                      padding: const EdgeInsets.all(20),
                      child: QrImageView(
                        foregroundColor:
                            Theme.of(context).brightness == Brightness.light
                                ? Colors.black
                                : Colors.white,
                        data: 'This is a sample QR code',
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
        );
      },
    );
