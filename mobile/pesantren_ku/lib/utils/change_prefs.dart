import 'package:pesantren_ku/models/app_account_model.dart';
import 'package:pesantren_ku/models/verification_model.dart';
import 'package:pesantren_ku/utils/config/config.dart';
import 'package:shared_preferences/shared_preferences.dart';


///fungsi untuk merubah preference aplikasi.
Future<void> changePrefsLogin(AppAccountModel appAccountModel) async {
  final SharedPreferences prefs =  await SharedPreferences.getInstance();
  await prefs.setString('user_name', appAccountModel.name);
  await prefs.setString('user_email', appAccountModel.email);
  await prefs.setString('user_password', appAccountModel.password);
  await prefs.setString('token', appAccountModel.token);
  await prefs.setInt('user_login_method', appAccountModel.loginMethod.value);
}

///fungsi untuk mengambil preference aplikasi.
Future<AppAccountModel> getPrefsProfile() async {
  final SharedPreferences prefs = await SharedPreferences.getInstance();
  return AppAccountModel(
      email: prefs.getString('user_email')??'',
      token: prefs.getString('token')??'',
      name: prefs.getString('user_name')??'',
      password: prefs.getString('user_password')??'',
      loginMethod: prefs.getInt('user_login_method') != null ? (prefs.getInt('user_login_method') == LoginMethod.userNamePass.value ? LoginMethod.userNamePass : LoginMethod.google) : LoginMethod.userNamePass,
  );
}

Future<void> changePrefsVerification(VerificationModel verificationModel) async {
  final SharedPreferences prefs =  await SharedPreferences.getInstance();
  await prefs.setString('verification_name', verificationModel.name);
  await prefs.setString('verification_date', verificationModel.date);
  await prefs.setString('verification_email', verificationModel.email);
  await prefs.setString('verification_password', verificationModel.pass);
  await prefs.setString('verification_token', verificationModel.token);
}

Future<VerificationModel> getPrefsVerification() async {
  final SharedPreferences prefs =  await SharedPreferences.getInstance();
  return VerificationModel(
      name: prefs.getString('verification_name')??'',
      email: prefs.getString('verification_email')??'',
      pass: prefs.getString('verification_password')??'',
      token: prefs.getString('verification_token')??'',
      date: prefs.getString('verification_date')??'',
  );
}

Future<void> clearPrefsVerification() async {
  final SharedPreferences prefs =  await SharedPreferences.getInstance();
  await prefs.remove('verification_name');
  await prefs.remove('verification_date');
  await prefs.remove('verification_email');
  await prefs.remove('verification_password');
  await prefs.remove('verification_token');
}
