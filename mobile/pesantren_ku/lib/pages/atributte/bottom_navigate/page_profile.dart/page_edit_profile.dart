// ignore_for_file: unused_field, prefer_final_fields, use_late_for_private_fields_and_variables, depend_on_referenced_packages

import 'package:flutter/material.dart';
import 'package:pesantren_ku/utils/config/config.dart';
import 'package:intl/intl.dart';
import 'package:pesantren_ku/utils/localization/localization_constans.dart';
import 'package:pesantren_ku/widget/list_gender.dart';
import 'package:pesantren_ku/widget/picker_date.dart';

class PageUbahProfil extends StatefulWidget {
  const PageUbahProfil({super.key});

  @override
  State<PageUbahProfil> createState() => _PageUbahProfilState();
}

class _PageUbahProfilState extends State<PageUbahProfil> {
  final TextEditingController _controllerNama = TextEditingController();
  final TextEditingController _controllerEmail = TextEditingController();
  final TextEditingController _controllerAlamatLengkap =
      TextEditingController();
  final TextEditingController _controllerTempatLahir = TextEditingController();
  final TextEditingController _controllerNIK = TextEditingController();
  final TextEditingController _controllerNISN = TextEditingController();
  final TextEditingController _controllerTanggalLahir = TextEditingController();
  final TextEditingController _controllerTelpon = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _controllerGender = TextEditingController();
  final List<Map<String, dynamic>> _jenisGender = ListGender().getListGender;
  int? _genderSelected;

