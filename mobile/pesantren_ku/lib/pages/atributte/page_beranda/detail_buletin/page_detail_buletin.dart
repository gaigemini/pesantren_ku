import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pesantren_ku/utils/config/config.dart';
import 'package:pesantren_ku/widget/custom_back_button.dart';

class CustomButletin extends StatefulWidget {
  final String title;
  final String desTitle;
  final String dateMonth;
  final String dateTgl;
  final String dateDay;
  final String time1;
  final String dateYear;
  final String time2;
  final Function() onTapSimpan;
  final String image;
  final String desk;
  const CustomButletin({
    super.key,
    required this.title,
    required this.desTitle,
    required this.dateMonth,
    required this.dateTgl,
    required this.dateDay,
    required this.time1,
    required this.dateYear,
    required this.time2,
    required this.onTapSimpan,
    required this.image,
    required this.desk,
  });

  @override
  State<CustomButletin> createState() => _CustomButletinState();
}

class _CustomButletinState extends State<CustomButletin> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.background,
        elevation: 0,
        leading: const ButtonBack1(),
      ),
      body: DecoratedBox(
        decoration: BoxDecoration(
          color: Theme.of(context).primaryColor,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
        ),
        child: ListView(
          padding: const EdgeInsets.all(10),
          children: <Widget>[
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    widget.title,
                    style: GoogleFonts.poppins(
                      letterSpacing: 0.5,
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    widget.desTitle,
                    style: GoogleFonts.poppins(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            InkWell(
              onTap: () {},
              child: Container(
                width: MediaQuery.of(context).size.width,
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: Theme.of(context).primaryColor,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: ConfigColor.colorWhite),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: <Widget>[
                    Container(
                      height: 50,
                      width: 50,
                      decoration: BoxDecoration(
                        color: ConfigColor.colorGreen,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Center(
                        child: Column(
                          children: <Widget>[
                            const SizedBox(height: 7),
                            Text(
                              widget.dateMonth,
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                                color: ConfigColor.colorWhite,
                              ),
                            ),
                            const SizedBox(height: 3),
                            Text(
                              widget.dateTgl,
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                                color: ConfigColor.colorWhite,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 15),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          widget.dateDay,
                          style: GoogleFonts.poppins(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 5),
                        verticalLineAcara(),
                        const SizedBox(height: 5),
                        Text(
                          '${widget.time1} - ${widget.dateYear}  ${widget.time2}',
                          style: GoogleFonts.poppins(
                            fontSize: 13,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                    InkWell(
                      onTap: widget.onTapSimpan,
                      child: Container(
                        height: 50,
                        width: 50,
                        decoration: BoxDecoration(
                          color: ConfigColor.colorGreen,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Center(
                          child: Column(
                            children: <Widget>[
                              const SizedBox(height: 8),
                              Icon(
                                Icons.calendar_month_outlined,
                                color: ConfigColor.colorWhite,
                                size: 17,
                              ),
                              const SizedBox(height: 3),
                              Text(
                                'Simpan',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                  color: ConfigColor.colorWhite,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 7),
              height: 170,
              width: MediaQuery.of(context).size.width,
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.all(Radius.circular(5)),
                image: DecorationImage(
                  fit: BoxFit.fill,
                  image: AssetImage(
                    widget.image,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                widget.desk,
                style: GoogleFonts.lato(
                  height: 1.4,
                  letterSpacing: 0.3,
                  fontSize: 15,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget verticalLineAcara() => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 5),
        child: Container(
          height: 0.4,
          width: MediaQuery.of(context).size.width * 0.47,
          decoration: BoxDecoration(
            color: ConfigColor.colorMenu,
          ),
        ),
      );
}
