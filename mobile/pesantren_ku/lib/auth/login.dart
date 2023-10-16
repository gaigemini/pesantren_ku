import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';
import 'package:pesantren_ku/main.dart';
import 'package:pesantren_ku/models/app_account_model.dart';
import 'package:pesantren_ku/models/verification_model.dart';
import 'package:pesantren_ku/pages/email_verification.dart';
import 'package:pesantren_ku/services/server/server_cbor.dart';
import 'package:pesantren_ku/utils/change_prefs.dart';
import 'package:flutter/material.dart';
import 'package:pesantren_ku/utils/checker_chat.dart';
import 'package:pesantren_ku/utils/config/config.dart';
import 'package:pesantren_ku/utils/localization/localization_constants.dart';
import 'package:pesantren_ku/utils/msg_reader.dart';
import 'package:pesantren_ku/widget/toast_custom.dart';
import 'package:shared_preferences/shared_preferences.dart';

///'untuk proses login ke server'
///ketika berhasil akan diarakan ke halaman main container (Home) [MainContainer] tanpa bisa kembali lagi ke laman login.
Future<void> doLoginToServer(BuildContext context, String username, String password, Function({required bool status}) progress) async {
  if(chatChecker(username) == false || chatChecker(password) == false){
    showToast(getTranslated(context,'login_alert'));
    progress(status: false);
  } else {
    progress(status: true);
    fetchDataCbor(
      'auth/mlogin',
      tokenLabel: TokenLabel.none,
      method: FetchDataMethod.post,
      extraHeader: <String, String>{
        'uspw': jsonEncode(<String, String>{
          'user': username,
          'pass': password,
        }),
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
                  await changePrefsLogin(AppAccountModel(email: username, token: value['token'] as String, name: statusValue['name'] as String, password: password, loginMethod: LoginMethod.userNamePass));
                  if(context.mounted){
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute<void>(builder: (_) => const MyApp()),
                      (Route<void> route) => false,
                    );
                  }
                } else {
                  fetchDataCbor(
                    'auth-public/register-request-otp',
                    tokenString: value['token'] as String,
                    method: FetchDataMethod.post,
                    params: <String, String>{
                      'username': username,
                    },
                  ).then((Uint8List list) async {
                    final Map<String, dynamic>? value = MsgReader.readReceivedData(list).toJson() as Map<String, dynamic>?;
                    if(value!['status'] == 0){
                      final VerificationModel verificationModel = VerificationModel(
                        name: statusValue['name'] as String,
                        email: username,
                        pass: password,
                        token: value['token'] as String,
                        date: DateTime.now().add(const Duration(seconds: 300)).toIso8601String(),
                      );
                      await changePrefsVerification(verificationModel);
                      if(context.mounted){
                        Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute<Widget>(builder: (_) => EmailVerification(verificationModel: verificationModel,),),
                          (Route<void> route) => false,
                        );
                      }
                    } else {
                      showToast(value.containsKey('message') ? value['message'].toString() : (getTranslated(context, 'error_server')));
                    }
                  });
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
  }
}
