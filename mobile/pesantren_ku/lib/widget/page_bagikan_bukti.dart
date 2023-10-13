// ignore_for_file: deprecated_member_use

import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pesantren_ku/utils/config/config.dart';
import 'package:pesantren_ku/utils/localization/localization_constans.dart';
import 'package:pesantren_ku/widget/custom_back_button.dart';
import 'package:pesantren_ku/widget/pop_up_pembayaran.dart';
import 'package:screenshot/screenshot.dart';
import 'package:share_plus/share_plus.dart';

class PageBagikanBukti extends StatefulWidget {
  const PageBagikanBukti({super.key});

  @override
  State<PageBagikanBukti> createState() => _PageBagikanBuktiState();
}

class _PageBagikanBuktiState extends State<PageBagikanBukti> {
  ScreenshotController screenshotController = ScreenshotController();
  Future<void> captureAndShareScreenshot(BuildContext context) async {
    try {
      final imageUint8List = await screenshotController.capture();

      final directory = await getTemporaryDirectory();
      final imagePath = '${directory.path}/Bukti Pembayaran.png';
      final imageFile = File(imagePath);
      await imageFile.writeAsBytes(imageUint8List!);

      await Share.shareFiles([imagePath]);
    } catch (e) {
      if (kDebugMode) {
        print('Error: $e');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      appBar: AppBar(
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
            child: TextButton(
              onPressed: () => captureAndShareScreenshot(context),
              style: TextButton.styleFrom(
                fixedSize: const Size(100, 40),
                backgroundColor: ConfigColor.colorGreen1,
              ),
              child: const Text('BAGIKAN'),
            ),
          ),
        ],
        backgroundColor: Theme.of(context).colorScheme.background,
        elevation: 0,
        leading: const ButtonBack1(),
      ),
      body: Screenshot(
        controller: screenshotController,
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: Theme.of(context).primaryColor,
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20),
            ),
          ),
          child: Column(
            children: <Widget>[
              Column(
                children: <Widget>[
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Text(
                      getTranslated(context, 'Detail Pembayaran'),
                      style:
                          Theme.of(context).textTheme.headlineSmall!.copyWith(
                                fontSize: 20,
                              ),
                      textScaleFactor: 1.0,
                    ),
                  ),
                  const Divider(height: 0.0),
                  SizedBox(
                    height: 120,
                    width: 130,
                    child: Image.asset(
                      'assets/images/icon_remove.png',
                      fit: BoxFit.cover,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Text(
                      getTranslated(context, '20 Sep 2023 - 14.23'),
                      style: TextStyle(
                        color: ConfigColor.colorMenu,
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
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        children: <Widget>[
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: <Widget>[
                              Text(
                                getTranslated(context, 'Iuran Bulanan'),
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Chip(
                                backgroundColor: ConfigColor.colorGreen1,
                                label: Text(
                                  getTranslated(context, 'Sudah Bayar'),
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyMedium!
                                      .copyWith(
                                        color: ConfigColor.colorWhite,
                                      ),
                                  textAlign: TextAlign.center,
                                ),
                                avatar: Icon(
                                  Icons.check_circle_outline,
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
                          const SizedBox(height: 10),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: <Widget>[
                              Text(
                                getTranslated(context, 'Total Bayar'),
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const Text(
                                'Rp175.000',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 15),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: <Widget>[
                              Text(
                                getTranslated(context, 'Metode Pembayaran'),
                              ),
                              const Text('VA Sinarmas'),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  const Padding(
                    padding: EdgeInsets.fromLTRB(15, 0, 15, 0),
                    child: Divider(height: 30),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Padding(
                        padding: const EdgeInsets.only(left: 15),
                        child: Text(
                          getTranslated(context, 'Detail Transaksi'),
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                      ),
                      const SizedBox(height: 15),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 15),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: <Widget>[
                            Text(
                              getTranslated(context, 'ID Transaksi'),
                              style: const TextStyle(
                                fontSize: 13,
                              ),
                            ),
                            Text(
                              getTranslated(context, '073452968352836'),
                              style: const TextStyle(
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
