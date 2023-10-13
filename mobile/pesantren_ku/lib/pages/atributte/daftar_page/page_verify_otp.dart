// ignore_for_file: library_private_types_in_public_api

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:page_transition/page_transition.dart';
import 'package:pesantren_ku/pages/atributte/daftar_page/page_daftar.dart';
import 'package:pesantren_ku/utils/config/config.dart';
import 'package:pesantren_ku/widget/custom_back_button.dart';
import 'package:pinput/pinput.dart';

class PageVerificationOtp extends StatefulWidget {
  const PageVerificationOtp({super.key});

  @override
  State<PageVerificationOtp> createState() => _PageVerificationOtpState();
}

class _PageVerificationOtpState extends State<PageVerificationOtp> {
  final pinController = TextEditingController();
  final focusNode = FocusNode();
  final formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    pinController.dispose();
    focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const focusedBorderColor = Color.fromRGBO(23, 171, 144, 1);
    var fillColor = ConfigColor.colorMenu;

    final defaultPinTheme = PinTheme(
      width: 56,
      height: 56,
      textStyle: TextStyle(
        fontSize: 22,
        fontWeight: FontWeight.bold,
        color: ConfigColor.colorWhite,
      ),
      decoration: BoxDecoration(
        color: ConfigColor.colorMenu.withOpacity(0.5),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: ConfigColor.colorMenu.withOpacity(0.5),
        ),
      ),
    );
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        backgroundColor: Theme.of(context).colorScheme.background,
        appBar: AppBar(
          leading: const ButtonBack(),
          backgroundColor: ConfigColor.colorGreen1,
          elevation: 0,
          title: Text(
            'Input OTP',
            style: TextStyle(
              color: ConfigColor.colorWhite,
            ),
          ),
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              const Text(
                'Verification',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                'Masukkan code OTP yang telah dikirim ke\n0823XXXXXXX',
                textAlign: TextAlign.center,
                style: GoogleFonts.lato(
                  height: 1.5,
                  fontSize: 15,
                ),
              ),
              const SizedBox(height: 20),
              Directionality(
                textDirection: TextDirection.ltr,
                child: Pinput(
                  length: 6,
                  controller: pinController,
                  focusNode: focusNode,
                  androidSmsAutofillMethod:
                      AndroidSmsAutofillMethod.smsUserConsentApi,
                  listenForMultipleSmsOnAndroid: true,
                  defaultPinTheme: defaultPinTheme,
                  separatorBuilder: (index) => const SizedBox(width: 8),
                  validator: (value) {
                    return value == '123456' ? null : 'Pin is incorrect';
                  },
                  onClipboardFound: (value) {
                    debugPrint('onClipboardFound: $value');
                    pinController.setText(value);
                  },
                  hapticFeedbackType: HapticFeedbackType.lightImpact,
                  onCompleted: (pin) {
                    debugPrint('onCompleted: $pin');
                  },
                  onChanged: (value) {
                    debugPrint('onChanged: $value');
                  },
                  cursor: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: <Widget>[
                      Container(
                        margin: const EdgeInsets.only(bottom: 9),
                        width: 22,
                        height: 1,
                        color: focusedBorderColor,
                      ),
                    ],
                  ),
                  focusedPinTheme: defaultPinTheme.copyWith(
                    decoration: defaultPinTheme.decoration!.copyWith(
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: focusedBorderColor),
                    ),
                  ),
                  submittedPinTheme: defaultPinTheme.copyWith(
                    decoration: defaultPinTheme.decoration!.copyWith(
                      color: fillColor,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: focusedBorderColor),
                    ),
                  ),
                  errorPinTheme: defaultPinTheme.copyBorderWith(
                    border: Border.all(color: Colors.redAccent),
                  ),
                ),
              ),
              const SizedBox(height: 50),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  TextButton(
                    style: TextButton.styleFrom(
                      fixedSize: const Size(120, 40),
                      backgroundColor: ConfigColor.colorGreen1,
                      foregroundColor: ConfigColor.colorWhite,
                    ),
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        PageTransition<void>(
                          child: const DaftarPage(),
                          type: PageTransitionType.fade,
                        ),
                      );
                    },
                    child: const Text('Validate'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
