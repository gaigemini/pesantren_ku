import 'dart:async';
import 'dart:typed_data';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:pesantren_ku/main.dart';
import 'package:pesantren_ku/models/app_account_model.dart';
import 'package:pesantren_ku/services/server/server_cbor.dart';
import 'package:pesantren_ku/utils/change_prefs.dart';
import 'package:flutter/material.dart';
import 'package:pesantren_ku/utils/config/config.dart';
import 'package:pesantren_ku/utils/localization/localization_constants.dart';
import 'package:pesantren_ku/utils/msg_reader.dart';
import 'package:pesantren_ku/widget/toast_custom.dart';
import 'package:shared_preferences/shared_preferences.dart';

///'untuk proses login ke server'
///ketika berhasil akan diarakan ke halaman main container (Home) [MainContainer] tanpa bisa kembali lagi ke laman login.
Future<void> doLoginWithGoogle(BuildContext context, Function({required bool status}) progress) async {
  progress(status: true);
  Config.googleSignIn.signIn().then((GoogleSignInAccount? googleSignInAccount){
    if(googleSignInAccount!=null){
      googleSignInAccount.authentication.then((GoogleSignInAuthentication value){
        if(value.idToken!=null&&value.accessToken!=null){
          fetchDataCbor(
            'google/mlogin',
            tokenLabel: TokenLabel.none,
            method: FetchDataMethod.post,
            params: <String, String>{
              'id_token': value.idToken??'',
              'acces_token': value.accessToken??'',
            },
          ).then((Uint8List list) async {
            progress(status: false);
            final Map<String, dynamic>? value = MsgReader.readReceivedData(list).toJson() as Map<String, dynamic>?;
            if(value!.containsKey('token') == true){
              final SharedPreferences prefs =  await SharedPreferences.getInstance();
              await prefs.setBool('open_home', true);
              await fetchDataCbor(
                'auth/status',
                tokenString: value['token'] as String,
                extraHeader: <String, String>{
                  'param' : 'user',
                },
              ).then((Uint8List status) async {
                final Map<String, dynamic>? statusValue = MsgReader.readReceivedData(status).toJson() as Map<String, dynamic>?;
                if (statusValue!.containsKey('id') == true) {
                  fetchDataCbor(
                    'baseuserpublic',
                    tokenString: value['token'] as String,
                  ).then((Uint8List list) async {
                    final Map<String, dynamic>? valueBaseUser = MsgReader.readReceivedData(list).toJson() as Map<String, dynamic>?;
                    if(valueBaseUser!.containsKey('data')){
                      final dynamic data = valueBaseUser['data'];
                      if(data['verify_account'] == AccountVerificationStatus.verified.value){
                        await changePrefsLogin(AppAccountModel(email: googleSignInAccount.email, token: value['token'] as String, name: data['name'] as String, password: data.containsKey('password') == true ? data['password'] as String : '', loginMethod: LoginMethod.google));
                        if(context.mounted){
                          Navigator.pushAndRemoveUntil(
                            context,
                            MaterialPageRoute<void>(builder: (_) => const MyApp()),
                            (Route<void> route) => false,
                          );
                        }
                      }
                    }
                  });
                }
              });
            } else {
              if(value.containsKey('message') == true){
                showToast(value['message'].toString());
                return;
              }
              showToast(getTranslated(context,'login_error'));
            }
            return;
          });
        } else {
          progress(status: false);
        }
      });
    }
  });
}
