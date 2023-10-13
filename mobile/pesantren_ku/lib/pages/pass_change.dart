import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:pesantren_ku/pages/login.dart';
import 'package:pesantren_ku/services/server/server_cbor.dart';
import 'package:pesantren_ku/utils/config/config.dart';
import 'package:pesantren_ku/utils/localization/localization_constants.dart';
import 'package:pesantren_ku/utils/msg_reader.dart';
import 'package:pesantren_ku/widget/button.dart';
import 'package:pesantren_ku/widget/button_icon.dart';
import 'package:pesantren_ku/widget/popup.dart';
import 'package:pesantren_ku/widget/toast_custom.dart';

class PassChange extends StatefulWidget{
  final String? token;
  const PassChange({super.key, this.token});

  @override
  _PassChangeState createState() => _PassChangeState();
}

class _PassChangeState extends State<PassChange> {

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _controllerNewPass = TextEditingController();
  final TextEditingController _controllerReTypePass = TextEditingController();
  bool _obscureNewPassText = true;
  bool _obscureReTypePassText = true;
  bool _progressStatus = false;

  void _progress(bool status){
    if(mounted){
      setState(() => _progressStatus = status );
    }
  }

  @override
  Widget build(BuildContext context) {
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
                getTranslated(context, 'ubah_sandi'),
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.displayLarge,
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
              child: TextFormField(
                controller: _controllerNewPass,
                textAlign: TextAlign.left,
                keyboardType: TextInputType.text,
                decoration: InputDecoration(
                  labelText: getTranslated(context,'kata_sandi'),
                  prefixIcon: Icon(Icons.vpn_key_outlined, color: Theme.of(context).iconTheme.color,),
                  suffixIcon : ButtonIcon(
                    _obscureNewPassText == true ? Icons.visibility_outlined : Icons.visibility_off_outlined,
                    iconSize: 20,
                    iconColor: Theme.of(context).iconTheme.color,
                    onPressed: (){
                      setState(() => _obscureNewPassText = !_obscureNewPassText);
                    },
                  ),
                  floatingLabelBehavior: FloatingLabelBehavior.auto,
                ),
                obscureText: _obscureNewPassText,
                validator: (String? value) {
                  if (value == null || value.isEmpty) {
                    return getTranslated(context,'kata_sandi_isi');
                  }
                  return null;
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
              child: TextFormField(
                controller: _controllerReTypePass,
                textAlign: TextAlign.left,
                keyboardType: TextInputType.text,
                decoration: InputDecoration(
                  labelText: getTranslated(context,'kata_sandi_konfirmasi'),
                  prefixIcon: Icon(Icons.vpn_key_outlined, color: Theme.of(context).iconTheme.color,),
                  suffixIcon : ButtonIcon(
                    _obscureReTypePassText == true ? Icons.visibility_outlined : Icons.visibility_off_outlined,
                    iconSize: 20,
                    iconColor: Theme.of(context).iconTheme.color,
                    onPressed: (){
                      setState(() => _obscureReTypePassText = !_obscureReTypePassText);
                    },
                  ),
                  floatingLabelBehavior: FloatingLabelBehavior.auto,
                ),
                obscureText: _obscureReTypePassText,
                validator: (String? value) {
                  if (value == null || value.isEmpty) {
                    return getTranslated(context,'kata_sandi_konfirmasi');
                  }
                  return null;
                },
              ),
            ),
            Visibility(
              visible: _progressStatus,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 10, 20, 5),
                child: LinearProgressIndicator(
                  valueColor: AlwaysStoppedAnimation<Color>(ConfigColor.colorPrimary),
                  backgroundColor: Colors.white,
                ),
              ),
            ),
            Container(
              width: MediaQuery.of(context).size.width,
              margin: const EdgeInsets.only(top: 20, left: 20, right: 20),
              child: ButtonCustom(
                label: getTranslated(context, 'ubah'),
                onPressed: () async {

                  if(_formKey.currentState!.validate()){
                    if(_controllerNewPass.text == _controllerReTypePass.text){
                      popup(
                        context: context,
                        title: getTranslated(context, 'ubah_sandi'),
                        subTitle: getTranslated(context, 'ubah_sandi_alert'),
                        onYes: () async {
                          _progress(true);
                          await fetchDataCbor(
                            'auth-public/change-password',
                            method: FetchDataMethod.post,
                            tokenString: widget.token,
                            params: <String, String>{
                              'password': _controllerNewPass.text,
                            },
                          ).then((Uint8List list) {
                            final Map<String, dynamic>? value = MsgReader.readReceivedData(list).toJson() as Map<String, dynamic>?;
                            _progress(false);
                            if(value!['status'] == 0){
                              showToast(value.containsKey('message') ? value['message'].toString() : (getTranslated(context, 'berhasil_daftar')));
                              Navigator.pushAndRemoveUntil(
                                context,
                                MaterialPageRoute<void>(builder: (_) => const LoginBody()),
                                ModalRoute.withName('/home'),
                              );
                            } else {
                              showToast(value.containsKey('message') ? value['message'].toString() : (getTranslated(context, 'error_server')));
                            }
                          });
                        },
                      );
                    } else {
                      showToast(getTranslated(context, 'ubah_sandi_baru'));
                    }
                  } else {
                    showToast(getTranslated(context, 'isi_semua'));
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
