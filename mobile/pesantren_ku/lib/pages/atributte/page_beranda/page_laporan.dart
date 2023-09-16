import 'package:flutter/material.dart';
import 'package:page_transition/page_transition.dart';
import 'package:pesantren_ku/pages/atributte/page_beranda/tambah_laporan/page_tambah_laporan.dart';
import 'package:pesantren_ku/utils/config/config.dart';
import 'package:pesantren_ku/utils/localization/localization_constans.dart';
import 'package:pesantren_ku/widget/custom_back_button.dart';

class PageLaporan extends StatefulWidget {
  const PageLaporan({super.key});

  @override
  State<PageLaporan> createState() => _PageLaporanState();
}

class _PageLaporanState extends State<PageLaporan>
    with TickerProviderStateMixin {
  late TabController _tabController;

  void _handleTabSelection() {
    setState(() {});
  }

  @override
  void initState() {
    _tabController = TabController(length: 2, vsync: this);
    _tabController.addListener(_handleTabSelection);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: Theme.of(context).colorScheme.background,
        appBar: AppBar(
          backgroundColor: ConfigColor.colorGreen1,
          elevation: 0.5,
          shadowColor: ConfigColor.colorMenu,
          leading: const ButtonBack(),
          title: Text(
            getTranslated(context, 'laporan'),
            style: TextStyle(
              color: ConfigColor.colorWhite,
            ),
          ),
          bottom: TabBar(
            overlayColor: MaterialStateProperty.all<Color>(Colors.transparent),
            labelColor: ConfigColor.colorWhite,
            labelStyle: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
            indicatorColor: Colors.transparent,
            indicatorSize: TabBarIndicatorSize.tab,
            controller: _tabController,
            unselectedLabelStyle: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
            tabs: <Widget>[
              Tab(
                text: getTranslated(context, 'laporan_anda'),
              ),
              Tab(
                text: getTranslated(context, 'laporan_staff'),
              ),
            ],
          ),
        ),
        body: TabBarView(
          controller: _tabController,
          children: <Widget>[
            ListView(
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
              physics: const BouncingScrollPhysics(),
              children: <Widget>[
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    TextButton(
                      style: TextButton.styleFrom(
                        foregroundColor: ConfigColor.colorWhite,
                        minimumSize: const Size(100, 50),
                        backgroundColor: ConfigColor.colorGreen1,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      onPressed: () {
                        Navigator.push(
                          context,
                          PageTransition<void>(
                            child: const PageTambahLaporan(),
                            type: PageTransitionType.fade,
                          ),
                        );
                      },
                      child: Row(
                        children: <Widget>[
                          const Icon(Icons.add),
                          Text(getTranslated(context, 'tambah_laporan')),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
            Center(
              child: Text(getTranslated(context, 'belum_ada_laporan_staff')),
            ),
          ],
        ),
      ),
    );
  }
}
