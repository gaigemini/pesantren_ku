import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:pesantren_ku/models/app_account_model.dart';
import 'package:pesantren_ku/pages/atributte/bottom_navigate/bottom/page_beranda.dart';
import 'package:pesantren_ku/pages/atributte/bottom_navigate/bottom/page_chat.dart';
import 'package:pesantren_ku/pages/atributte/bottom_navigate/bottom/page_profile.dart';
import 'package:pesantren_ku/services/server/server_cbor.dart';
import 'package:pesantren_ku/utils/change_prefs.dart';
import 'package:pesantren_ku/utils/config/config.dart';
import 'package:pesantren_ku/utils/localization/localization_constans.dart';
import 'package:pesantren_ku/utils/msg_reader.dart';
import 'package:pesantren_ku/utils/provider/profile.dart';
import 'package:pesantren_ku/widget/toast_custom.dart';
import 'package:provider/provider.dart';

class PageBottom extends StatefulWidget {
  const PageBottom({super.key});

  @override
  State<PageBottom> createState() => _PageBottomState();
}

class _PageBottomState extends State<PageBottom> {
  int _selectedIndex = 0;

  void _silentLogin() {
    getPrefsProfile().then((AppAccountModel acm) async {
      await fetchDataCbor(
        'auth/status',
        extraHeader: <String, String>{
          'param' : 'user',
        },
      ).then((Uint8List status) async {
        final Map<String, dynamic>? statusValue = MsgReader.readReceivedData(status).toJson() as Map<String, dynamic>?;
        if (statusValue!.containsKey('id') == true) {
          fetchDataCbor(
            'baseuserpublic',
            tokenString: acm.token,
          ).then((Uint8List list) async {
            final Map<String, dynamic>? valueBaseUser = MsgReader.readReceivedData(list).toJson() as Map<String, dynamic>?;
            if(valueBaseUser!.containsKey('data')){
              final dynamic data = valueBaseUser['data'];
              final AppAccountModel appAccountModel = AppAccountModel(email: acm.email, token: acm.token, password: acm.password, name: data['name'] as String, loginMethod: acm.loginMethod);
              await changePrefsLogin(appAccountModel);
              if(mounted) await context.read<LoginProvider>().updateLoginModel(appAccountModel);
            }
          });
        } else {
          if(acm.loginMethod == LoginMethod.userNamePass){
            fetchDataCbor(
              'auth/mlogin',
              tokenLabel: TokenLabel.none,
              method: FetchDataMethod.post,
              extraHeader: <String, String>{
                'uspw': jsonEncode(<String, String>{
                  'user': acm.email,
                  'pass': acm.password,
                }),
              },
            ).then((Uint8List list) async {
              final Map<String, dynamic>? value = MsgReader.readReceivedData(list).toJson() as Map<String, dynamic>?;
              if(value!.containsKey('token') == true){
                try {
                  final AppAccountModel appAccountModel = AppAccountModel(email: acm.email, password: acm.password, token: value['token'] as String, name: acm.name, loginMethod: acm.loginMethod);
                  await changePrefsLogin(appAccountModel);
                  if(mounted) await context.read<LoginProvider>().updateLoginModel(appAccountModel);
                } on TimeoutException {
                  showToast('Request Timeout');
                } on SocketException {
                  showToast('No Connection Detected');
                }
              }
            });
          } else {
            Config.googleSignIn.signInSilently().then((GoogleSignInAccount? googleSignInAccount){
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
                      final Map<String, dynamic>? value = MsgReader.readReceivedData(list).toJson() as Map<String, dynamic>?;
                      if(value!.containsKey('token') == true){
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
                                  final AppAccountModel appAccountModel = AppAccountModel(email: googleSignInAccount.email, token: value['token'] as String, name: data['name'] as String, password: data.containsKey('password') == true ? data['password'] as String : '', loginMethod: LoginMethod.google);
                                  await changePrefsLogin(appAccountModel);
                                  if(mounted) await context.read<LoginProvider>().updateLoginModel(appAccountModel);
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
                });
              }
            });
          }
        }
      });
    });
  }

  @override
  void initState() {
    super.initState();
    _silentLogin();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: const <Widget>[
          PageBeranda(),
          PageChat(),
          PageProfile(),
        ],
      ),
      bottomNavigationBar: Container(
        color: Theme.of(context).colorScheme.background,
        height: 65,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: GNav(
            onTabChange: (int index) {
              setState(() {
                _selectedIndex = index;
              });
            },
            color: ConfigColor.colorGreen1,
            activeColor: ConfigColor.colorGreen1,
            tabBackgroundColor: ConfigColor.abu.withOpacity(0.5),
            backgroundColor: Theme.of(context).colorScheme.background,
            gap: 6,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            tabBorderRadius: 100,
            tabs: <GButton>[
              GButton(
                icon: Icons.home,
                text: getTranslated(context, 'beranda'),
              ),
              GButton(
                icon: Icons.message,
                text: getTranslated(context, 'Chat'),
              ),
              GButton(
                icon: Icons.person_pin_outlined,
                text: getTranslated(context, 'profil'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
