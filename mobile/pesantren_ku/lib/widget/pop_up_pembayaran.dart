// ignore_for_file: avoid_single_cascade_in_expression_statements, deprecated_member_use

import 'package:another_flushbar/flushbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:pesantren_ku/utils/config/config.dart';
import 'package:pesantren_ku/utils/localization/localization_constans.dart';

Widget popUpPembayaran(BuildContext context) => DraggableScrollableSheet(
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
                offset: const Offset(
                  0,
                  -5,
                ),
              )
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
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: Text(
                        getTranslated(context, 'Pilih Metode Pembayaran'),
                        style: Theme.of(context).textTheme.headlineSmall,
                        textScaleFactor: 1.0,
                      ),
                    ),
                    const Divider(height: 0.0),
                  ],
                ),
              ),
              Expanded(
                child: ListView(
                  shrinkWrap: true,
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.only(left: 5, right: 5),
                  children: <Widget>[
                    Card(
                      child: Container(
                        decoration: BoxDecoration(
                          color: Theme.of(context).primaryColor,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: ConfigColor.colorWhite),
                        ),
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          children: <Widget>[
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: <Widget>[
                                Text(
                                  getTranslated(context, 'Iuran Bulanan'),
                                ),
                                Chip(
                                  backgroundColor: ConfigColor.colorGreen,
                                  label: Text(
                                    getTranslated(context, 'Belum Bayar'),
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyMedium!
                                        .copyWith(
                                          color: ConfigColor.colorWhite,
                                        ),
                                    textAlign: TextAlign.center,
                                  ),
                                  avatar: Icon(
                                    Icons.cancel_rounded,
                                    color: ConfigColor.colorWhite,
                                  ),
                                ),
                              ],
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: <Widget>[
                                garis(),
                                garis(),
                                garis(),
                                garis(),
                                garis(),
                                garis(),
                                garis(),
                                garis(),
                                garis(),
                                garis(),
                                garis(),
                                garis(),
                                garis(),
                                garis(),
                                garis(),
                                garis(),
                                garis(),
                                garis(),
                                garis(),
                                garis(),
                              ],
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: <Widget>[
                                Text(
                                  getTranslated(context, 'Total'),
                                ),
                                const Text('Rp175.000')
                              ],
                            ),
                            const Divider(),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: <Widget>[
                                Text(
                                  getTranslated(context, 'Jatuh Tempo'),
                                ),
                                const Text('12-10-2023 08:00 AM')
                              ],
                            )
                          ],
                        ),
                      ),
                    ),
                    const Padding(
                      padding: EdgeInsets.fromLTRB(15, 0, 15, 0),
                      child: Divider(height: 35),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Padding(
                          padding: const EdgeInsets.only(left: 17),
                          child: Text(
                            getTranslated(context, 'Virtual Account(Sinarmas)'),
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
                              padding: const EdgeInsets.fromLTRB(5, 0, 10, 0),
                              child: ListTile(
                                leading: Container(
                                  height: 30,
                                  width: 30,
                                  decoration: const BoxDecoration(
                                    shape: BoxShape.circle,
                                  ),
                                  child: Image.network(
                                    'https://depopipa.co.id/wp-content/uploads/2016/01/Sinar-mas.png',
                                    fit: BoxFit.fill,
                                  ),
                                ),
                                title: Text(
                                  '086492686649269',
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyMedium!
                                      .copyWith(
                                        fontSize: 15,
                                        fontWeight: FontWeight.w600,
                                      ),
                                ),
                                trailing: IconButton(
                                  onPressed: () async {
                                    await Clipboard.setData(
                                      const ClipboardData(
                                        text: '086492686649269',
                                      ),
                                    ).then(
                                      (_) {
                                        Flushbar<dynamic>(
                                          margin: const EdgeInsets.all(10),
                                          borderRadius:
                                              BorderRadius.circular(10),
                                          flushbarPosition:
                                              FlushbarPosition.TOP,
                                          title: 'Notification',
                                          message: 'Copied!',
                                          duration: const Duration(seconds: 2),
                                        )..show(context);
                                      },
                                    );
                                  },
                                  icon: const Icon(Icons.copy),
                                ),
                                onTap: () {},
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),
                        Padding(
                          padding: const EdgeInsets.only(left: 17),
                          child: Text(
                            getTranslated(context, 'Virtual Account(BNC)'),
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
                              padding: const EdgeInsets.fromLTRB(5, 0, 10, 0),
                              child: ListTile(
                                leading: Container(
                                  height: 30,
                                  width: 30,
                                  decoration: const BoxDecoration(
                                    shape: BoxShape.circle,
                                  ),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(3),
                                    child: Image.network(
                                      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRS3wZv8UOvgcW1UTEjsQCi1RzEQYPqo-8k7LrgcsFRvDxyQaQeVE4Li5BE2Y9KuFjUgvU&usqp=CAU',
                                      fit: BoxFit.fill,
                                    ),
                                  ),
                                ),
                                title: Text(
                                  '748628672367757',
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyMedium!
                                      .copyWith(
                                        fontSize: 15,
                                        fontWeight: FontWeight.w600,
                                      ),
                                ),
                                trailing: IconButton(
                                  onPressed: () async {
                                    await Clipboard.setData(
                                      const ClipboardData(
                                        text: '528361913628',
                                      ),
                                    ).then(
                                      (_) {
                                        Flushbar<dynamic>(
                                          margin: const EdgeInsets.all(10),
                                          borderRadius:
                                              BorderRadius.circular(10),
                                          flushbarPosition:
                                              FlushbarPosition.TOP,
                                          title: 'Notification',
                                          message: 'Copied!',
                                          duration: const Duration(seconds: 2),
                                        )..show(context);
                                      },
                                    );
                                  },
                                  icon: const Icon(Icons.copy),
                                ),
                                onTap: () {},
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),
                        Padding(
                          padding: const EdgeInsets.only(left: 17),
                          child: Text(
                            getTranslated(context, 'Total Tagihan'),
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
                              padding: const EdgeInsets.fromLTRB(5, 0, 10, 0),
                              child: ListTile(
                                leading: Text(
                                  'Rp175.000',
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyMedium!
                                      .copyWith(
                                        fontSize: 15,
                                        fontWeight: FontWeight.w600,
                                      ),
                                ),
                                trailing: IconButton(
                                  onPressed: () async {
                                    await Clipboard.setData(
                                      const ClipboardData(
                                        text: '32.000',
                                      ),
                                    ).then(
                                      (_) {
                                        Flushbar<dynamic>(
                                          margin: const EdgeInsets.all(10),
                                          borderRadius:
                                              BorderRadius.circular(10),
                                          flushbarPosition:
                                              FlushbarPosition.TOP,
                                          title: 'Notification',
                                          message: 'Copied!',
                                          duration: const Duration(seconds: 2),
                                        )..show(context);
                                      },
                                    );
                                  },
                                  icon: const Icon(Icons.copy),
                                ),
                                onTap: () {},
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );

Widget garis() => SizedBox(
      height: 15,
      width: 10,
      child: Divider(
        color: ConfigColor.colorMenu,
      ),
    );
