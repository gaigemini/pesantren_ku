// ignore_for_file: unused_field, unnecessary_null_comparison

import 'package:custom_date_range_picker/custom_date_range_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:intl/intl.dart';
import 'package:pesantren_ku/utils/config/config.dart';
import 'package:pesantren_ku/utils/localization/localization_constans.dart';
import 'package:pesantren_ku/widget/custom.dart';
import 'package:pesantren_ku/widget/custom_back_button.dart';

class PageHistori extends StatefulWidget {
  const PageHistori({
    super.key,
  });

  @override
  State<PageHistori> createState() => _PageHistoriState();
}

class _PageHistoriState extends State<PageHistori> {
  final SpinKitFadingCircle _spinkit = SpinKitFadingCircle(
    color: ConfigColor.colorGreen1,
    size: 50.0,
  );
  late bool _isLoading;

  DateTime? startDate;
  DateTime? endDate;

  List<Task> filteredTasks = [];

  void searchTasks() {
    if (startDate != null && endDate != null) {
      List<Task> filteredTasks = tasks.where((task) {
        return task.date.isAfter(startDate!) && task.date.isBefore(endDate!);
      }).toList();

      if (filteredTasks.isEmpty) {
        showDialog(
          context: context,
          builder: (BuildContext context) {
            return AlertDialog(
              title: const Text('Tidak ada tugas ditemukan'),
              content: const Text(
                  'Tidak ada tugas yang sesuai dengan tanggal yang dipilih.'),
              actions: <Widget>[
                TextButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                  child: const Text('Tutup'),
                ),
              ],
            );
          },
        );
      } else {
        filteredTasks = List.of(tasks);
      }
    } else {
      showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: const Text('Pilih Tanggal'),
            content: const Text(
                'Pilih tanggal mulai dan tanggal akhir terlebih dahulu.'),
            actions: <Widget>[
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop();
                },
                child: const Text('Tutup'),
              ),
            ],
          );
        },
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      appBar: AppBar(
        backgroundColor: ConfigColor.colorGreen1,
        elevation: 0.0,
        leading: const ButtonBack(),
        title: Text(
          getTranslated(context, 'histori'),
          style: TextStyle(
            color: ConfigColor.colorWhite,
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 25),
        physics: const BouncingScrollPhysics(),
        children: <Widget>[
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Padding(
                padding: const EdgeInsets.only(left: 25),
                child: Text(
                  getTranslated(context, 'silahkan_tentukan_rentang_waktu'),
                  style: TextStyle(
                    letterSpacing: 0.5,
                    fontWeight: FontWeight.w500,
                    fontSize: 16,
                    color: ConfigColor.colorBlack,
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: <Widget>[
                  Row(
                    children: <Widget>[
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text(getTranslated(context, 'dari')),
                          const SizedBox(height: 8),
                          InkWell(
                            onTap: () {
                              showCustomDateRangePicker(
                                context,
                                dismissible: true,
                                minimumDate: DateTime.now()
                                    .subtract(const Duration(days: 30)),
                                maximumDate: DateTime.now()
                                    .add(const Duration(days: 30)),
                                endDate: endDate,
                                startDate: startDate,
                                backgroundColor: Colors.white,
                                primaryColor: Colors.green,
                                onApplyClick: (start, end) {
                                  setState(() {
                                    endDate = end;
                                    startDate = start;
                                  });
                                },
                                onCancelClick: () {
                                  setState(() {
                                    endDate = null;
                                    startDate = null;
                                  });
                                },
                              );
                            },
                            child: Container(
                              margin: const EdgeInsets.only(right: 10),
                              height: 30,
                              width: 90,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(7),
                                color: ConfigColor.colorGreen1,
                              ),
                              child: Center(
                                child: Text(
                                  startDate != null
                                      ? DateFormat("dd, MMM").format(startDate!)
                                      : '-',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 18,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text(
                            getTranslated(context, 'hingga'),
                          ),
                          const SizedBox(height: 8),
                          InkWell(
                            onTap: () {
                              showCustomDateRangePicker(
                                context,
                                dismissible: true,
                                minimumDate: DateTime.now()
                                    .subtract(const Duration(days: 30)),
                                maximumDate: DateTime.now()
                                    .add(const Duration(days: 30)),
                                endDate: endDate,
                                startDate: startDate,
                                backgroundColor: Colors.white,
                                primaryColor: Colors.green,
                                onApplyClick: (start, end) {
                                  setState(() {
                                    endDate = end;
                                    startDate = start;
                                  });
                                },
                                onCancelClick: () {
                                  setState(() {
                                    endDate = null;
                                    startDate = null;
                                  });
                                },
                              );
                            },
                            child: Container(
                              height: 30,
                              width: 90,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(7),
                                color: ConfigColor.colorGreen1,
                              ),
                              child: Center(
                                child: Text(
                                  endDate != null
                                      ? DateFormat("dd, MMM").format(endDate!)
                                      : '-',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 18,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  Column(
                    children: <Widget>[
                      const SizedBox(height: 25),
                      InkWell(
                        onTap: () {
                          searchTasks();
                        },
                        child: Container(
                          height: 30,
                          width: 90,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(7),
                            color: ConfigColor.colorGreen1,
                          ),
                          child: Center(
                            child: Text(
                              getTranslated(context, 'cari'),
                              style: const TextStyle(
                                fontWeight: FontWeight.w500,
                                fontSize: 18,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
