import 'package:flutter/material.dart';
import 'package:pesantren_ku/utils/config/config.dart';
import 'package:pesantren_ku/utils/localization/localization_constans.dart';
import 'package:pesantren_ku/widget/custom_back_button.dart';

class PageStaff extends StatefulWidget {
  const PageStaff({super.key});

  @override
  State<PageStaff> createState() => _PageStaffState();
}

class _PageStaffState extends State<PageStaff> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      appBar: AppBar(
        elevation: 0.0,
        leading: const ButtonBack(),
        backgroundColor: ConfigColor.colorGreen1,
        title: Text(
          getTranslated(context, 'staff'),
          style: TextStyle(
            color: ConfigColor.colorWhite,
          ),
        ),
      ),
      body: Center(
        child: Text(
          getTranslated(context, 'belum_ada_tambahan_staff'),
        ),
      ),
    );
  }
}
