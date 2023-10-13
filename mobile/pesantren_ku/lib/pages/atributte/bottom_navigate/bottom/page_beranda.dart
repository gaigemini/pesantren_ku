// ignore_for_file: sort_child_properties_last, unused_local_variable, unused_field, prefer_const_constructors, unrelated_type_equality_checks

import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:geocoding/geocoding.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:page_transition/page_transition.dart';
import 'package:pesantren_ku/models/app_account_model.dart';
import 'package:pesantren_ku/pages/atributte/lainnya/page_lainnya.dart';
import 'package:pesantren_ku/pages/atributte/page_beranda/page_buletin.dart';
import 'package:pesantren_ku/pages/atributte/page_beranda/page_faq.dart';
import 'package:pesantren_ku/pages/atributte/page_beranda/page_histori.dart';
import 'package:pesantren_ku/pages/atributte/page_beranda/page_kelas.dart';
import 'package:pesantren_ku/pages/atributte/page_beranda/page_laporan.dart';
import 'package:pesantren_ku/pages/atributte/page_beranda/page_notifikasi.dart';
import 'package:pesantren_ku/pages/atributte/page_beranda/page_staff.dart';
import 'package:pesantren_ku/pages/atributte/page_beranda/page_tugas.dart';
import 'package:pesantren_ku/utils/config/config.dart';
import 'package:pesantren_ku/utils/localization/localization_constans.dart';
import 'package:pesantren_ku/utils/logger.dart';
import 'package:pesantren_ku/utils/open_setting_location.dart';
import 'package:pesantren_ku/utils/provider/profile.dart';
import 'package:pesantren_ku/widget/custom_card_buletin.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:geolocator/geolocator.dart' as geo;

class PageBeranda extends StatefulWidget {
  const PageBeranda({super.key});

  @override
  State<PageBeranda> createState() => _PageBerandaState();
}

class _PageBerandaState extends State<PageBeranda> {
  final SpinKitFadingCircle spinkit = SpinKitFadingCircle(
    color: ConfigColor.colorGreen1,
    size: 30.0,
  );

  late bool _isLoading;
  bool isAbsen = false;
  geo.Position? position;

  String alamatAbsen = '';

