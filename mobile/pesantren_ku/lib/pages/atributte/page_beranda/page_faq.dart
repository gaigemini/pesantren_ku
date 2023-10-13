import 'package:flutter/material.dart';
import 'package:pesantren_ku/utils/config/config.dart';
import 'package:pesantren_ku/utils/localization/localization_constans.dart';
import 'package:pesantren_ku/widget/custom_back_button.dart';
import 'package:pesantren_ku/widget/custom_faq.dart';

class PageFaq extends StatelessWidget {
  const PageFaq({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      appBar: AppBar(
        backgroundColor: ConfigColor.colorGreen1,
        elevation: 0.0,
        leading: const ButtonBack(),
        title: Text(
          getTranslated(context, 'tanya_jawab'),
          style: TextStyle(
            color: ConfigColor.colorWhite,
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(15),
        children: const <Widget>[
          CustomFaq(
            title: 'Dimanakah lokasi Yayasan ini ?',
            content: 'Medan - Sumatera Utara Kab. Deliserdang',
          ),
          CustomFaq(
            title: 'Siapa Ketua Umum Yayasan ini ?',
            content: 'Dr.H Dedi Masri.LC.MA',
          ),
          CustomFaq(
            title: 'Apakah Yayasan ini sudah terakreditasi ?',
            content:
                'Sudah, Yayasan ini sudah terakreditasi A dari Badan Akreditasi Nasional Sekolah/Madrasah (BAN-S/M)',
          ),
          CustomFaq(
            title: 'Apakah ada biaya untuk masuk Yayasan ini ?',
            content: 'Tidak ada biaya untuk masuk ke Yayasan ini',
          ),
          CustomFaq(
            title: 'Kapan Yayasan ini didirikan ?',
            content:
                'DARUL ILMI MURNI didirikan pada tahun 2005. Dengan konsep membina anak menjadi generasi yang Islami dan Sholeh, menguasai ilmu pengetahuan dan Teknologi.',
          ),
          CustomFaq(
            title: 'Apa saja Extrakulikuler yang ada di Yayasan ini ?',
            content:
                '- Renang - Basket - Tari - Futsal\n- Silat - Marching Band - Climbing - Karate',
          ),
          CustomFaq(
            title: 'Apa Visi dan Misi Yayasan ini ?',
            content:
                'VISI :  Membangun Kejayaan Umat & Bangsa melalui Pendidikan.\n \nMISI :  Mempersiapkan generasi muda masa depan yang beriman dan berakhlak mulia, berilmu dan berketrampilan, dinamis, dan kreatif, berkemauan dan berwawasan global sehingga dapat bermanfaat bagi diri sendiri, masyarakat, nusa dan bangsa.',
          ),
          CustomFaq(
            title: 'Ada berapa Tingkatan Sekolah di Yayasan ini ?',
            content: '- TK - SD - SMP - SMA',
          ),
          CustomFaq(
            title: 'Apakah ada beasiswa di Yayasan ini ?',
            content:
                'Ada, untuk siswa yang berprestasi dan kurang mampu. Silahkan hubungi pihak Yayasan untuk informasi lebih lanjut.',
          ),
        ],
      ),
    );
  }
}
