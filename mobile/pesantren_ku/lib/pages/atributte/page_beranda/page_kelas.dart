// ignore_for_file: sort_child_properties_last, unused_field, prefer_final_fields

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:page_transition/page_transition.dart';
import 'package:pesantren_ku/pages/atributte/page_beranda/kelas/tampilkan_semua/page_semu_tugas.dart';
import 'package:pesantren_ku/pages/atributte/page_beranda/page_view_kelas/page_mentor_detail.dart';
import 'package:pesantren_ku/pages/atributte/page_beranda/page_view_kelas/page_view_mentor.dart';
import 'package:pesantren_ku/pages/atributte/page_beranda/kelas/tabbar_kelas/page_tugas_individu.dart';
import 'package:pesantren_ku/pages/atributte/page_beranda/kelas/tabbar_kelas/page_update.dart';
import 'package:pesantren_ku/utils/config/config.dart';
import 'package:pesantren_ku/utils/localization/localization_constans.dart';
import 'package:pesantren_ku/widget/custom_back_button.dart';
import 'package:pesantren_ku/widget/page_custom_class.dart';

class PageKelas extends StatefulWidget {
  const PageKelas({super.key});

  @override
  State<PageKelas> createState() => _PageKelasState();
}

class _PageKelasState extends State<PageKelas> with TickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    _tabController = TabController(length: 2, vsync: this);
    _tabController.addListener(_handleTabSelection);
    super.initState();
  }

  void _handleTabSelection() {
    setState(() {});
  }

  List<Widget> _screen = <Widget>[
    const Button1(),
    const Button2(),
    const Button3(),
    const Button4(),
    const Button5(),
    const Button6(),
  ];
  int _selectedIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      appBar: AppBar(
        leading: const ButtonBack(),
        automaticallyImplyLeading: false,
        elevation: 0,
        backgroundColor: ConfigColor.colorGreen1,
        actions: <Widget>[
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: SizedBox(
              width: 45,
              height: 20,
              child: CircleAvatar(
                backgroundColor: ConfigColor.colorWhite.withOpacity(0.2),
                child: IconButton(
                  splashColor: Colors.transparent,
                  onPressed: () {},
                  icon: Icon(
                    Icons.more_vert_outlined,
                    color: ConfigColor.colorWhite,
                    size: 28,
                  ),
                ),
              ),
            ),
          ),
        ],
        title: Text(
          'Hi, Rizky Usmar!',
          style: TextStyle(
            fontSize: 18,
            letterSpacing: 0.5,
            color: ConfigColor.colorWhite,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: ListView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsetsDirectional.symmetric(
          horizontal: 20,
          vertical: 20,
        ),
        children: <Widget>[
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              const Text(
                'Mentors',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    PageTransition<void>(
                      child: const PageViewMentor(),
                      type: PageTransitionType.fade,
                    ),
                  );
                },
                child: Text(
                  'View all',
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: ConfigColor.colorGreen1,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 15),
          SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            scrollDirection: Axis.horizontal,
            child: Row(
              children: <Widget>[
                InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      PageTransition<void>(
                        child: const PageMentorDetail(),
                        type: PageTransitionType.fade,
                      ),
                    );
                  },
                  child: Container(
                    height: 180,
                    margin: const EdgeInsets.only(bottom: 15),
                    width: 150,
                    decoration: BoxDecoration(
                      boxShadow: <BoxShadow>[
                        BoxShadow(
                          color: ConfigColor.colorGray.withOpacity(0.3),
                          blurRadius: 10,
                          offset: const Offset(-3, 5),
                        ),
                      ],
                      borderRadius: BorderRadius.circular(10),
                      color: Theme.of(context).brightness == Brightness.light
                          ? Colors.white
                          : Colors.black.withOpacity(0.5),
                    ),
                    child: Column(
                      children: <Widget>[
                        Center(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: <Widget>[
                              const SizedBox(height: 15),
                              SizedBox(
                                height: 60,
                                width: 60,
                                child: Image.asset(
                                  'assets/images/man.png',
                                  fit: BoxFit.fill,
                                ),
                              ),
                              const SizedBox(height: 10),
                              const Text(
                                'Anton Suharto',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 5),
                              const Text(
                                'Creative Director',
                                style: TextStyle(
                                  fontSize: 13,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const Divider(),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 10),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: <Widget>[
                              CircleAvatar(
                                backgroundColor: ConfigColor.colorGreen,
                                radius: 3,
                              ),
                              const Text(
                                '2 New Courses',
                                style: TextStyle(
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 15),
                InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      PageTransition<void>(
                        child: const PageMentorDetail(),
                        type: PageTransitionType.fade,
                      ),
                    );
                  },
                  child: Container(
                    height: 180,
                    width: 150,
                    margin: const EdgeInsets.only(bottom: 15),
                    decoration: BoxDecoration(
                      boxShadow: <BoxShadow>[
                        BoxShadow(
                          color: ConfigColor.colorGray.withOpacity(0.3),
                          blurRadius: 10,
                          offset: const Offset(-3, 5),
                        ),
                      ],
                      borderRadius: BorderRadius.circular(10),
                      color: Theme.of(context).brightness == Brightness.light
                          ? Colors.white
                          : Colors.black.withOpacity(0.5),
                    ),
                    child: Column(
                      children: <Widget>[
                        Center(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: <Widget>[
                              const SizedBox(height: 15),
                              SizedBox(
                                height: 60,
                                width: 60,
                                child: Image.asset(
                                  'assets/images/man.png',
                                  fit: BoxFit.fill,
                                ),
                              ),
                              const SizedBox(height: 10),
                              const Text(
                                'Anton Suharto',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 5),
                              const Text(
                                'Creative Director',
                                style: TextStyle(
                                  fontSize: 13,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const Divider(),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 10),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: <Widget>[
                              CircleAvatar(
                                backgroundColor: ConfigColor.colorGreen,
                                radius: 3,
                              ),
                              const Text(
                                '2 New Courses',
                                style: TextStyle(
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 15),
                Container(
                  height: 180,
                  width: 150,
                  margin: const EdgeInsets.only(bottom: 15),
                  decoration: BoxDecoration(
                    boxShadow: <BoxShadow>[
                      BoxShadow(
                        color: ConfigColor.colorGray.withOpacity(0.3),
                        blurRadius: 10,
                        offset: const Offset(-3, 5),
                      ),
                    ],
                    borderRadius: BorderRadius.circular(10),
                    color: Theme.of(context).brightness == Brightness.light
                        ? Colors.white
                        : Colors.black.withOpacity(0.5),
                  ),
                  child: Column(
                    children: <Widget>[
                      Center(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: <Widget>[
                            const SizedBox(height: 15),
                            SizedBox(
                              height: 60,
                              width: 60,
                              child: Image.asset(
                                'assets/images/man.png',
                                fit: BoxFit.fill,
                              ),
                            ),
                            const SizedBox(height: 10),
                            const Text(
                              'Anton Suharto',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 5),
                            const Text(
                              'Creative Director',
                              style: TextStyle(
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Divider(),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: <Widget>[
                            CircleAvatar(
                              backgroundColor: ConfigColor.colorGreen,
                              radius: 3,
                            ),
                            const Text(
                              '2 New Courses',
                              style: TextStyle(
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 15),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Text(
                getTranslated(context, 'tugas_anda'),
                style: GoogleFonts.lato(
                  wordSpacing: 2,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    PageTransition<void>(
                      child: const PageSemuaTugas(),
                      type: PageTransitionType.fade,
                    ),
                  );
                },
                child: Text(
                  getTranslated(context, 'tampilkan_semua'),
                  style: GoogleFonts.lato(
                    wordSpacing: 2,
                    fontSize: 14,
                    color: ConfigColor.colorGreen1,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 15),
          DefaultTabController(
            length: 2,
            child: SizedBox(
              height: 350,
              child: Column(
                children: <Widget>[
                  ColoredBox(
                    color: Theme.of(context).colorScheme.background,
                    child: TabBar(
                      controller: _tabController,
                      indicatorColor: ConfigColor.colorGreen1,
                      unselectedLabelColor: ConfigColor.colorGreen1,
                      tabs: <Widget>[
                        const Tab(
                          text: 'Update',
                        ),
                        Tab(
                          text: getTranslated(context, 'cek_tugas'),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: TabBarView(
                      physics: const NeverScrollableScrollPhysics(),
                      controller: _tabController,
                      children: const <Widget>[
                        PageUpdate(),
                        PageTugasIndividu(),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 30),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Text(
                'Timelines',
                style: GoogleFonts.lato(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              TextButton(
                onPressed: () {},
                child: Row(
                  children: <Widget>[
                    Text(
                      'This Day',
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: ConfigColor.colorGreen1,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Icon(
                      Icons.filter_list_outlined,
                      color: ConfigColor.colorGreen1,
                      size: 20,
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 15),
          Column(
            children: <Widget>[
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: <Widget>[
                  // TextButton(
                  //   onPressed: () {},
                  //   style: TextButton.styleFrom(
                  //     minimumSize: const Size(30, 30),
                  //     foregroundColor: ConfigColor.colorGreen1,
                  //     shape: RoundedRectangleBorder(
                  //       borderRadius: BorderRadius.circular(5),
                  //     ),
                  //   ),
                  //   child: const Text('01'),
                  // ),
                  IconBottomBar(
                    text: '01',
                    selected: _selectedIndex == 0,
                    onPressed: () {
                      setState(() {
                        _selectedIndex = 0;
                      });
                    },
                  ),
                  verticalLine1(),
                  IconBottomBar(
                    text: '02',
                    selected: _selectedIndex == 1,
                    onPressed: () {
                      setState(() {
                        _selectedIndex = 1;
                      });
                    },
                  ),
                  // TextButton(
                  //   onPressed: () {},
                  //   style: TextButton.styleFrom(
                  //     minimumSize: const Size(30, 30),
                  //     foregroundColor: ConfigColor.colorGreen1,
                  //     shape: RoundedRectangleBorder(
                  //       borderRadius: BorderRadius.circular(5),
                  //     ),
                  //   ),
                  //   child: const Text('02'),
                  // ),
                  verticalLine1(),
                  IconBottomBar(
                    text: '03',
                    selected: _selectedIndex == 2,
                    onPressed: () {
                      setState(() {
                        _selectedIndex = 2;
                      });
                    },
                  ),
                  // TextButton(
                  //   onPressed: () {},
                  //   style: TextButton.styleFrom(
                  //     minimumSize: const Size(30, 30),
                  //     foregroundColor: ConfigColor.colorGreen1,
                  //     shape: RoundedRectangleBorder(
                  //       borderRadius: BorderRadius.circular(5),
                  //     ),
                  //   ),
                  //   child: const Text('03'),
                  // ),
                  verticalLine1(),
                  IconBottomBar(
                    text: '04',
                    selected: _selectedIndex == 3,
                    onPressed: () {
                      setState(() {
                        _selectedIndex = 3;
                      });
                    },
                  ),
                  // TextButton(
                  //   onPressed: () {},
                  //   style: TextButton.styleFrom(
                  //     minimumSize: const Size(30, 30),
                  //     foregroundColor: ConfigColor.colorGreen1,
                  //     shape: RoundedRectangleBorder(
                  //       borderRadius: BorderRadius.circular(5),
                  //     ),
                  //   ),
                  //   child: const Text('04'),
                  // ),
                  verticalLine1(),
                  IconBottomBar(
                    text: '05',
                    selected: _selectedIndex == 4,
                    onPressed: () {
                      setState(() {
                        _selectedIndex = 4;
                      });
                    },
                  ),
                  // TextButton(
                  //   onPressed: () {},
                  //   style: TextButton.styleFrom(
                  //     minimumSize: const Size(30, 30),
                  //     foregroundColor: ConfigColor.colorGreen1,
                  //     shape: RoundedRectangleBorder(
                  //       borderRadius: BorderRadius.circular(5),
                  //     ),
                  //   ),
                  //   child: const Text('05'),
                  // ),
                  verticalLine1(),
                  IconBottomBar(
                    text: '06',
                    selected: _selectedIndex == 5,
                    onPressed: () {
                      setState(() {
                        _selectedIndex = 5;
                      });
                    },
                  ),
                  // TextButton(
                  //   onPressed: () {},
                  //   style: TextButton.styleFrom(
                  //     minimumSize: const Size(30, 30),
                  //     foregroundColor: ConfigColor.colorGreen1,
                  //     shape: RoundedRectangleBorder(
                  //       borderRadius: BorderRadius.circular(5),
                  //     ),
                  //   ),
                  //   child: const Text('06'),
                  // ),
                ],
              ),
              Divider(
                color: Theme.of(context).brightness == Brightness.light
                    ? Colors.black.withOpacity(0.2)
                    : Colors.white.withOpacity(0.5),
              ),
            ],
          ),
          Container(
            height: MediaQuery.of(context).size.height / 2.0,
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.background,
              borderRadius: BorderRadius.circular(10),
              //border: Border.all(color: ConfigColor.colorWhite),
            ),
            padding: const EdgeInsets.symmetric(vertical: 10),
            width: MediaQuery.of(context).size.width,
            child: _screen.elementAt(_selectedIndex),
          ),
        ],
      ),
    );
  }

  Widget verticalLine1() => Container(
        height: 15,
        width: 1,
        decoration: BoxDecoration(
          color: ConfigColor.colorGray,
        ),
      );
}

class IconBottomBar extends StatelessWidget {
  final String text;
  final bool selected;
  final Function() onPressed;

  const IconBottomBar({
    super.key,
    required this.text,
    required this.selected,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onPressed,
      child: Text(
        text,
        style: TextStyle(
          fontSize: 12,
          color: selected
              ? Theme.of(context).brightness == Brightness.light
                  ? ConfigColor.colorGreen1
                  : Colors.white
              : Colors.grey,
        ),
      ),
      style: TextButton.styleFrom(
        minimumSize: const Size(30, 30),
        foregroundColor: ConfigColor.colorGreen1,
        backgroundColor: selected
            ? Theme.of(context).brightness == Brightness.light
                ? ConfigColor.colorGreen1.withOpacity(0.2)
                : ConfigColor.colorGreen1
            : Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(5),
        ),
      ),
    );
  }
}
