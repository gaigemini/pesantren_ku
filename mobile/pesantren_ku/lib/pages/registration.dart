import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:pesantren_ku/models/verification_model.dart';
import 'package:pesantren_ku/pages/email_verification.dart';
import 'package:pesantren_ku/pages/login.dart';
import 'package:pesantren_ku/services/server/server_cbor.dart';
import 'package:pesantren_ku/utils/change_prefs.dart';
import 'package:pesantren_ku/utils/config/config.dart';
import 'package:pesantren_ku/utils/email_validator.dart';
import 'package:pesantren_ku/utils/localization/localization_constants.dart';
import 'package:pesantren_ku/utils/msg_reader.dart';
import 'package:pesantren_ku/widget/button.dart';
import 'package:pesantren_ku/widget/button_icon.dart';
import 'package:pesantren_ku/widget/toast_custom.dart';

class Registration extends StatefulWidget{
  final Function(BuildContext, {String? email, String? password}) goToLogin;
  const Registration({super.key, required this.goToLogin});

  @override
  _RegistrationState createState() => _RegistrationState();
}

class _RegistrationState extends State<Registration> {

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _controllerEmail = TextEditingController();
  final TextEditingController _controllerFullName = TextEditingController();
  final TextEditingController _controllerPassword = TextEditingController();
  bool _obscureText = true;
  bool _progressStatus = false;

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
        statusBarIconBrightness : Brightness.dark,
    ),);
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      appBar: AppBar(
        leading: IconButton(icon: const Icon(Icons.arrow_back), onPressed: () => Navigator.pop(context)),
        backgroundColor: Theme.of(context).colorScheme.background,
        elevation: 0.0,
      ),
      body: Center(
        child: Form(
          key: _formKey,
          child: ListView(
            shrinkWrap: true,
            padding: const EdgeInsets.only(bottom: 20),
            physics: const BouncingScrollPhysics(),
            children: <Widget>[
              Container(
                margin: const EdgeInsets.all(20),
                padding: const EdgeInsets.only(bottom: 20, top: 20),
                decoration: BoxDecoration(
                  color: Theme.of(context).primaryColor,
                  borderRadius: const BorderRadius.all(Radius.circular(20)),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    Padding(
                      padding: const EdgeInsets.fromLTRB(40, 0, 40, 20),
                      child: Center(
                        child: Image.asset(ConfigImage.logo, width: 100),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(top: 10, left: 20, right: 20, bottom: 10),
                      child: Text(
                        getTranslated(context, 'buat_akun'),
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.displayLarge,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
                      child: TextFormField(
                        controller: _controllerEmail,
                        textAlign: TextAlign.left,
                        keyboardType: TextInputType.emailAddress,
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
                        controller: _controllerFullName,
                        textAlign: TextAlign.left,
                        keyboardType: TextInputType.name,
                        textCapitalization: TextCapitalization.words,
                        decoration: InputDecoration(
                          labelText: getTranslated(context,'nama'),
                          prefixIcon: Icon(Icons.phone, color: Theme.of(context).iconTheme.color,),
                          floatingLabelBehavior: FloatingLabelBehavior.auto,
                        ),
                        validator: (String? value) {
                          if (value == null || value.isEmpty) {
                            return '${getTranslated(context,'nama')} ${getTranslated(context,'wajib')}';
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
                        label: getTranslated(context, 'daftar'),
                        onPressed: () async {
                          if (_formKey.currentState!.validate()){
                            if(isValidEmail(_controllerEmail.text)){
                              setState(() => _progressStatus = true);
                              fetchDataCbor(
                                'auth-public/register',
                                tokenLabel: TokenLabel.none,
                                method: FetchDataMethod.post,
                                params: <String, String>{
                                  'name':_controllerFullName.text,
                                  'username':_controllerEmail.text.toLowerCase(),
                                  'password': _controllerPassword.text,
                                },
                              ).then((Uint8List list) async {
                                final Map<String, dynamic>? value = MsgReader.readReceivedData(list).toJson() as Map<String, dynamic>?;
                                setState(() => _progressStatus = false);
                                if(value!['status'] == 0){
                                  final VerificationModel verificationModel = VerificationModel(
                                    name: _controllerFullName.text,
                                    email: _controllerEmail.text.toLowerCase(),
                                    pass: _controllerPassword.text,
                                    token: value['token'] as String,
                                    date: DateTime.now().add(const Duration(seconds: 300)).toIso8601String(),
                                  );
                                  await changePrefsVerification(verificationModel);
                                  if(mounted){
                                    Navigator.pushAndRemoveUntil(
                                      context,
                                      MaterialPageRoute<Widget>(builder: (_) => EmailVerification(verificationModel: verificationModel, goToLogin: widget.goToLogin),),
                                          (Route<void> route) => false,
                                    );
                                  }
                                } else {
                                  showToast(value.containsKey('message') ? value['message'].toString() : getTranslated(context, 'error_server'));
                                }
                              });
                            } else {
                              showToast(getTranslated(context, 'email_tidak_valid'));
                            }
                          }
                        },
                      ),
                    ),
                    Divider(indent: 20,endIndent: 20, height: 40, color: ConfigColor.colorMenu),
                    Container(
                      width: MediaQuery.of(context).size.width,
                      height: 64,
                      margin: const EdgeInsets.only(left: 20, right: 20),
                      child: InkWell(
                        onTap: (){
                          Navigator.pushAndRemoveUntil(
                            context,
                            MaterialPageRoute<void>(builder: (_) => const LoginBody()),
                            (_) => false,
                          );
                        },
                        child: Column(
                          children: <Widget>[
                            Text(
                              getTranslated(context, 'sudah_memiliki_akun'),
                              style: Theme.of(context).textTheme.bodyMedium,
                              textScaleFactor: 1.0,
                            ),
                            Text(
                              getTranslated(context, 'masuk_disini'),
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
            ],
          ),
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
