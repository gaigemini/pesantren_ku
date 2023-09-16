// ignore_for_file: unused_field, unused_element

import 'package:flutter/material.dart';
import 'package:pesantren_ku/utils/config/config.dart';
import 'package:pesantren_ku/utils/localization/localization_constans.dart';
import 'package:pesantren_ku/widget/custom_back_button.dart';
import 'package:url_launcher/url_launcher.dart';

class PageTentang extends StatefulWidget {
  const PageTentang({super.key});

  @override
  State<PageTentang> createState() => _PageTentangState();
}

class _PageTentangState extends State<PageTentang> {
  final Uri _url = Uri.parse('https://www.darulilmimurni.sch.id/');

  Future<void> _launchUrl() async {
    if (!await launchUrl(_url)) {
      throw 'Could not launch $_url';
    }
  }

  //whattsapp
  final Uri _urlFb = Uri.parse(
      'https://api.whatsapp.com/send/?phone=081269041414&text&type=phone_number&app_absent=0');

  Future<void> _launchUrlFb() async {
    if (!await launchUrl(_urlFb)) {
      throw 'Could not launch $_urlFb';
    }
  }

  //youtube
  final Uri _urlYt =
      Uri.parse('https://www.youtube.com/@darulilmiindonesia5638');

  Future<void> _launchUrlYt() async {
    if (!await launchUrl(_urlYt)) {
      throw 'Could not launch $_urlYt';
    }
  }

  //instagram
  final Uri _urlLink =
      Uri.parse('https://www.instagram.com/darulilmimurniofficial/');

  Future<void> _launchUrlLink() async {
    if (!await launchUrl(_urlLink)) {
      throw 'Could not launch $_urlLink';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        leading: const ButtonBack(),
        backgroundColor: ConfigColor.colorGreen1,
        elevation: 0.5,
        shadowColor: ConfigColor.colorGray,
        title: Text(
          getTranslated(context, 'tentang_aplikasi'),
          style: Theme.of(context)
              .textTheme
              .displayLarge!
              .copyWith(fontSize: 20, color: ConfigColor.colorWhite),
        ),
      ),
      bottomNavigationBar: SizedBox(
        child: BottomAppBar(
          elevation: 0,
          child: SizedBox(
            height: 50,
            width: MediaQuery.of(context).size.width,
            child: Center(
              child: Container(
                width: MediaQuery.of(context).size.width,
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(23),
                    bottomRight: Radius.circular(23),
                  ),
                  color: ConfigColor.colorGreen1,
                ),
                child: TextButton(
                  onPressed: _launchUrl,
                  child: const Text(
                    'www.darulilmimurni.sch.id',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsetsDirectional.symmetric(
          horizontal: 50,
          vertical: 150,
        ),
        children: <Widget>[
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Image.asset(
                'assets/images/pesantren_remove.png',
                width: 300,
                height: 200,
              ),
              Text(
                getTranslated(context, 'ikuti_kami'),
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w400,
                ),
              ),
              const SizedBox(height: 15),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  InkWell(
                    onTap: _launchUrlFb,
                    child: Image.asset(
                      'assets/images/whatsapp.png',
                      width: 30,
                    ),
                  ),
                  const SizedBox(width: 20),
                  InkWell(
                    onTap: _launchUrlYt,
                    child: Image.asset(
                      'assets/images/youtube.png',
                      width: 30,
                    ),
                  ),
                  const SizedBox(width: 20),
                  InkWell(
                    onTap: _launchUrlLink,
                    child: Image.asset(
                      'assets/images/instagram.png',
                      width: 30,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              const Text('Versi 1.0.0'),
              const SizedBox(height: 10),
              Text(
                '© 2021 Darul Ilmi Murni',
                style: TextStyle(
                  color: ConfigColor.colorBlack.withOpacity(0.5),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
