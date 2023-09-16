import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pesantren_ku/utils/config/config.dart';

class CustomFaq extends StatefulWidget {
  final String title;
  final String content;
  const CustomFaq({super.key, required this.title, required this.content});

  @override
  State<CustomFaq> createState() => _CustomFaqState();
}

class _CustomFaqState extends State<CustomFaq> {
  @override
  Widget build(BuildContext context) {
    return Card(
      child: Container(
        decoration: BoxDecoration(
          color: ConfigColor.colorWhite.withOpacity(0.7),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Theme(
          data: ThemeData(
            dividerColor: Colors.transparent,
          ),
          child: ExpansionTile(
            iconColor: ConfigColor.colorGreen1,
            textColor: ConfigColor.colorGreen1,
            childrenPadding: const EdgeInsets.only(bottom: 10),
            title: Text(
              widget.title,
              style: GoogleFonts.lato(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            children: <Widget>[
              ListTile(
                title: Text(
                  widget.content,
                  style: GoogleFonts.lato(
                    height: 1.5,
                    wordSpacing: 0.5,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
