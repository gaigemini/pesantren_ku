import 'package:pesantren_ku/models/app_account_model.dart';
import 'package:pesantren_ku/models/profile.dart';
import 'package:flutter/material.dart';

///listener ketika data profile berubah
class ProfileProvider with ChangeNotifier {

  ProfileModel? profileModel;

  ///mengembalikan data profile
  ProfileModel? get getProfileModel => profileModel;

  ///untuk merubah data profile.
  Future<void> updateProfileModel(ProfileModel? p) async {
    profileModel = p;
    notifyListeners();
  }

}

///listener ketika data profile berubah
class LoginProvider with ChangeNotifier {

  AppAccountModel? appAccountModel;

  ///mengembalikan data profile
  AppAccountModel? get getAppAccountModel => appAccountModel;

  ///untuk merubah data profile.
  Future<void> updateLoginModel(AppAccountModel? p) async {
    appAccountModel = p;
    notifyListeners();
  }

}
