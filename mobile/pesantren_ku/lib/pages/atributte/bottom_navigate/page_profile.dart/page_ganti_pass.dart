// ignore_for_file: unused_field

import 'package:flutter/material.dart';
import 'package:pesantren_ku/utils/config/config.dart';
import 'package:pesantren_ku/utils/localization/localization_constans.dart';
import 'package:pesantren_ku/widget/custom_back_button.dart';

class PageGantiPass extends StatefulWidget {
  const PageGantiPass({super.key});

  @override
  State<PageGantiPass> createState() => _PageGantiPassState();
}

class _PageGantiPassState extends State<PageGantiPass> {
  final TextEditingController _pinController1 = TextEditingController();
  final TextEditingController _pinController2 = TextEditingController();
  final TextEditingController _pinController3 = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        backgroundColor: Theme.of(context).colorScheme.background,
        appBar: AppBar(
          shadowColor: ConfigColor.colorGray,
          automaticallyImplyLeading: false,
          leading: const ButtonBack(),
          elevation: 0.5,
          title: Text(
            getTranslated(context, 'ganti_password'),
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
                    hintStyle: TextStyle(
                      fontSize: 13,
                      color: ConfigColor.colorMenu.withOpacity(0.8),
                    ),
                    border: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    hintText:
                        '${getTranslated(context, 'password_lama')} (6 digit)',
                    floatingLabelBehavior: FloatingLabelBehavior.auto,
                    contentPadding: const EdgeInsets.symmetric(
                        vertical: 15, horizontal: 15),
                  ),
                ),
              ),
              const SizedBox(height: 20),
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
                    border: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    hintStyle: TextStyle(
                      fontSize: 13,
                      color: ConfigColor.colorMenu.withOpacity(0.8),
                    ),
                    hintText:
                        '${getTranslated(context, 'password_baru')} (6 digit)',
                    floatingLabelBehavior: FloatingLabelBehavior.auto,
                    contentPadding: const EdgeInsets.symmetric(
                        vertical: 15, horizontal: 15),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Container(
                decoration: BoxDecoration(
                  color: ConfigColor.colorMenu.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: ConfigColor.colorWhite.withOpacity(0.5),
                  ),
                ),
                child: TextFormField(
                  controller: _pinController3,
                  textAlign: TextAlign.left,
                  keyboardType: TextInputType.phone,
                  textCapitalization: TextCapitalization.words,
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    hintStyle: TextStyle(
                      fontSize: 13,
                      color: ConfigColor.colorMenu.withOpacity(0.8),
                    ),
                    hintText:
                        '${getTranslated(context, 'ulangi_password_baru')} (6 digit)',
                    floatingLabelBehavior: FloatingLabelBehavior.auto,
                    contentPadding: const EdgeInsets.symmetric(
                        vertical: 15, horizontal: 15),
                  ),
                ),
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
                    getTranslated(context, 'ganti_password'),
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