  void initAbsen() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      isAbsen = prefs.getBool(Config.isAbsenString) ?? false;
      _isLoading = true;
    });
  }

  _processGetLocation() async {
    final geo.Position p = await geo.Geolocator.getCurrentPosition(desiredAccuracy: geo.LocationAccuracy.bestForNavigation);
    try {
      setState(() => position = p );
    } catch (e) {
      Logger('locationpicker error');
      Logger(e.toString());
      position = null;
    }
  }

  _getLocation() async {
    if(await geo.Geolocator.isLocationServiceEnabled() == true) {
      geo.LocationPermission permission = await geo.Geolocator.checkPermission();
      if (permission == geo.LocationPermission.always || permission == geo.LocationPermission.whileInUse) {
        _processGetLocation();
      } else {
        geo.LocationPermission permission = await geo.Geolocator.requestPermission();
        if (permission == geo.LocationPermission.always || permission == geo.LocationPermission.whileInUse) {
          _processGetLocation();
        } else {
          _getLocation();
        }
      }
    } else {
      openLocationSetting();
    }
  }

  @override
  void initState() {
    initAbsen();
    _getLocation();
    super.initState();
  }

  void _showAttendance() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          content: Container(
            height: 400,
            width: 200,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  getTranslated(context, 'kehadiran'),
                  style: GoogleFonts.lato(
                    fontSize: 17,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                const SizedBox(height: 20),
                Center(
                  child: SizedBox(
                    height: 150,
                    width: 150,
                    child: Image.asset('assets/images/immigration.png'),
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  getTranslated(context, !isAbsen ? 'anda_akan_melakukan_absen_masuk_di' : 'anda_akan_melakukan_absen_pulang_di'),
                  style: GoogleFonts.lato(
                    wordSpacing: 1,
                    letterSpacing: 1,
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                const SizedBox(height: 15),
                Text(
                  alamatAbsen,
                  style: GoogleFonts.lato(
                    height: 1.5,
                    wordSpacing: 1,
                    letterSpacing: 1,
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                const SizedBox(height: 10),
                Padding(
                  padding: const EdgeInsets.only(left: 98),
                  child: Row(
                    children: <Widget>[
                      TextButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        child: const Text('CANCEL'),
                        style: TextButton.styleFrom(
                          foregroundColor: ConfigColor.colorRed,
                        ),
                      ),
                      TextButton(
                        onPressed: () async {
                          final SharedPreferences prefs = await SharedPreferences.getInstance();
                          prefs.setBool(Config.isAbsenString, !isAbsen);
                          setState(() => isAbsen = !isAbsen );
                          // if(mounted) Navigator.pop(context);

                          _showAbsenFinish();
                        },
                        child: const Text('OK'),
                        style: TextButton.styleFrom(
                          foregroundColor: ConfigColor.colorGreen,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showWait() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          content: Padding(
            padding: const EdgeInsets.fromLTRB(15, 0, 15, 0),
            child: SizedBox(
              height: 30,
              width: 60,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: <Widget>[
                  Row(
                    children: <Widget>[
                      spinkit,
                      const SizedBox(width: 10),
                      SizedBox(
                        height: 20,
                        width: 100,
                        child: Text(
                          getTranslated(context, 'tunggu_sebentar'),
                          style: GoogleFonts.lato(
                            wordSpacing: 1,
                            fontSize: 15,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
    Future.delayed(const Duration(milliseconds: 500), () {
      Navigator.of(context).pop();
      // _showAttendance();
      if (!_isLoading) {
        _showWait();
        setState(() {
          _isLoading = true;
        });
      } else {
        _showAttendance();
        setState(() {
          _isLoading = false;
        });
      }
    });
  }

  void _showAbsenFinish() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          content: Container(
            height: 320,
            width: 200,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  getTranslated(context, 'berhasil'),
                  style: GoogleFonts.lato(
                    fontSize: 17,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                const SizedBox(height: 20),
                Center(
                  child: SizedBox(
                    height: 140,
                    width: 140,
                    child: Image.asset('assets/images/immigration.png'),
                  ),
                ),
                const SizedBox(height: 13),
                Text(
                  getTranslated(
                    context,
                    'data_telah_berhasil_disimpan_pada_pukul',
                  ),
                  style: GoogleFonts.lato(
                    wordSpacing: 1,
                    letterSpacing: 1,
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                const SizedBox(height: 13),
                Text(
                  DateFormat.yMEd(getTranslated(context, 'locale')).add_Hm().format(DateTime.now()),
                  style: GoogleFonts.lato(
                    wordSpacing: 1,
                    letterSpacing: 1,
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                const SizedBox(height: 15),
                Padding(
                  padding: const EdgeInsets.only(left: 120),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: <Widget>[
                      TextButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        child: const Text('OK'),
                        style: TextButton.styleFrom(
                          foregroundColor: ConfigColor.colorGreen,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final AppAccountModel? appAccountModel = context.watch<LoginProvider>().getAppAccountModel;
    return LayoutBuilder(
        builder: (BuildContext context, BoxConstraints constraints) {
      return Scaffold(
        backgroundColor: Theme.of(context).colorScheme.background,
        appBar: AppBar(
          backgroundColor: ConfigColor.colorGreen1,
          automaticallyImplyLeading: false,
          elevation: 0,
          title: Text(
            'Darul Ilmi Murni',
            style: GoogleFonts.lato(
              wordSpacing: 2,
              fontSize: 20,
              color: ConfigColor.colorWhite,
              fontWeight: FontWeight.bold,
            ),
          ),
          actions: <Widget>[
            IconButton(
              padding: const EdgeInsets.only(right: 15),
              onPressed: () {
                Navigator.push(
                  context,
                  PageTransition<void>(
                    child: const PageNotifikasi(),
                    type: PageTransitionType.rightToLeft,
                  ),
                );
              },
              icon: Icon(
                Icons.notifications,
                size: 30,
                color: ConfigColor.colorWhite,
              ),
            ),
          ],
          leading: Padding(
            padding: const EdgeInsets.only(left: 18),
            child: SizedBox(
              height: 40,
              width: 40,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(25),
                child: Image.asset(
                  'assets/images/pesantren_remove.png',
                ),
              ),
            ),
          ),
        ),
        body: ListView(
          children: <Widget>[
            Container(
              height: 230,
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 25),
              margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
              width: MediaQuery.of(context).size.width,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(2),
                color: ConfigColor.colorMenu.withOpacity(0.1),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    getTranslated(
                      context,
                      'yayasan_pendidikan_islam_haji_masri',
                    ),
                    style: GoogleFonts.lato(
                      wordSpacing: 1,
                      fontSize: 16,
                      color: ConfigColor.colorGreen1,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: <Widget>[
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Text(
                              DateFormat.yMEd(getTranslated(context, 'locale')).add_Hm().format(DateTime.now()),
                              style: GoogleFonts.lato(
                                wordSpacing: 2,
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 15),
                            Text(
                              'Hi, ${appAccountModel != null ? appAccountModel.email : ''}!',
                              style: GoogleFonts.lato(
                                wordSpacing: 2,
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 10),
                            Text(
                              isAbsen
                                  ? getTranslated(
                                      context, 'silakan_lakukan_absen_keluar')
                                  : getTranslated(
                                      context, 'silahkan_lakukan_absen_masuk'),
                              style: GoogleFonts.lato(
                                wordSpacing: 2,
                                fontSize: 10,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                            const SizedBox(height: 10),
                            TextButton(
                              onPressed: () {
                                if(position!=null){
                                  placemarkFromCoordinates(position!.latitude, position!.longitude, localeIdentifier: 'en').then((value) async {
                                    setState(() {
                                      alamatAbsen = '${value[0].name}, ${value[0].street}, ${value[0].locality}, ${value[0].subAdministrativeArea}, ${value[0].administrativeArea} ${value[0].postalCode}';
                                    });
                                  });
                                } else {
                                  _getLocation();
                                }

                                setState(() {
                                  _isLoading = true;
                                });
                                _showWait();

                              },
                              style: TextButton.styleFrom(
                                backgroundColor: ConfigColor.colorGreen1,
                              ),
                              child: Text(
                                isAbsen
                                    ? getTranslated(context, 'absen_keluar')
                                    : getTranslated(context, 'absen_masuk'),
                                style: TextStyle(
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      if (constraints.maxWidth > 300)
                        Column(
                          children: <Widget>[
                            const SizedBox(height: 10),
                            SizedBox(
                              height: 140,
                              width: 170,
                              child: Image.asset(
                                isAbsen
                                    ? 'assets/images/delivery-man.png'
                                    : 'assets/images/working.png',
                              ),
                            ),
                          ],
                        ),
                    ],
                  ),
                ],
              ),
            ),
            Column(
              children: <Widget>[
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: <Widget>[
                          InkWell(
                            onTap: () {
                              Navigator.push(
                                context,
                                PageTransition<void>(
                                  child: const PageTugas(),
                                  type: PageTransitionType.fade,
                                ),
                              );
                            },
                            child: Column(
                              children: <Widget>[
                                Image.asset(
                                  'assets/images/absentism.png',
                                  width: 45,
                                  height: 45,
                                ),
                                const SizedBox(height: 5),
                                Text(
                                  getTranslated(context, 'tugas'),
                                  style: GoogleFonts.poppins(
                                    wordSpacing: 2,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          InkWell(
                            onTap: () {
                              Navigator.push(
                                context,
                                PageTransition<void>(
                                  child: const PageLaporan(),
                                  type: PageTransitionType.fade,
                                ),
                              );
                            },
                            child: Column(
                              children: <Widget>[
                                Image.asset(
                                  'assets/images/health-check.png',
                                  width: 45,
                                  height: 45,
                                ),
                                const SizedBox(height: 5),
                                Text(
                                  getTranslated(context, 'laporan'),
                                  style: GoogleFonts.poppins(
                                    wordSpacing: 2,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          InkWell(
                            onTap: () {
                              Navigator.push(
                                context,
                                PageTransition<void>(
                                  child: const PageStaff(),
                                  type: PageTransitionType.fade,
                                ),
                              );
                            },
                            child: Column(
                              children: <Widget>[
                                Image.asset(
                                  'assets/images/people.png',
                                  width: 45,
                                  height: 45,
                                ),
                                const SizedBox(height: 5),
                                Text(
                                  getTranslated(context, 'staff'),
                                  style: GoogleFonts.poppins(
                                    wordSpacing: 2,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          InkWell(
                            onTap: () {
                              Navigator.push(
                                context,
                                PageTransition<void>(
                                  child: const PageBuletin(),
                                  type: PageTransitionType.fade,
                                ),
                              );
                            },
                            child: Column(
                              children: <Widget>[
                                Image.asset(
                                  'assets/images/checklist.png',
                                  width: 45,
                                  height: 45,
                                ),
                                const SizedBox(height: 5),
                                Text(
                                  'Buletin',
                                  style: GoogleFonts.poppins(
                                    wordSpacing: 2,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: <Widget>[
                          InkWell(
                            onTap: () {
                              Navigator.push(
                                context,
                                PageTransition<void>(
                                  child: const PageHistori(),
                                  type: PageTransitionType.fade,
                                ),
                              );
                            },
                            child: Column(
                              children: <Widget>[
                                Image.asset(
                                  'assets/images/history.png',
                                  width: 45,
                                  height: 45,
                                ),
                                const SizedBox(height: 5),
                                Text(
                                  getTranslated(context, 'histori'),
                                  style: GoogleFonts.poppins(
                                    wordSpacing: 2,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          InkWell(
                            onTap: () {
                              Navigator.push(
                                  context,
                                  PageTransition<void>(
                                    child: const PageFaq(),
                                    type: PageTransitionType.fade,
                                  ));
                            },
                            child: Column(
                              children: <Widget>[
                                Image.asset(
                                  'assets/images/question.png',
                                  width: 45,
                                  height: 45,
                                ),
                                const SizedBox(height: 5),
                                Text(
                                  getTranslated(context, 'tanya_jawab'),
                                  style: GoogleFonts.poppins(
                                    wordSpacing: 2,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          InkWell(
                            onTap: () {
                              Navigator.push(
                                context,
                                PageTransition<void>(
                                  child: const PageKelas(),
                                  type: PageTransitionType.rightToLeft,
                                ),
                              );
                            },
                            child: Column(
                              children: <Widget>[
                                Image.asset(
                                  'assets/images/blackboard.png',
                                  width: 45,
                                  height: 45,
                                ),
                                const SizedBox(height: 5),
                                Text(
                                  getTranslated(context, 'kelas'),
                                  style: GoogleFonts.poppins(
                                    wordSpacing: 2,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Column(
                            children: <Widget>[
                              CircleAvatar(
                                radius: 23,
                                backgroundColor:
                                    ConfigColor.colorMenu.withOpacity(0.2),
                                child: IconButton(
                                  splashColor: Colors.transparent,
                                  onPressed: () {
                                    Navigator.push(
                                        context,
                                        PageTransition<void>(
                                          child: const PageLainnya(),
                                          type: PageTransitionType.rightToLeft,
                                        ));
                                  },
                                  icon: Icon(Icons.more_horiz_outlined),
                                ),
                              ),
                              const SizedBox(height: 5),
                              Text(
                                getTranslated(context, 'lainnya'),
                                style: GoogleFonts.poppins(
                                  wordSpacing: 2,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 30),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: <Widget>[
                      Text(
                        getTranslated(context, 'tugas_anda'),
                        style: GoogleFonts.lato(
                          wordSpacing: 2,
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      InkWell(
                        onTap: () {
                          Navigator.push(
                            context,
                            PageTransition<void>(
                              child: const PageTugas(),
                              type: PageTransitionType.rightToLeft,
                            ),
                          );
                        },
                        child: Text(
                          getTranslated(context, 'tampilkan_semua'),
                          style: GoogleFonts.lato(
                            wordSpacing: 2,
                            fontSize: 13,
                            color: ConfigColor.colorGreen1,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 30),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: <Widget>[
                      Text(
                        'Buletin',
                        style: GoogleFonts.lato(
                          wordSpacing: 2,
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      InkWell(
                        onTap: () {
                          Navigator.push(
                            context,
                            PageTransition<void>(
                              child: const PageBuletin(),
                              type: PageTransitionType.rightToLeft,
                            ),
                          );
                        },
                        child: Text(
                          getTranslated(context, 'tampilkan_semua'),
                          style: GoogleFonts.lato(
                            wordSpacing: 2,
                            fontSize: 13,
                            color: ConfigColor.colorGreen1,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  child: SingleChildScrollView(
                    physics: BouncingScrollPhysics(),
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: <Widget>[
                        CartMainPage(
                          imageUrl: 'assets/images/buletin.jpeg',
                          des: 'Kegiatan Jumat Berkah',
                          price: '14 Oktober 2023',
                          onPressed: () {},
                        ),
                        const SizedBox(width: 10),
                        CartMainPage(
                          imageUrl: 'assets/images/buletin.jpeg',
                          des: 'Kegiatan Jumat Berkah',
                          price: '14 Oktober 2023',
                          onPressed: () {},
                        ),
                        const SizedBox(width: 10),
                        CartMainPage(
                          imageUrl: 'assets/images/buletin.jpeg',
                          des: 'Kegiatan Jumat Berkah',
                          price: '14 Oktober 2023',
                          onPressed: () {},
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      );
    });
  }
}

// class Loading extends StatelessWidget {
//   const Loading({
//     super.key,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.fromLTRB(10, 0, 10, 0),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: <Widget>[
//           Row(
//             children: <Widget>[
//               Container(
//                 height: 10,
//                 width: 50,
//                 decoration: BoxDecoration(
//                   color: Colors.white.withOpacity(0.3),
//                   borderRadius: BorderRadius.circular(5),
//                 ),
//               ),
//               const SizedBox(width: 5),
//               Container(
//                 height: 10,
//                 width: 50,
//                 decoration: BoxDecoration(
//                   color: Colors.white.withOpacity(0.3),
//                   borderRadius: BorderRadius.circular(5),
//                 ),
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }
