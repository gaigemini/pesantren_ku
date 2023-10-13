// ignore_for_file: unused_field

import 'package:flutter/material.dart';
import 'package:page_transition/page_transition.dart';
import 'package:pesantren_ku/pages/atributte/daftar_page/page_verification_tlpn.dart';
import 'package:pesantren_ku/utils/config/config.dart';
import 'package:pesantren_ku/utils/localization/localization_constans.dart';
import 'package:pesantren_ku/widget/custom_back_button.dart';
import 'package:pesantren_ku/widget/list_user.dart';

class PageActivate extends StatefulWidget {
  const PageActivate({super.key});

  @override
  State<PageActivate> createState() => _PageActivateState();
}

class _PageActivateState extends State<PageActivate> {
  final TextEditingController _pinController1 = TextEditingController();
  final TextEditingController _pinController2 = TextEditingController();
  final TextEditingController _pinController3 = TextEditingController();
  final List<Map<String, dynamic>> _jenisUser = JenisUser().getListUser;
  int? _roleSelected;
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
            getTranslated(context, 'Activate Account'),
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
                'Refferal Code',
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
                  controller: _pinController1,
                  textAlign: TextAlign.left,
                  keyboardType: TextInputType.name,
                  textCapitalization: TextCapitalization.words,
                  decoration: InputDecoration(
                    hintStyle: const TextStyle(
                      fontSize: 12,
                      fontStyle: FontStyle.italic,
                      color: Colors.grey,
                    ),
                    border: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    hintText: getTranslated(context, 'refferal code'),
                    floatingLabelBehavior: FloatingLabelBehavior.auto,
                    contentPadding: const EdgeInsets.symmetric(
                      vertical: 15,
                      horizontal: 15,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Text(
                'NIS / NRG',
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
                  controller: _pinController2,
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
                    hintText: getTranslated(context, 'NIS / NRG'),
                    floatingLabelBehavior: FloatingLabelBehavior.auto,
                    contentPadding: const EdgeInsets.symmetric(
                      vertical: 15,
                      horizontal: 15,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Text(
                'Activate as to',
                style: TextStyle(
                  color: ConfigColor.colorMenu,
                  fontSize: 12,
                  fontStyle: FontStyle.italic,
                ),
              ),
              const SizedBox(height: 10),
              Theme(
                data: ThemeData(
                  dividerColor: Colors.transparent,
                ),
                child: PopupMenuButton<Map<String, dynamic>>(
                  onSelected: (Map<String, dynamic> result) {
                    _pinController3.text = result['list_user'] as String;
                    setState(() {
                      _roleSelected = result['id'] as int;
                    });
                  },
                  itemBuilder: (BuildContext context) =>
                      List<PopupMenuItem<Map<String, dynamic>>>.generate(
                    _jenisUser.length,
                    (int i) {
                      return PopupMenuItem<Map<String, dynamic>>(
                        value: _jenisUser[i],
                        child: Text(
                          _jenisUser[i]['list_user'] as String,
                          style: Theme.of(context).textTheme.bodyMedium,
                          textAlign: TextAlign.right,
                        ),
                      );
                    },
                  ),
                  padding: EdgeInsets.zero,
                  offset: const Offset(0, 60),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                  splashRadius: 15,
                  child: Container(
                    decoration: BoxDecoration(
                      color: ConfigColor.colorMenu.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: ConfigColor.colorWhite.withOpacity(0.5),
                      ),
                    ),
                    child: TextFormField(
                      enabled: false,
                      controller: _pinController3,
                      textAlign: TextAlign.left,
                      keyboardType: TextInputType.streetAddress,
                      decoration: const InputDecoration(
                        border: InputBorder.none,
                        focusedBorder: InputBorder.none,
                        enabledBorder: InputBorder.none,
                        hintText: 'activate as to',
                        hintStyle: TextStyle(
                          color: Colors.grey,
                          fontStyle: FontStyle.italic,
                          fontSize: 12,
                        ),
                        floatingLabelBehavior: FloatingLabelBehavior.auto,
                        contentPadding: EdgeInsets.symmetric(
                          vertical: 15,
                          horizontal: 15,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 40),
              SizedBox(
                child: TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      PageTransition<void>(
                        child: PageVerificationTlpn(),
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
                    getTranslated(context, 'Activate'),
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
