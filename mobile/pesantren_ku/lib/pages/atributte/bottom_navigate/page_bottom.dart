import 'package:flutter/material.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
import 'package:pesantren_ku/pages/atributte/bottom_navigate/bottom/page_acara.dart';
import 'package:pesantren_ku/pages/atributte/bottom_navigate/bottom/page_beranda.dart';
import 'package:pesantren_ku/pages/atributte/bottom_navigate/bottom/page_profile.dart';
import 'package:pesantren_ku/utils/config/config.dart';
import 'package:pesantren_ku/utils/localization/localization_constans.dart';

class PageBottom extends StatefulWidget {
  const PageBottom({super.key});

  @override
  State<PageBottom> createState() => _PageBottomState();
}

class _PageBottomState extends State<PageBottom> {
  int _selectedIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: const <Widget>[
          PageBeranda(),
          PageAcara(),
          PageProfile(),
        ],
      ),
      bottomNavigationBar: Container(
        color: Theme.of(context).colorScheme.background,
        height: 65,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: GNav(
            onTabChange: (int index) {
              setState(() {
                _selectedIndex = index;
              });
            },
            color: ConfigColor.colorGreen1,
            activeColor: ConfigColor.colorGreen1,
            tabBackgroundColor: ConfigColor.abu.withOpacity(0.5),
            backgroundColor: Theme.of(context).colorScheme.background,
            gap: 6,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            tabBorderRadius: 100,
            tabs: <GButton>[
              GButton(
                icon: Icons.home,
                text: getTranslated(context, 'beranda'),
              ),
              GButton(
                icon: Icons.event_note_outlined,
                text: getTranslated(context, 'acara'),
              ),
              GButton(
                icon: Icons.person_pin_outlined,
                text: getTranslated(context, 'profil'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