  DateTime? _tglLahir;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        backgroundColor: Theme.of(context).colorScheme.background,
        appBar: AppBar(
          centerTitle: true,
          elevation: 1,
          backgroundColor: Theme.of(context).colorScheme.background,
          actions: <Widget>[
            IconButton(
              onPressed: () {},
              icon: Icon(
                Icons.check,
                color: ConfigColor.colorGreen1,
              ),
            ),
          ],
          leading: IconButton(
            icon: Icon(
              Icons.cancel,
              color: ConfigColor.colorRed,
            ),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
          title: Text(
            getTranslated(context, 'ubah_profil'),
            style: Theme.of(context).textTheme.displayLarge!.copyWith(
                  fontSize: 19,
                ),
          ),
        ),
        body: DecoratedBox(
          decoration: BoxDecoration(
            color: Theme.of(context).primaryColor,
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20),
            ),
          ),
          child: Form(
            key: _formKey,
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: <Widget>[
                Text(
                  getTranslated(context, 'informasi_pribadi'),
                  style: Theme.of(context).textTheme.headlineMedium,
                  textAlign: TextAlign.left,
                ),
                const SizedBox(height: 15),
                DecoratedBox(
                  decoration: BoxDecoration(
                    color: ConfigColor.colorMenu.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: ConfigColor.colorWhite.withOpacity(0.5),
                    ),
                  ),
                  child: TextFormField(
                    controller: _controllerNama,
                    textAlign: TextAlign.left,
                    keyboardType: TextInputType.name,
                    textCapitalization: TextCapitalization.words,
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      hintText: getTranslated(context, 'nama'),
                      hintStyle: const TextStyle(
                        color: Colors.grey,
                        fontStyle: FontStyle.italic,
                        fontSize: 12,
                      ),
                      floatingLabelBehavior: FloatingLabelBehavior.auto,
                      contentPadding: const EdgeInsets.symmetric(
                          vertical: 15, horizontal: 15),
                    ),
                    validator: (String? value) {
                      if (value == null || value.isEmpty) {
                        return getTranslated(context, 'nama_isi');
                      }
                      return null;
                    },
                  ),
                ),
                const SizedBox(height: 15),
                DecoratedBox(
                  decoration: BoxDecoration(
                    color: ConfigColor.colorMenu.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: ConfigColor.colorWhite.withOpacity(0.5),
                    ),
                  ),
                  child: TextFormField(
                    controller: _controllerEmail,
                    textAlign: TextAlign.left,
                    keyboardType: TextInputType.name,
                    textCapitalization: TextCapitalization.words,
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      hintStyle: const TextStyle(
                        color: Colors.grey,
                        fontStyle: FontStyle.italic,
                        fontSize: 12,
                      ),
                      hintText: getTranslated(context, 'Email'),
                      floatingLabelBehavior: FloatingLabelBehavior.auto,
                      contentPadding: const EdgeInsets.symmetric(
                        vertical: 15,
                        horizontal: 15,
                      ),
                    ),
                    validator: (String? value) {
                      if (value == null || value.isEmpty) {
                        return getTranslated(context, 'email_isi');
                      }
                      return null;
                    },
                  ),
                ),
                const SizedBox(height: 15),
                DecoratedBox(
                  decoration: BoxDecoration(
                    color: ConfigColor.colorMenu.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: ConfigColor.colorWhite.withOpacity(0.5),
                    ),
                  ),
                  child: TextFormField(
                    controller: _controllerTelpon,
                    textAlign: TextAlign.left,
                    keyboardType: TextInputType.phone,
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      hintStyle: const TextStyle(
                        color: Colors.grey,
                        fontSize: 12,
                        fontStyle: FontStyle.italic,
                      ),
                      hintText: getTranslated(context, 'nomor_telepon'),
                      floatingLabelBehavior: FloatingLabelBehavior.auto,
                      contentPadding: const EdgeInsets.symmetric(
                          vertical: 15, horizontal: 15),
                    ),
                    validator: (String? value) {
                      if (value == null || value.isEmpty) {
                        return '${getTranslated(context, 'nomor_telepon')} ${getTranslated(context, 'wajib')}';
                      }
                      return null;
                    },
                  ),
                ),
                const Divider(height: 40),
                Text(
                  getTranslated(context, 'alamat_lengkap'),
                  style: Theme.of(context).textTheme.headlineMedium,
                  textAlign: TextAlign.left,
                ),
                const SizedBox(height: 15),
                DecoratedBox(
                  decoration: BoxDecoration(
                    color: ConfigColor.colorMenu.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: ConfigColor.colorWhite.withOpacity(0.5),
                    ),
                  ),
                  child: TextFormField(
                    controller: _controllerAlamatLengkap,
                    textAlign: TextAlign.left,
                    keyboardType: TextInputType.streetAddress,
                    minLines: 3,
                    maxLines: null,
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      hintStyle: const TextStyle(
                        color: Colors.grey,
                        fontSize: 12,
                        fontStyle: FontStyle.italic,
                      ),
                      hintText: getTranslated(context, 'alamat'),
                      floatingLabelBehavior: FloatingLabelBehavior.auto,
                      contentPadding: const EdgeInsets.symmetric(
                          vertical: 15, horizontal: 15),
                    ),
                    validator: (String? value) {
                      if (value == null || value.isEmpty) {
                        return getTranslated(context, 'alamat_isi');
                      }
                      return null;
                    },
                  ),
                ),
                const Divider(height: 40),
                Text(
                  getTranslated(context, 'tempat_dan_tanggal_lahir'),
                  style: Theme.of(context).textTheme.headlineMedium,
                  textAlign: TextAlign.left,
                ),
                const SizedBox(height: 15),
                DecoratedBox(
                  decoration: BoxDecoration(
                    color: ConfigColor.colorMenu.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: ConfigColor.colorWhite.withOpacity(0.5),
                    ),
                  ),
                  child: TextFormField(
                    controller: _controllerTempatLahir,
                    textAlign: TextAlign.left,
                    keyboardType: TextInputType.name,
                    textCapitalization: TextCapitalization.words,
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      hintStyle: const TextStyle(
                        color: Colors.grey,
                        fontSize: 12,
                        fontStyle: FontStyle.italic,
                      ),
                      hintText: getTranslated(context, 'tempat_lahir'),
                      floatingLabelBehavior: FloatingLabelBehavior.auto,
                      contentPadding: const EdgeInsets.symmetric(
                          vertical: 15, horizontal: 15),
                    ),
                    validator: (String? value) {
                      if (value == null || value.isEmpty) {
                        return '${getTranslated(context, 'tempat_lahir')} ${getTranslated(context, 'wajib')}';
                      }
                      return null;
                    },
                  ),
                ),
                const SizedBox(height: 15),
                DecoratedBox(
                  decoration: BoxDecoration(
                    color: ConfigColor.colorMenu.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: ConfigColor.colorWhite.withOpacity(0.5),
                    ),
                  ),
                  child: TextFormField(
                    controller: _controllerTanggalLahir,
                    textAlign: TextAlign.left,
                    keyboardType: TextInputType.streetAddress,
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      hintStyle: const TextStyle(
                        color: Colors.grey,
                        fontStyle: FontStyle.italic,
                        fontSize: 12,
                      ),
                      hintText: getTranslated(context, 'tanggal_lahir'),
                      floatingLabelBehavior: FloatingLabelBehavior.auto,
                      contentPadding: const EdgeInsets.symmetric(
                          vertical: 15, horizontal: 15),
                    ),
                    onTap: () {
                      picketDate(
                        context: context,
                        initialDate: DateTime(DateTime.now().year - 18),
                        firstDate: DateTime(1950),
                        lastDate: DateTime(DateTime.now().year - 18),
                      ).then((DateTime? picked) {
                        if (picked != null) {
                          _controllerTanggalLahir.text = DateFormat.yMMMEd(
                                  getTranslated(context, 'locale'))
                              .format(picked);
                          setState(() => _tglLahir = picked);
                        }
                      });
                    },
                  ),
                ),
                const SizedBox(height: 15),
                Theme(
                  data: ThemeData(
                    dividerColor: Colors.transparent,
                  ),
                  child: PopupMenuButton<Map<String, dynamic>>(
                    onSelected: (Map<String, dynamic> result) {
                      _controllerGender.text = result['list_gender'] as String;
                      setState(() {
                        _genderSelected = result['id'] as int;
                      });
                    },
                    itemBuilder: (BuildContext context) =>
                        List<PopupMenuItem<Map<String, dynamic>>>.generate(
                      _jenisGender.length,
                      (int i) {
                        return PopupMenuItem<Map<String, dynamic>>(
                          value: _jenisGender[i],
                          child: Text(
                            _jenisGender[i]['list_gender'] as String,
                            style: Theme.of(context).textTheme.bodyMedium,
                            textAlign: TextAlign.right,
                          ),
                        );
                      },
                    ),
                    padding: EdgeInsets.zero,
                    offset: const Offset(0, 60),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                    splashRadius: 15,
                    child: Container(
                      decoration: BoxDecoration(
                        color: ConfigColor.colorMenu.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: ConfigColor.colorWhite.withOpacity(0.5),
                        ),
                      ),
                      child: TextFormField(
                        enabled: false,
                        controller: _controllerGender,
                        textAlign: TextAlign.left,
                        keyboardType: TextInputType.streetAddress,
                        decoration: InputDecoration(
                          border: InputBorder.none,
                          focusedBorder: InputBorder.none,
                          enabledBorder: InputBorder.none,
                          hintText: getTranslated(context, 'jenis_kelamin'),
                          hintStyle: const TextStyle(
                            color: Colors.grey,
                            fontStyle: FontStyle.italic,
                            fontSize: 12,
                          ),
                          floatingLabelBehavior: FloatingLabelBehavior.auto,
                          contentPadding: const EdgeInsets.symmetric(
                            vertical: 15,
                            horizontal: 15,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                const Divider(height: 40),
                Text(
                  getTranslated(context, 'nomor_induk_kependudukan'),
                  style: Theme.of(context).textTheme.headlineMedium,
                  textAlign: TextAlign.left,
                ),
                const SizedBox(height: 15),
                DecoratedBox(
                  decoration: BoxDecoration(
                    color: ConfigColor.colorMenu.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: ConfigColor.colorWhite.withOpacity(0.5),
                    ),
                  ),
                  child: TextFormField(
                    controller: _controllerNIK,
                    textAlign: TextAlign.left,
                    keyboardType: TextInputType.phone,
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      hintStyle: const TextStyle(
                        color: Colors.grey,
                        fontStyle: FontStyle.italic,
                        fontSize: 12,
                      ),
                      hintText: getTranslated(context, 'NIK'),
                      floatingLabelBehavior: FloatingLabelBehavior.auto,
                      contentPadding: const EdgeInsets.symmetric(
                          vertical: 15, horizontal: 15),
                    ),
                    validator: (String? value) {
                      if (value == null || value.isEmpty) {
                        return '${getTranslated(context, 'NIK')} ${getTranslated(context, 'wajib')}';
                      }
                      return null;
                    },
                  ),
                ),
                const Divider(height: 40),
                Text(
                  getTranslated(context, 'nomor_induk_siswa_nasional'),
                  style: Theme.of(context).textTheme.headlineMedium,
                  textAlign: TextAlign.left,
                ),
                const SizedBox(height: 15),
                DecoratedBox(
                  decoration: BoxDecoration(
                    color: ConfigColor.colorMenu.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: ConfigColor.colorWhite.withOpacity(0.5),
                    ),
                  ),
                  child: TextFormField(
                    controller: _controllerNISN,
                    textAlign: TextAlign.left,
                    keyboardType: TextInputType.phone,
                    decoration: InputDecoration(
                      enabledBorder: InputBorder.none,
                      hintStyle: const TextStyle(
                        color: Colors.grey,
                        fontSize: 12,
                        fontStyle: FontStyle.italic,
                      ),
                      hintText: getTranslated(context, 'NISN'),
                      floatingLabelBehavior: FloatingLabelBehavior.auto,
                      contentPadding: const EdgeInsets.symmetric(
                          vertical: 15, horizontal: 15),
                    ),
                    validator: (String? value) {
                      if (value == null || value.isEmpty) {
                        return '${getTranslated(context, 'NISN')} ${getTranslated(context, 'wajib')}';
                      }
                      return null;
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
