// ignore_for_file: deprecated_member_use, unused_element

import 'dart:typed_data';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:page_transition/page_transition.dart';
import 'package:pesantren_ku/pages/atributte/bottom_navigate/page_profile.dart/page_edit_profile.dart';
import 'package:pesantren_ku/pages/atributte/bottom_navigate/page_profile.dart/page_ganti_pass.dart';
import 'package:pesantren_ku/pages/atributte/bottom_navigate/page_profile.dart/page_tentang.dart';
import 'package:pesantren_ku/pages/login.dart';
import 'package:pesantren_ku/services/server/server_cbor.dart';
import 'package:pesantren_ku/utils/config/config.dart';
import 'package:pesantren_ku/pages/atributte/bottom_navigate/page_profile.dart/page_sett.dart';
import 'package:pesantren_ku/utils/localization/localization_constans.dart';
import 'package:pesantren_ku/utils/msg_reader.dart';
import 'package:pesantren_ku/widget/testi.dart';
import 'package:pesantren_ku/widget/toast_custom.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PageProfile extends StatefulWidget {
  const PageProfile({super.key});

  @override
  State<PageProfile> createState() => _PageProfileState();
}

class _PageProfileState extends State<PageProfile>
    with TickerProviderStateMixin {
  static Route<void> _modalBuilder(BuildContext context, Object? arguments) {
    return CupertinoModalPopupRoute<void>(
      builder: (BuildContext context) {
        return CupertinoActionSheet(
          title: Text(
            getTranslated(context, 'keluar'),
            style: const TextStyle(
              wordSpacing: 1,
              fontSize: 17,
            ),
          ),
          message: Text(
            getTranslated(context, 'anda_yakin_ingin_keluar'),
            style: const TextStyle(
              wordSpacing: 1,
              fontSize: 15,
            ),
          ),
          actions: <CupertinoActionSheetAction>[
            CupertinoActionSheetAction(
              child: Text(
                getTranslated(context, 'keluar'),
                style: TextStyle(
                  color: ConfigColor.colorRed,
                ),
              ),
              onPressed: () async {
                final SharedPreferences prefs = await SharedPreferences.getInstance();
                fetchDataCbor(
                  'auth/logout',
                  method: FetchDataMethod.post,
                ).then((Uint8List list) async {
                  final Map<String, dynamic>? value = MsgReader.readReceivedData(list).toJson() as Map<String, dynamic>?;
                  if(value!['status'] == 0){

                    await Config.googleSignIn.signOut();

                    prefs.clear();
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute<void>(builder: (_) => const LoginBody()),
                      ModalRoute.withName('/home'),
                    );
                  } else {
                    showToast(value.containsKey('message') ? value['message'].toString() : (getTranslated(context, 'error_server')));
                  }
                });
              },
            ),
            CupertinoActionSheetAction(
              child: Text(
                getTranslated(context, 'batal'),
                style: TextStyle(
                  color: ConfigColor.colorGreen1,
                ),
              ),
              onPressed: () {
                Navigator.pop(context);
              },
            ),
          ],
        );
      },
    );
  }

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

  @override
  void initState() {
    super.initState();
    _getTheme();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: MediaQuery.of(context).size.width,
        color: Theme.of(context).colorScheme.background,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 20),
          child: ListView(
            physics: const BouncingScrollPhysics(),
            children: <Widget>[
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  SizedBox(
                    height: 100,
                    child: Column(
                      children: <Widget>[
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: <Widget>[
                            Container(
                              margin: const EdgeInsets.only(left: 10, top: 10),
                              height: 65,
                              width: 65,
                              decoration: const BoxDecoration(
                                shape: BoxShape.circle,
                              ),
                              child: Image.asset('assets/images/man.png'),
                            ),
                            Container(
                              margin: const EdgeInsets.only(top: 10),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: <Widget>[
                                  Text(
                                    'User Risky',
                                    style: Theme.of(context)
                                        .textTheme
                                        .displaySmall!
                                        .copyWith(
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                        ),
                                  ),
                                  Text(
                                    'userr55@gmail.com',
                                    style: Theme.of(context)
                                        .textTheme
                                        .displaySmall!
                                        .copyWith(
                                          fontSize: 14,
                                        ),
                                  ),
                                ],
                              ),
                            ),
                            TextButton(
                              style: TextButton.styleFrom(
                                backgroundColor: ConfigColor.colorGreen1,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  PageTransition(
                                    child: const Testi(),
                                    type: PageTransitionType.bottomToTop,
                                  ),
                                );
                              },
                              child: const Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: <Widget>[
                                  Icon(Icons.qr_code),
                                  Text('Show QR'),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          getTranslated(context, 'informasi_akun'),
                          style: TextStyle(
                            letterSpacing: 0.7,
                            fontSize: 16,
                            color: ConfigColor.colorGreen1,
                          ),
                        ),
                        verticalLine(),
                        Text(
                          'Username/Email',
                          style: Theme.of(context)
                              .textTheme
                              .displaySmall!
                              .copyWith(fontSize: 15, letterSpacing: 0.5),
                        ),
                        const SizedBox(height: 7),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 15),
                          child: Text(
                            'userr55@gmail.com',
                            style: Theme.of(context)
                                .textTheme
                                .displaySmall!
                                .copyWith(
                                  letterSpacing: 0.5,
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 25),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          getTranslated(context, 'informasi_pribadi'),
                          style: TextStyle(
                            letterSpacing: 0.7,
                            fontSize: 16,
                            color: ConfigColor.colorGreen1,
                          ),
                        ),
                        verticalLine(),
                        Text(
                          getTranslated(context, 'alamat'),
                          style: Theme.of(context)
                              .textTheme
                              .displaySmall!
                              .copyWith(
                                letterSpacing: 0.5,
                                fontSize: 15,
                              ),
                        ),
                        const SizedBox(height: 7),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 15),
                          child: Text(
                            'Jl. Raya Cipadung No. 9 Blok B18/23 RT.003/RW.001, Bandung',
                            style: Theme.of(context)
                                .textTheme
                                .displaySmall!
                                .copyWith(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                  letterSpacing: 0.5,
                                ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          getTranslated(context, 'nomor_telepon'),
                          style: Theme.of(context)
                              .textTheme
                              .displaySmall!
                              .copyWith(
                                fontSize: 15,
                                letterSpacing: 0.5,
                              ),
                        ),
                        const SizedBox(height: 7),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 15),
                          child: Text(
                            '081234567890',
                            style: Theme.of(context)
                                .textTheme
                                .displaySmall!
                                .copyWith(
                                  fontSize: 15,
                                  letterSpacing: 0.5,
                                  fontWeight: FontWeight.w600,
                                ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          getTranslated(context, 'jenis_kelamin'),
                          style: Theme.of(context)
                              .textTheme
                              .displaySmall!
                              .copyWith(
                                fontSize: 15,
                                letterSpacing: 0.5,
                              ),
                        ),
                        const SizedBox(height: 7),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 15),
                          child: Text(
                            'Laki-laki',
                            style: Theme.of(context)
                                .textTheme
                                .displaySmall!
                                .copyWith(
                                  letterSpacing: 0.5,
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          'NIK',
                          style: Theme.of(context)
                              .textTheme
                              .displaySmall!
                              .copyWith(
                                fontSize: 15,
                                letterSpacing: 0.5,
                              ),
                        ),
                        const SizedBox(height: 7),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 15),
                          child: Text(
                            '1234567890',
                            style: Theme.of(context)
                                .textTheme
                                .displaySmall!
                                .copyWith(
                                  fontSize: 15,
                                  letterSpacing: 0.5,
                                  fontWeight: FontWeight.w600,
                                ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  verticalLine1(),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 1),
                    child: Column(
                      children: <Widget>[
                        Row(
                          children: <Widget>[
                            TextButton(
                              onPressed: () {
                                Navigator.push(
                                    context,
                                    PageTransition<void>(
                                      type: PageTransitionType.rightToLeft,
                                      child: const PageUbahProfil(),
                                    ));
                              },
                              style: TextButton.styleFrom(
                                fixedSize: const Size(150, 40),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceAround,
                                children: <Widget>[
                                  Icon(
                                    Icons.edit,
                                    color: ConfigColor.colorGreen1,
                                  ),
                                  Text(
                                    getTranslated(context, 'edit_profil'),
                                    style: TextStyle(
                                      color: ConfigColor.colorGreen1,
                                      fontSize: 15,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        Row(
                          children: <Widget>[
                            TextButton(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  PageTransition<void>(
                                    child: const PageGantiPass(),
                                    type: PageTransitionType.fade,
                                  ),
                                );
                              },
                              style: TextButton.styleFrom(
                                fixedSize: const Size(200, 40),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                              child: Row(
                                children: <Widget>[
                                  const SizedBox(width: 10),
                                  Icon(
                                    Icons.key,
                                    color: ConfigColor.colorGreen1,
                                  ),
                                  const SizedBox(width: 20),
                                  Text(
                                    getTranslated(context, 'ganti_password'),
                                    style: TextStyle(
                                      color: ConfigColor.colorGreen1,
                                      fontSize: 15,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        Row(
                          children: <Widget>[
                            TextButton(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  PageTransition<void>(
                                    child: const PageTentang(),
                                    type: PageTransitionType.fade,
                                  ),
                                );
                              },
                              style: TextButton.styleFrom(
                                fixedSize: const Size(200, 40),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                              child: Row(
                                children: <Widget>[
                                  const SizedBox(width: 10),
                                  Icon(
                                    Icons.info,
                                    color: ConfigColor.colorGreen1,
                                  ),
                                  const SizedBox(width: 20),
                                  Text(
                                    getTranslated(context, 'tentang_aplikasi'),
                                    style: TextStyle(
                                      color: ConfigColor.colorGreen1,
                                      fontSize: 15,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        Row(
                          children: <Widget>[
                            TextButton(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  PageTransition<void>(
                                    child: const PageSett(),
                                    type: PageTransitionType.fade,
                                  ),
                                );
                              },
                              style: TextButton.styleFrom(
                                fixedSize: const Size(200, 40),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                              child: Row(
                                children: <Widget>[
                                  const SizedBox(width: 10),
                                  Icon(
                                    Icons.settings,
                                    color: ConfigColor.colorGreen1,
                                  ),
                                  const SizedBox(width: 20),
                                  Text(
                                    getTranslated(context, 'pengaturan'),
                                    style: TextStyle(
                                      color: ConfigColor.colorGreen1,
                                      fontSize: 15,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        Row(
                          children: <Widget>[
                            TextButton(
                              onPressed: () {},
                              style: TextButton.styleFrom(
                                fixedSize: const Size(200, 40),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                              child: Row(
                                children: <Widget>[
                                  const SizedBox(width: 10),
                                  Icon(
                                    Icons.delete,
                                    color: ConfigColor.colorGreen1,
                                  ),
                                  const SizedBox(width: 20),
                                  Text(
                                    getTranslated(context, 'hapus_akun'),
                                    style: TextStyle(
                                      color: ConfigColor.colorGreen1,
                                      fontSize: 15,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        Row(
                          children: <Widget>[
                            TextButton(
                              onPressed: () {
                                Navigator.of(context)
                                    .restorablePush(_modalBuilder);
                              },
                              style: TextButton.styleFrom(
                                fixedSize: const Size(200, 40),
                                foregroundColor: ConfigColor.colorGreen1,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                              child: Row(
                                children: <Widget>[
                                  const SizedBox(width: 12),
                                  Icon(
                                    Icons.logout,
                                    color: ConfigColor.colorGreen1,
                                  ),
                                  const SizedBox(width: 20),
                                  Text(
                                    getTranslated(context, 'keluar'),
                                    style: TextStyle(
                                      color: ConfigColor.colorGreen1,
                                      fontSize: 15,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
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

Widget verticalLine1() => Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
      child: Container(
        height: 0.5,
        width: 370,
        decoration: BoxDecoration(
          color: ConfigColor.colorBlack.withOpacity(0.5),
        ),
      ),
    );

Widget verticalLine() => Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Container(
        height: 0.5,
        width: 370,
        decoration: BoxDecoration(
          color: ConfigColor.colorBlack.withOpacity(0.5),
        ),
      ),
    );
