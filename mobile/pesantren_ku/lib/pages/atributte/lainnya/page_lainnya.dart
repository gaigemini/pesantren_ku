import 'package:flutter/material.dart';
import 'package:page_transition/page_transition.dart';
import 'package:pesantren_ku/pages/atributte/lainnya/custom/custom_icon.dart';
import 'package:pesantren_ku/pages/atributte/lainnya/isi_page_lainnya/page_biaya.dart';
import 'package:pesantren_ku/pages/atributte/lainnya/isi_page_lainnya/page_doa.dart';
import 'package:pesantren_ku/pages/atributte/lainnya/isi_page_lainnya/page_info_sholat.dart';
import 'package:pesantren_ku/pages/atributte/lainnya/isi_page_lainnya/page_market.dart';
import 'package:pesantren_ku/pages/atributte/lainnya/isi_page_lainnya/page_penilaian_dan_hasil.dart';
import 'package:pesantren_ku/pages/atributte/page_beranda/page_buletin.dart';
import 'package:pesantren_ku/pages/atributte/page_beranda/page_faq.dart';
import 'package:pesantren_ku/pages/atributte/page_beranda/page_histori.dart';
import 'package:pesantren_ku/pages/atributte/page_beranda/page_kelas.dart';
import 'package:pesantren_ku/pages/atributte/page_beranda/page_laporan.dart';
import 'package:pesantren_ku/pages/atributte/page_beranda/page_staff.dart';
import 'package:pesantren_ku/pages/atributte/page_beranda/page_tugas.dart';
import 'package:pesantren_ku/utils/config/config.dart';
import 'package:pesantren_ku/utils/localization/localization_constans.dart';
import 'package:pesantren_ku/widget/custom_back_button.dart';

class PageLainnya extends StatefulWidget {
  const PageLainnya({super.key});

  @override
  State<PageLainnya> createState() => _PageLainnyaState();
}

class _PageLainnyaState extends State<PageLainnya> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      appBar: AppBar(
        title: Text(
          getTranslated(context, 'semua_kategori'),
          style: Theme.of(context).textTheme.titleLarge!.copyWith(
                color: ConfigColor.colorWhite,
              ),
        ),
        leading: const ButtonBack(),
        backgroundColor: ConfigColor.colorGreen1,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(vertical: 25),
        children: <Widget>[
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: <Widget>[
              CustomIcon(
                title: 'tugas',
                image: 'assets/images/absentism.png',
                onTap: () {
                  Navigator.push(
                    context,
                    PageTransition<void>(
                      child: const PageTugas(),
                      type: PageTransitionType.fade,
                    ),
                  );
                },
              ),
              CustomIcon(
                title: 'laporan',
                image: 'assets/images/health-check.png',
                onTap: () {
                  Navigator.push(
                    context,
                    PageTransition<void>(
                      child: const PageLaporan(),
                      type: PageTransitionType.fade,
                    ),
                  );
                },
              ),
              CustomIcon(
                title: 'staff',
                image: 'assets/images/people.png',
                onTap: () {
                  Navigator.push(
                    context,
                    PageTransition<void>(
                      child: const PageStaff(),
                      type: PageTransitionType.fade,
                    ),
                  );
                },
              ),
              CustomIcon(
                title: 'Buletin',
                image: 'assets/images/checklist.png',
                onTap: () {
                  Navigator.push(
                    context,
                    PageTransition<void>(
                      child: const PageBuletin(),
                      type: PageTransitionType.fade,
                    ),
                  );
                },
              ),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: <Widget>[
              CustomIcon(
                title: 'histori',
                image: 'assets/images/history.png',
                onTap: () {
                  Navigator.push(
                    context,
                    PageTransition<void>(
                      child: const PageHistori(),
                      type: PageTransitionType.fade,
                    ),
                  );
                },
              ),
              CustomIcon(
                title: 'FAQ',
                image: 'assets/images/question.png',
                onTap: () {
                  Navigator.push(
                    context,
                    PageTransition<void>(
                      child: const PageFaq(),
                      type: PageTransitionType.fade,
                    ),
                  );
                },
              ),
              CustomIcon(
                title: 'kelas',
                image: 'assets/images/blackboard.png',
                onTap: () {
                  Navigator.push(
                    context,
                    PageTransition<void>(
                      child: const PageKelas(),
                      type: PageTransitionType.rightToLeft,
                    ),
                  );
                },
              ),
              CustomIcon(
                title: getTranslated(context, 'Belanja'),
                image: 'assets/images/retail.png',
                onTap: () {
                  Navigator.push(
                    context,
                    PageTransition<void>(
                      child: const PageMarket(),
                      type: PageTransitionType.fade,
                    ),
                  );
                },
              ),
            ],
          ),
          Container(
            height: 10,
            width: MediaQuery.of(context).size.width,
            color: ConfigColor.colorMenu.withOpacity(0.2),
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: <Widget>[
              CustomIcon(
                title: 'Sholat',
                image: 'assets/images/pray.png',
                onTap: () {
                  Navigator.push(
                    context,
                    PageTransition<void>(
                      child: const PageInfoSholat(),
                      type: PageTransitionType.fade,
                    ),
                  );
                },
              ),
              CustomIcon(
                title: getTranslated(context, 'doa'),
                image: 'assets/images/prayer.png',
                onTap: () {
                  Navigator.push(
                    context,
                    PageTransition<void>(
                      child: const PageDoa(),
                      type: PageTransitionType.fade,
                    ),
                  );
                },
              ),
              CustomIcon(
                title: 'Seminar',
                image: 'assets/images/online-class.png',
                onTap: () {
                  Navigator.push(
                    context,
                    PageTransition<void>(
                      child: const PageDoa(),
                      type: PageTransitionType.fade,
                    ),
                  );
                },
              ),
              CustomIcon(
                title: getTranslated(context, 'hasil_laporan'),
                image: 'assets/images/document.png',
                onTap: () {
                  Navigator.push(
                    context,
                    PageTransition<void>(
                      child: const PagePenilaianHasil(),
                      type: PageTransitionType.fade,
                    ),
                  );
                },
              ),
            ],
          ),
          Row(
            children: <Widget>[
              SizedBox(width: MediaQuery.of(context).size.width / 20),
              CustomIcon(
                title: getTranslated(context, 'pembayaran'),
                image: 'assets/images/transaction-history.png',
                onTap: () {
                  Navigator.push(
                    context,
                    PageTransition<void>(
                      child: const PageBiaya(),
                      type: PageTransitionType.fade,
                    ),
                  );
                },
              ),
            ],
          ),
          Container(
            height: 10,
            width: MediaQuery.of(context).size.width,
            color: ConfigColor.colorMenu.withOpacity(0.2),
          ),
        ],
      ),
    );
  }
}
