// ignore_for_file: unused_field

import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:page_transition/page_transition.dart';
import 'package:pesantren_ku/pages/atributte/page_beranda/detail_buletin/page_detail_buletin.dart';
import 'package:pesantren_ku/utils/config/config.dart';
import 'package:pesantren_ku/widget/custom_back_button.dart';

class PageBuletin extends StatefulWidget {
  const PageBuletin({super.key});

  @override
  State<PageBuletin> createState() => _PageBuletinState();
}

class _PageBuletinState extends State<PageBuletin> {
  final SpinKitFadingCircle _spinkit = SpinKitFadingCircle(
    color: ConfigColor.colorGreen1,
    size: 50.0,
  );
  late bool _isLoading;

  @override
  void initState() {
    _isLoading = true;
    Future.delayed(const Duration(milliseconds: 500), () {
      setState(() {
        _isLoading = false;
      });
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      appBar: AppBar(
        backgroundColor: ConfigColor.colorGreen1,
        elevation: 0.5,
        shadowColor: ConfigColor.colorMenu,
        leading: const ButtonBack(),
        title: Text(
          'Buletin',
          style: TextStyle(
            color: ConfigColor.colorWhite,
          ),
        ),
      ),
      body: Center(
        child: _isLoading
            ? _spinkit
            : ListView(
                padding: const EdgeInsets.all(15),
                children: <Widget>[
                  InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        PageTransition<void>(
                          child: CustomButletin(
                            title: 'Penerimaan Santri Baru 2022 - 2023',
                            desTitle: 'Diorganisir Oleh DMI',
                            dateMonth: 'Sept',
                            dateTgl: '1',
                            dateDay: 'Senin',
                            time1: '10.00',
                            dateYear: '21 September',
                            time2: '09.00',
                            onTapSimpan: () {},
                            image: 'assets/images/bule2.jpeg',
                            desk:
                                'Penerimaan santri baru akan dilaksanakan pada tanggal 1 September 2022 sampai dengan 30 September 2022. Pendaftaran dapat dilakukan secara online maupun offline.',
                          ),
                          type: PageTransitionType.fade,
                        ),
                      );
                    },
                    child: Container(
                      padding: const EdgeInsets.all(15),
                      width: MediaQuery.of(context).size.width,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(6),
                        color: Colors.grey.withOpacity(0.1),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Row(
                            children: <Widget>[
                              Row(
                                children: <Widget>[
                                  Container(
                                    height: 45,
                                    width: 45,
                                    decoration: const BoxDecoration(
                                      shape: BoxShape.circle,
                                    ),
                                    child: Image.asset(
                                      'assets/images/icon_remove.png',
                                    ),
                                  ),
                                  const SizedBox(width: 15),
                                  const Text(
                                    'Yayasan DMI',
                                    style: TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                              const Spacer(),
                              const Text(
                                '1 September 2022',
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w200,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          Text(
                            'Penerimaan Santri Baru 2022 - 2023',
                            style: GoogleFonts.poppins(
                              letterSpacing: 0.5,
                              fontSize: 18,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            'Penerimaan santri baru akan dilaksanakan pada tanggal 1 September 2022 sampai dengan 30 September 2022. Pendaftaran dapat dilakukan secara online maupun offline.',
                            style: GoogleFonts.lato(
                              height: 1.4,
                              fontSize: 13,
                              wordSpacing: 1,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(height: 15),
                          Container(
                            height: 170,
                            width: MediaQuery.of(context).size.width,
                            decoration: const BoxDecoration(
                              image: DecorationImage(
                                fit: BoxFit.fill,
                                image: AssetImage(
                                  'assets/images/bule2.jpeg',
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 30),
                  InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        PageTransition<void>(
                          child: CustomButletin(
                            title: 'Upacara HUT RI Ke-78',
                            desTitle: 'Diorganisir Oleh DMI',
                            dateMonth: 'Agust',
                            dateTgl: '17',
                            dateDay: 'Selasa',
                            time1: '10.00',
                            dateYear: '17 Agustus',
                            time2: '09.00',
                            onTapSimpan: () {},
                            image: 'assets/images/bule1.jpeg',
                            desk:
                                'Upacara HUT RI Ke-78 akan diadakan pada tanggal 17 Agustus 2023 yang diikuti oleh seluruh santri dan santriwati.',
                          ),
                          type: PageTransitionType.fade,
                        ),
                      );
                    },
                    child: Container(
                      padding: const EdgeInsets.all(15),
                      width: MediaQuery.of(context).size.width,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(6),
                        color: Colors.grey.withOpacity(0.1),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Row(
                            children: <Widget>[
                              Row(
                                children: <Widget>[
                                  Container(
                                    height: 45,
                                    width: 45,
                                    decoration: const BoxDecoration(
                                      shape: BoxShape.circle,
                                    ),
                                    child: Image.asset(
                                      'assets/images/icon_remove.png',
                                    ),
                                  ),
                                  const SizedBox(width: 15),
                                  const Text(
                                    'Yayasan DMI',
                                    style: TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                              const Spacer(),
                              const Text(
                                '17 Agustus 2023',
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w200,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          Text(
                            'Upacara HUT RI Ke-78',
                            style: GoogleFonts.poppins(
                              letterSpacing: 0.5,
                              fontSize: 18,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            'Upacara HUT RI Ke-78 akan diadakan pada tanggal 17 Agustus 2023 yang diikuti oleh seluruh santri dan santriwati.',
                            style: GoogleFonts.lato(
                              height: 1.4,
                              fontSize: 13,
                              wordSpacing: 1,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(height: 15),
                          Container(
                            height: 170,
                            width: MediaQuery.of(context).size.width,
                            decoration: const BoxDecoration(
                              image: DecorationImage(
                                fit: BoxFit.fill,
                                image: AssetImage(
                                  'assets/images/bule1.jpeg',
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 30),
                  InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        PageTransition<void>(
                          child: CustomButletin(
                            title: 'Kelas Parenting',
                            desTitle: 'Diorganisir Oleh DMI',
                            dateMonth: 'Mei',
                            dateTgl: '23',
                            dateDay: 'Senin',
                            time1: '10.00',
                            dateYear: '23 Mei',
                            time2: '09.00',
                            onTapSimpan: () {},
                            image: 'assets/images/bule3.jpeg',
                            desk:
                                'Yayasan Darul Ilmi akan mengadakan kelas Parenting dengan tema MENDIDIK ANAK DI ERA DIGITAL',
                          ),
                          type: PageTransitionType.fade,
                        ),
                      );
                    },
                    child: Container(
                      padding: const EdgeInsets.all(15),
                      width: MediaQuery.of(context).size.width,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(6),
                        color: Colors.grey.withOpacity(0.1),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Row(
                            children: <Widget>[
                              Row(
                                children: <Widget>[
                                  Container(
                                    height: 45,
                                    width: 45,
                                    decoration: const BoxDecoration(
                                      shape: BoxShape.circle,
                                    ),
                                    child: Image.asset(
                                      'assets/images/icon_remove.png',
                                    ),
                                  ),
                                  const SizedBox(width: 15),
                                  const Text(
                                    'Yayasan DMI',
                                    style: TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                              const Spacer(),
                              const Text(
                                '23 Mei 2023',
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w200,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          Text(
                            'Kelas Parenting',
                            style: GoogleFonts.poppins(
                              letterSpacing: 0.5,
                              fontSize: 18,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            'Yayasan Darul Ilmi akan mengadakan kelas Parenting dengan tema MENDIDIK ANAK DI ERA DIGITAL',
                            style: GoogleFonts.lato(
                              height: 1.4,
                              fontSize: 13,
                              wordSpacing: 1,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(height: 15),
                          Container(
                            height: 170,
                            width: MediaQuery.of(context).size.width,
                            decoration: const BoxDecoration(
                              image: DecorationImage(
                                fit: BoxFit.fill,
                                image: AssetImage(
                                  'assets/images/bule3.jpeg',
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}
