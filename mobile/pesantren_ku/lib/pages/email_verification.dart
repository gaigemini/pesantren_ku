import 'dart:async';
import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:pesantren_ku/models/verification_model.dart';
import 'package:pesantren_ku/pages/login.dart';
import 'package:pesantren_ku/pages/pass_change.dart';
import 'package:pesantren_ku/services/server/server_cbor.dart';
import 'package:pesantren_ku/utils/change_prefs.dart';
import 'package:pesantren_ku/utils/config/config.dart';
import 'package:pesantren_ku/utils/localization/custom_localization.dart';
import 'package:pesantren_ku/utils/localization/localization_constants.dart';
import 'package:pesantren_ku/utils/msg_reader.dart';
import 'package:pesantren_ku/utils/theme/theme_style.dart';
import 'package:pesantren_ku/widget/button.dart';
import 'package:pesantren_ku/widget/toast_custom.dart';
import 'package:pin_code_text_field/pin_code_text_field.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

class EmailVerification extends StatefulWidget{

  final EmailVerificationForm emailVerificationForm;
  final VerificationModel verificationModel;
  final Function(BuildContext, {String? email, String? password})? goToLogin;

  const EmailVerification({super.key, required this.verificationModel, this.goToLogin, this.emailVerificationForm = EmailVerificationForm.registration});

  static void setLocale(BuildContext context, Locale locale){
    final _EmailVerificationState? state = context.findAncestorStateOfType<_EmailVerificationState>();
    state?.setLocale(locale);
  }

  @override
  _EmailVerificationState createState() => _EmailVerificationState();
}

class _EmailVerificationState extends State<EmailVerification> {

  Locale? _locale;

  //function for set local attribute class from parent class (MyApp)
  void setLocale(Locale locale){
    setState(() => _locale = locale);
  }

