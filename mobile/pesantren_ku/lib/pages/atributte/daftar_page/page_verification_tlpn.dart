import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:page_transition/page_transition.dart';
import 'package:pesantren_ku/pages/atributte/daftar_page/page_verify_otp.dart';
import 'package:pesantren_ku/utils/config/config.dart';
import 'package:pesantren_ku/utils/localization/localization_constans.dart';
import 'package:pesantren_ku/widget/custom_back_button.dart';

class PageVerificationTlpn extends StatelessWidget {
  PageVerificationTlpn({super.key});

  final TextEditingController _controller = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        backgroundColor: Theme.of(context).colorScheme.background,
        appBar: AppBar(
          elevation: 0,
          backgroundColor: ConfigColor.colorGreen1,
          leading: const ButtonBack(),
          title: Text(
            'Verifikasi Nomor Telepon',
            style: TextStyle(
              color: ConfigColor.colorWhite,
            ),
          ),
        ),
        body: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          children: <Widget>[
            Text(
              'Verifikasi nomor telepon anda!',
              style: GoogleFonts.lato(
                fontSize: 19,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'Nomor Telepon',
              style: TextStyle(
                color: ConfigColor.colorMenu,
                fontSize: 12,
                fontStyle: FontStyle.italic,
              ),
            ),
            const SizedBox(height: 10),
            DecoratedBox(
              decoration: BoxDecoration(
                color: ConfigColor.colorMenu.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: ConfigColor.colorWhite.withOpacity(0.5),
                ),
              ),
              child: TextFormField(
                controller: _controller,
                textAlign: TextAlign.left,
                keyboardType: TextInputType.phone,
                textCapitalization: TextCapitalization.words,
                decoration: InputDecoration(
                  border: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  hintStyle: TextStyle(
                    fontSize: 12,
                    color: ConfigColor.colorMenu,
                    fontStyle: FontStyle.italic,
                  ),
                  hintText: getTranslated(context, 'Nomor Telepon'),
                  floatingLabelBehavior: FloatingLabelBehavior.auto,
                  contentPadding: const EdgeInsets.symmetric(
                    vertical: 15,
                    horizontal: 15,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 50),
            TextButton(
              onPressed: () {
                Navigator.push(
                  context,
                  PageTransition(
                    child: const PageVerificationOtp(),
                    type: PageTransitionType.fade,
                  ),
                );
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
                getTranslated(context, 'Verify'),
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: ConfigColor.colorWhite,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
