import 'package:flutter/services.dart';
import 'package:pesantren_ku/auth/login.dart';
import 'package:pesantren_ku/auth/login_with_google.dart';
import 'package:pesantren_ku/pages/pass_forgot.dart';
import 'package:pesantren_ku/pages/registration.dart';
import 'package:pesantren_ku/utils/animation_navigator.dart';
import 'package:pesantren_ku/utils/config/config.dart';
import 'package:pesantren_ku/utils/localization/localization_constants.dart';
import 'package:pesantren_ku/widget/button.dart';
import 'package:pesantren_ku/widget/button_icon.dart';
import 'package:flutter/material.dart';

class LoginBody extends StatefulWidget{
  const LoginBody({super.key});

  @override
  _LoginBodyState createState() => _LoginBodyState();
}

class _LoginBodyState extends State<LoginBody> {

  final TextEditingController _controllerEmail = TextEditingController();
  final TextEditingController _controllerPassword = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  bool _obscureText = true;
  bool _progressStatus = false;

  void _progress({required bool status}){
    if(mounted){
      setState(() => _progressStatus = status );
    }
  }

  void _goToLogin(BuildContext context, {String? email, String? password}) {
    doLoginToServer(context, email ?? _controllerEmail.text, password ?? _controllerPassword.text, _progress);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      body: Center(
        child: ListView(
          shrinkWrap: true,
          physics: const BouncingScrollPhysics(),
          children: <Widget>[
            Container(
              margin: const EdgeInsets.all(20),
              padding: const EdgeInsets.only(bottom: 20),
              decoration: BoxDecoration(
                color: Theme.of(context).primaryColor,
                borderRadius: const BorderRadius.all(Radius.circular(20)),
              ),
              child: Form(
                key: _formKey,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    Padding(
                      padding: const EdgeInsets.fromLTRB(40, 20, 40, 20),
                      child: Center(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(75),
                          child: Container(
                            color: Colors.white,
                            padding: const EdgeInsets.all(10),
                            child: Image.asset(ConfigImage.logo, height: 150.0),
                          ),
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(20),
                      child: Text(
                        'Pesantrenku',
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.displayLarge,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
                      child: TextFormField(
                        controller: _controllerEmail,
                        textAlign: TextAlign.left,
                        keyboardType: TextInputType.text,
                        decoration: InputDecoration(
                          labelText: getTranslated(context,'email_atau_nama_pengguna'),
                          prefixIcon: Icon(Icons.email_outlined, color: Theme.of(context).iconTheme.color,),
                          floatingLabelBehavior: FloatingLabelBehavior.auto,
                        ),
                        validator: (String? value) {
                          if (value == null || value.isEmpty) {
                            return getTranslated(context,'email_atau_nama_pengguna_isi');
                          }
                          return null;
                        },
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
                      child: TextFormField(
                        controller: _controllerPassword,
                        textAlign: TextAlign.left,
                        keyboardType: TextInputType.text,
                        decoration: InputDecoration(
                          labelText: getTranslated(context,'kata_sandi'),
                          prefixIcon: Icon(Icons.vpn_key_outlined, color: Theme.of(context).iconTheme.color,),
                          suffixIcon : ButtonIcon(
                            _obscureText == true ? Icons.visibility_outlined : Icons.visibility_off_outlined,
                            iconSize: 20,
                            iconColor: Theme.of(context).iconTheme.color,
                            onPressed: (){
                              setState(() => _obscureText = !_obscureText);
                            },
                          ),
                          floatingLabelBehavior: FloatingLabelBehavior.auto,
                        ),
                        obscureText: _obscureText,
                        validator: (String? value) {
                          if (value == null || value.isEmpty) {
                            return getTranslated(context,'kata_sandi_isi');
                          }
                          return null;
                        },
                      ),
                    ),
                    Container(
                      width: MediaQuery.of(context).size.width,
                      margin: const EdgeInsets.only(top: 20, left: 20, right: 20),
                      child: GestureDetector(
                        onTap: (){
                          Navigator.push(
                            context,
                            MaterialPageRoute<void>(builder: (_) => const PassForgot()),
                          );
                        },
                        child: Text(
                          getTranslated(context, 'kata_sandi_lupa'),
                          style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                            fontWeight: FontWeight.bold,
                            decoration: TextDecoration.underline,
                            color: Theme.of(context).textTheme.displayLarge!.color,
                          ),
                          textScaleFactor: 1.0,
                        ),
                      ),
                    ),
                    if(_progressStatus == true) Padding(
                      padding: const EdgeInsets.fromLTRB(17, 10, 17, 10),
                      child: LinearProgressIndicator(
                        valueColor: AlwaysStoppedAnimation<Color>(ConfigColor.colorPrimary),
                        backgroundColor: Colors.white,
                      ),
                    ),
                    Container(
                      width: MediaQuery.of(context).size.width,
                      margin: const EdgeInsets.only(top: 20, left: 20, right: 20),
                      child: ButtonCustom(
                        label: 'Login',
                        onPressed: () async {
                          if (_formKey.currentState!.validate()) _goToLogin(context, );
                        },
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(top: 20),
                      child: Text(
                        getTranslated(context, 'login_google'),
                        style: Theme.of(context).textTheme.bodyMedium,
                        textScaleFactor: 1.0,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(10),
                      child: Center(
                        child: InkWell(
                          onTap: () => doLoginWithGoogle(context, _progress),
                          child: Container(
                            height: 64,
                            width: 64,
                            decoration: BoxDecoration(
                              color: ConfigColor.colorWhite,
                              borderRadius: const BorderRadius.all(Radius.circular(32)),
                            ),
                            child: Center(child: Image.asset(ConfigImage.loginGoogle, height: 32, width: 32)),
                          ),
                        ),
                      ),
                    ),
                    const Divider(),
                    InkWell(
                      onTap: (){
                        Navigator.push(
                          context,
                          AnimationNavigator(child: Registration(goToLogin: _goToLogin,)),
                        );
                      },
                      child: Container(
                        width: MediaQuery.of(context).size.width,
                        height: 64,
                        margin: const EdgeInsets.only(left: 20, right: 20, top: 20),
                        child: Column(
                          children: <Widget>[
                            Text(
                              getTranslated(context, 'belum_memiliki_akun'),
                              style: Theme.of(context).textTheme.bodyMedium,
                              textScaleFactor: 1.0,
                            ),
                            Text(
                              getTranslated(context, 'daftar_disini'),
                              style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                                fontWeight: FontWeight.bold,
                                decoration: TextDecoration.underline,
                                color: Theme.of(context).textTheme.displayLarge!.color,
                              ),
                              textScaleFactor: 1.0,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Text(
          'Copyright © 2023 Pesantrenku, All rights reserved.',
          style: Theme.of(context).textTheme.bodyMedium!.copyWith(
            fontSize: 10,
            fontWeight: FontWeight.w500,
          ),
          textAlign: TextAlign.center,
          textScaleFactor: 1.0,
        ),
      ),
    );
  }
}
