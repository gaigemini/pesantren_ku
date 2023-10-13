import 'package:pesantren_ku/utils/config/config.dart';

class AppAccountModel{
  final String email;
  final String token;
  final String name;
  final String password;
  final LoginMethod loginMethod;
  AppAccountModel({required this.email, required this.token, required this.name, required this.password, required this.loginMethod});
}
