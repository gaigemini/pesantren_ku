// ignore_for_file: unused_field

import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:pesantren_ku/utils/config/config.dart';
import 'package:pesantren_ku/widget/custom_back_button.dart';

class PageNotifikasi extends StatefulWidget {
  const PageNotifikasi({super.key});

  @override
  State<PageNotifikasi> createState() => _PageNotifikasiState();
}

class _PageNotifikasiState extends State<PageNotifikasi> {
  final SpinKitFadingCircle _spinkit = SpinKitFadingCircle(
    color: ConfigColor.colorMenu,
    size: 50.0,
  );
  late bool _isLoading;

  @override
  void initState() {
    _isLoading = true;
    Future.delayed(const Duration(milliseconds: 500), () {
      setState(() {
        _isLoading = false;
      });
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      appBar: AppBar(
        backgroundColor: ConfigColor.colorGreen1,
        elevation: 0.5,
        shadowColor: ConfigColor.colorMenu,
        leading: const ButtonBack(),
        title: const Text(
          'Notifikasi',
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: Center(
        child: _isLoading
            ? _spinkit
            : const Text(
                'Kamu Tidak Ada Notifikasi Masuk',
                style: TextStyle(),
              ),
      ),
    );
  }
}