  //like initStete function, this function run for provide code when class was loaded
  @override
  void didChangeDependencies() {
    getLocale().then((Locale? locale){
      setState(() {
        _locale = locale;
      });
    });
    super.didChangeDependencies();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pesantrenku',
      theme: ThemeDataCustom.light,
      darkTheme: ThemeDataCustom.dark,
      debugShowCheckedModeBanner : false,
      //Add default locale class to MaterialApp locale attribute
      locale: _locale,
      supportedLocales: const<Locale>[
        Locale('en', 'US'),
        Locale('id', 'ID'),
      ],
      //Add buildup delegate and custom delegate that we made
      localizationsDelegates: const <LocalizationsDelegate<dynamic>>[
        CustomLocalizations.delegate, //Custom delegate
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      //Create callback logic for locale
      localeResolutionCallback: (Locale? locale, Iterable<Locale> supportedLocales){
        for(final Locale supportedLocale in supportedLocales){
          if(supportedLocale.languageCode == locale?.languageCode && supportedLocale.countryCode == locale?.countryCode){
            return supportedLocale;
          }
        }
        return supportedLocales.first; //if default locale not support, use first local in supportedLocales list (english)
      },
      home: EmailVerificationPage(verificationModel: widget.verificationModel, goToLogin: widget.goToLogin, emailVerificationForm: widget.emailVerificationForm),
    );
  }
}

 class EmailVerificationPage extends StatefulWidget {
   final VerificationModel verificationModel;
   final EmailVerificationForm emailVerificationForm;
   final Function(BuildContext, {String? email, String? password})? goToLogin;
   const EmailVerificationPage({super.key, required this.verificationModel, this.goToLogin, required this.emailVerificationForm});

   @override
   State<EmailVerificationPage> createState() => _EmailVerificationPageState();
 }

 class _EmailVerificationPageState extends State<EmailVerificationPage> {

   final TextEditingController _controllerPin = TextEditingController();
   bool _pinIsWrong = false;
   String thisText = '';
   int pinLength = 6;
   bool hasError = false;
   bool _progressStatus = false;
   late Timer _timer;
   int _start = 300;

   Future<void> startTimer() async {

     final SharedPreferences prefs =  await SharedPreferences.getInstance();
     if(prefs.getString('verification_date')!=null){
       final String? verDateString = prefs.getString('verification_date');
       final DateTime verDate = DateTime.parse(verDateString!);
       final DateTime now = DateTime.now();
       _start = verDate.difference(now).inSeconds;
     }

     const Duration oneSec = Duration(seconds: 1);
     _timer = Timer.periodic(
       oneSec,
       (Timer timer) async {
         if (_start == 0) {

           //hapus cache verifikasi jika pengguna berhasil registrasi.
           clearPrefsVerification();

           setState(() {
             timer.cancel();
           });
         } else {
           setState(() {
             _start--;
           });
         }
       },
     );
   }

   void _submit(BuildContext context){
     if(_controllerPin.text.isNotEmpty){
       setState(() => _progressStatus = true);
       fetchDataCbor(
         'auth-public/otp-verify',
         tokenString: widget.verificationModel.token,
         method: FetchDataMethod.post,
         params: <String, dynamic>{
           'code':_controllerPin.text,
           'type': widget.emailVerificationForm == EmailVerificationForm.registration ? EmailVerificationForm.registration.value : EmailVerificationForm.forgetPass.value,
         },
       ).then((Uint8List list) async {
         final Map<String, dynamic>? value = MsgReader.readReceivedData(list).toJson() as Map<String, dynamic>?;
         setState(() => _progressStatus = false);
         if(value!['status'] == 0){
           if(widget.emailVerificationForm == EmailVerificationForm.registration){
             //hapus cache verifikasi jika pengguna berhasil registrasi.
             clearPrefsVerification();

             if(widget.goToLogin!=null){
               widget.goToLogin!.call(context, email: widget.verificationModel.email, password: widget.verificationModel.pass);
               return;
             }

             Navigator.pushAndRemoveUntil(
               context,
               MaterialPageRoute<void>(builder: (_) => const LoginBody()),
               ModalRoute.withName('/home'),
             );

           } else {
             Navigator.of(context).pushReplacement(MaterialPageRoute<Widget>(
               builder: (BuildContext context) {
                 return PassChange(token: value['token'].toString());
               },
             ),);
           }
         } else {
           showToast(value.containsKey('message') ? value['message'].toString() : (getTranslated(context, 'error_server')));
         }
       });
     } else {
       setState(() {
         _pinIsWrong = true;
       });
     }
   }

   @override
   void initState() {
     super.initState();
     startTimer();
   }

   @override
   void dispose() {
     super.dispose();
     _timer.cancel();
   }

   @override
   Widget build(BuildContext context) {
     return Scaffold(
       backgroundColor: Theme.of(context).colorScheme.background,
       appBar: AppBar(
         leading: IconButton(icon: Icon(Icons.arrow_back, color: Theme.of(context).iconTheme.color,), onPressed: () async {
           final VerificationModel verificationModel = await getPrefsVerification();
           if(verificationModel.date!=''){
             final DateTime verDate = DateTime.parse(verificationModel.date);
             final DateTime now = DateTime.now();
             if(verDate.difference(now).inSeconds > 0){
               exit(0);
             }
           }
           Navigator.pop(context);
         },),
         backgroundColor: Theme.of(context).colorScheme.background,
         elevation: 0.0,
       ),
       body: Center(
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
                     padding: const EdgeInsets.symmetric(horizontal: 20),
                     child: Text(
                       getTranslated(context, 'email_verifikasi'),
                       textAlign: TextAlign.center,
                       style: Theme.of(context).textTheme.displayLarge,
                     ),
                   ),
                   Padding(
                     padding: const EdgeInsets.only(top: 30, left: 20, right: 20, bottom: 20),
                     child: RichText(
                       textAlign: TextAlign.center,
                       text: TextSpan(
                         text: '${getTranslated(context, 'kode_dikirim_ke')} ',
                         style: Theme.of(context).textTheme.bodyMedium,
                         children: <TextSpan>[
                           TextSpan(text: widget.verificationModel.email, style: TextStyle(
                             fontFamily: Config.defaultFont,
                             fontWeight: FontWeight.bold,
                             fontSize: 14,
                             fontStyle: FontStyle.normal,
                           ),),
                         ],
                       ),
                     ),
                   ),
                   Padding(
                     padding: const EdgeInsets.symmetric(horizontal: 20),
                     child: PinCodeTextField(
                       autofocus: true,
                       controller: _controllerPin,
                       highlight: true,
                       highlightColor: ConfigColor.colorPrimary,
                       defaultBorderColor: _pinIsWrong == true ? ConfigColor.colorRed : Colors.black,
                       hasTextBorderColor: _pinIsWrong == true ? ConfigColor.colorRed : ConfigColor.colorBlack,
                       maxLength: pinLength,
                       hasError: hasError,
                       maskCharacter: '•',
                       onTextChanged: (_) {
                         setState(() {
                           hasError = false;
                         });
                       },
                       onDone: (String text) {
                         _submit(context);
                       },
                       pinBoxWidth: 30,
                       pinBoxHeight: 50,
                       wrapAlignment: WrapAlignment.spaceAround,
                       keyboardType : TextInputType.text,
                       pinBoxDecoration: ProvidedPinBoxDecoration.underlinedPinBoxDecoration,
                       pinTextStyle: TextStyle(
                         fontFamily: Config.defaultFont,
                         color: _pinIsWrong == true ? ConfigColor.colorRed : Colors.black87,
                         fontWeight: FontWeight.bold,
                         fontSize: 20.0,
                         fontStyle: FontStyle.normal,

                       ),
                       pinTextAnimatedSwitcherTransition: ProvidedPinBoxTextAnimation.scalingTransition,
                       pinTextAnimatedSwitcherDuration: const Duration(milliseconds: 300),
                       highlightAnimationBeginColor: Colors.black,
                       highlightAnimationEndColor: Colors.white12,
                       errorBorderColor: ConfigColor.colorRed,
                     ),
                   ),
                   Visibility(
                     visible: _pinIsWrong,
                     child: Container(
                       width: MediaQuery.of(context).size.width,
                       margin: const EdgeInsets.only(top: 15, left: 20, right: 20),
                       child: Text(
                         'Pin ${getTranslated(context, 'wajib')}',
                         textAlign: TextAlign.left,
                         style: Theme.of(context).textTheme.bodySmall!.copyWith(
                           color: ConfigColor.colorRed,
                           fontSize: 12.0,
                           fontWeight: FontWeight.normal,
                         ),
                       ),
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
                     margin: const EdgeInsets.only(top: 30, left: 20, right: 20),
                     child: ButtonCustom(
                       label: 'SUBMIT',
                       onPressed: () => _submit(context),
                     ),
                   ),
                   Padding(
                     padding: const EdgeInsets.only(top: 30, left: 20, right: 20),
                     child: Text(
                       getTranslated(context, 'tidak_mendapat_kode'),
                       style: Theme.of(context).textTheme.bodyMedium,
                       textScaleFactor: 1.0,
                     ),
                   ),
                   InkWell(
                     onTap: _start == 0 ? (){
                       setState(() => _progressStatus = true);
                       fetchDataCbor(
                         'auth-public/register-request-otp',
                         tokenString: widget.verificationModel.token,
                         method: FetchDataMethod.post,
                         params: <String, String>{
                           'username':widget.verificationModel.email,
                         },
                       ).then((Uint8List list) async {
                         final Map<String, dynamic>? value = MsgReader.readReceivedData(list).toJson() as Map<String, dynamic>?;
                         setState(() => _progressStatus = false);
                         if(value!['status'] == 0){

                           //hapus cache verifikasi jika pengguna berhasil registrasi.
                           clearPrefsVerification();

                           setState((){
                             _start = 300;
                             startTimer();
                           });
                         } else {
                           showToast(value.containsKey('message') ? value['message'].toString() : (getTranslated(context, 'error_server')));
                         }
                       });
                     } : null,
                     child: Padding(
                       padding: const EdgeInsets.only(top: 10, left: 20, right: 20),
                       child: Text(
                         _start != 0 ? '${_start}s' : getTranslated(context, 'kirim_ulang_kode'),
                         style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                           fontWeight: FontWeight.bold,
                           decoration: TextDecoration.underline,
                           color: Theme.of(context).textTheme.displayLarge!.color,
                         ),
                         textScaleFactor: 1.0,
                       ),
                     ),
                   ),
                 ],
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
