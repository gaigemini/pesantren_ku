import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:pesantren_ku/models/verification_model.dart';
import 'package:pesantren_ku/pages/email_verification.dart';
import 'package:pesantren_ku/services/server/server_cbor.dart';
import 'package:pesantren_ku/utils/config/config.dart';
import 'package:pesantren_ku/utils/email_validator.dart';
import 'package:pesantren_ku/utils/localization/localization_constants.dart';
import 'package:pesantren_ku/utils/msg_reader.dart';
import 'package:pesantren_ku/widget/button.dart';
import 'package:pesantren_ku/widget/toast_custom.dart';

class PassForgot extends StatefulWidget{
  const PassForgot({super.key});

  @override
  _PassForgotState createState() => _PassForgotState();
}

class _PassForgotState extends State<PassForgot> {

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _controllerEmail = TextEditingController();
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
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: IconButton(icon: Icon(Icons.arrow_back, color: Theme.of(context).iconTheme.color,), onPressed: () => Navigator.pop(context)),
        backgroundColor: Colors.white,
        elevation: 0.0,
      ),
      body: Form(
        key: _formKey,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                getTranslated(context, 'kata_sandi_lupa'),
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.displayLarge,
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 50, left: 20, right: 20),
              child: Text(
                  getTranslated(context, '6_digit_otp'),
                  style: Theme.of(context).textTheme.bodyMedium,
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
                  if(!isValidEmail(value)){
                    return getTranslated(context,'email_tidak_valid');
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
                  label: getTranslated(context, 'kirim'),
                  onPressed: () {
                    if(_formKey.currentState!.validate()){
                      setState(() => _progressStatus = true);
                      fetchDataCbor(
                        'auth-public/forget-passsword',
                        tokenLabel: TokenLabel.none,
                        method: FetchDataMethod.post,
                        params: <String, String>{
                          'username':_controllerEmail.text,
                        },
                      ).then((Uint8List list) async {
                        setState(() => _progressStatus = false);
                        final Map<String, dynamic>? value = MsgReader.readReceivedData(list).toJson() as Map<String, dynamic>?;
                        if(value!['status'] == 0){
                          Navigator.of(context).push(MaterialPageRoute<void>(
                              builder: (BuildContext context) {
                                return EmailVerification(verificationModel: VerificationModel(
                                  name: '',
                                  email: _controllerEmail.text,
                                  pass: '',
                                  token: value['token'] as String,
                                  date: DateTime.now().add(const Duration(seconds: 300)).toIso8601String(),
                                ), emailVerificationForm: EmailVerificationForm.forgetPass,);
                              },
                          ),);
                        } else {
                          showToast(value.containsKey('message') ? value['message'].toString() : (getTranslated(context, 'error_server')));
                        }
                      });
                    }
                  },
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
