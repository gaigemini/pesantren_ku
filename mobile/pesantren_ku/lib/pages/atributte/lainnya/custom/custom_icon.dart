import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pesantren_ku/utils/localization/localization_constans.dart';

class CustomIcon extends StatelessWidget {
  final String title;
  final String image;
  final Function() onTap;
  const CustomIcon({
    super.key,
    required this.title,
    required this.image,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 88,
      width: 80,
      child: InkWell(
        splashColor: Colors.transparent,
        highlightColor: Colors.transparent,
        onTap: onTap,
        child: Column(
          children: <Widget>[
            Image.asset(
              image,
              width: 40,
              height: 40,
            ),
            const SizedBox(height: 5),
            Text(
              getTranslated(context, title),
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
