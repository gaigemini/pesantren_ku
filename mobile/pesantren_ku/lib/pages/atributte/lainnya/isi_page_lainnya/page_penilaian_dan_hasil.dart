import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pesantren_ku/utils/config/config.dart';
import 'package:pesantren_ku/widget/custom_back_button.dart';

class PagePenilaianHasil extends StatelessWidget {
  const PagePenilaianHasil({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      appBar: AppBar(
        backgroundColor: ConfigColor.colorGreen1,
        elevation: 0,
        leading: const ButtonBack(),
        title: Text(
          'Penilaian dan Hasil',
          style: Theme.of(context).textTheme.titleLarge!.copyWith(
                color: ConfigColor.colorWhite,
              ),
        ),
      ),
      body: Center(
        child: Text(
          'Coming Soon',
          style: GoogleFonts.poppins(
            fontSize: 20,
          ),
        ),
      ),
    );
  }
}
