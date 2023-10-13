import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';

///untuk mengecheck koneksi internet device;
///- true : jika ada internet dari wifi atau lte;
///- false : jika tidak ada internet atau terjadi kesalahan dengan koneksi dengan server;
Future<bool> checkConnectivity() async {
  final ConnectivityResult connectivityResult = await Connectivity().checkConnectivity();
  if (connectivityResult == ConnectivityResult.mobile) {
    return true;
  } else if (connectivityResult == ConnectivityResult.wifi) {
    return true;
  } else {
    return false;
  }
}
