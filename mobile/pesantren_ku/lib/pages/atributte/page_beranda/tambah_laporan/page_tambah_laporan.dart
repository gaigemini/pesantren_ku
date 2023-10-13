// ignore_for_file: unused_field

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pesantren_ku/utils/config/config.dart';
import 'package:pesantren_ku/utils/localization/localization_constans.dart';
import 'package:pesantren_ku/widget/custom_back_button.dart';

class PageTambahLaporan extends StatefulWidget {
  const PageTambahLaporan({super.key});

  @override
  State<PageTambahLaporan> createState() => _PageTambahLaporanState();
}

class _PageTambahLaporanState extends State<PageTambahLaporan> {
  final TextEditingController _pinController1 = TextEditingController();
  final TextEditingController _pinController2 = TextEditingController();
  final TextEditingController _pinController3 = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
      child: Scaffold(
        backgroundColor: Theme.of(context).colorScheme.background,
        appBar: AppBar(
          shadowColor: ConfigColor.colorGray,
          automaticallyImplyLeading: false,
          leading: const ButtonBack(),
          elevation: 0.5,
          title: Text(
            getTranslated(context, 'tambah_laporan'),
            style: Theme.of(context).textTheme.displayLarge!.copyWith(
                  fontSize: 19,
                  color: ConfigColor.colorWhite,
                ),
          ),
          backgroundColor: ConfigColor.colorGreen1,
        ),
        body: Form(
          child: ListView(
            padding: const EdgeInsetsDirectional.symmetric(
              horizontal: 50,
              vertical: 50,
            ),
            children: <Widget>[
              Text(
                getTranslated(context, 'judul_laporan'),
                style: GoogleFonts.lato(
                  fontSize: 12,
                ),
              ),
              const SizedBox(height: 13),
              Container(
                decoration: BoxDecoration(
                  color: ConfigColor.colorMenu.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: ConfigColor.colorWhite.withOpacity(0.5),
                  ),
                ),
                child: TextFormField(
                  controller: _pinController1,
                  textAlign: TextAlign.left,
                  keyboardType: TextInputType.phone,
                  textCapitalization: TextCapitalization.words,
                  decoration: InputDecoration(
                    focusedBorder: InputBorder.none,
                    hintStyle: TextStyle(
                      fontSize: 13,
                      color: ConfigColor.colorMenu.withOpacity(0.8),
                    ),
                    enabledBorder: InputBorder.none,
                    hintText: getTranslated(context, 'isi_judul_laporan'),
                    floatingLabelBehavior: FloatingLabelBehavior.auto,
                    contentPadding: const EdgeInsets.symmetric(
                        vertical: 15, horizontal: 15),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Text(
                getTranslated(context, 'deskripsi_laporan'),
                style: GoogleFonts.lato(
                  fontSize: 12,
                ),
              ),
              const SizedBox(height: 13),
              Container(
                decoration: BoxDecoration(
                  color: ConfigColor.colorMenu.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: ConfigColor.colorWhite.withOpacity(0.5),
                  ),
                ),
                child: TextFormField(
                  controller: _pinController2,
                  textAlign: TextAlign.left,
                  keyboardType: TextInputType.phone,
                  textCapitalization: TextCapitalization.words,
                  decoration: InputDecoration(
                    focusedBorder: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    hintStyle: TextStyle(
                      fontSize: 13,
                      color: ConfigColor.colorMenu.withOpacity(0.8),
                    ),
                    hintText: getTranslated(context, 'isi_deskripsi_laporan'),
                    floatingLabelBehavior: FloatingLabelBehavior.auto,
                    contentPadding: const EdgeInsets.symmetric(
                        vertical: 15, horizontal: 15),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Text(
                getTranslated(context, 'unggah_foto_laporan'),
                style: GoogleFonts.lato(
                  fontSize: 12,
                ),
              ),
              const SizedBox(height: 13),
              Row(
                children: [
                  SizedBox(
                    child: Container(
                      height: 100,
                      width: MediaQuery.of(context).size.width - 270,
                      decoration: BoxDecoration(
                        color: ConfigColor.colorMenu.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: ConfigColor.colorWhite.withOpacity(0.5),
                        ),
                      ),
                      child: Center(
                        child: Icon(
                          Icons.file_upload_outlined,
                          color: ConfigColor.colorMenu.withOpacity(0.8),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 40),
              SizedBox(
                child: TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  style: ButtonStyle(
                    backgroundColor: MaterialStateProperty.all<Color>(
                      ConfigColor.colorGreen1,
                    ),
                    shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                      RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(5),
                      ),
                    ),
                    fixedSize: MaterialStateProperty.all<Size>(
                      Size(MediaQuery.of(context).size.width, 45),
                    ),
                  ),
                  child: Text(
                    getTranslated(context, 'kirim_laporan'),
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: ConfigColor.colorWhite,
                    ),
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
