// ignore_for_file: unused_field, unnecessary_null_comparison

import 'package:custom_date_range_picker/custom_date_range_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:intl/intl.dart';
import 'package:pesantren_ku/utils/config/config.dart';
import 'package:pesantren_ku/utils/localization/localization_constans.dart';
import 'package:pesantren_ku/widget/custom.dart';
import 'package:pesantren_ku/widget/custom_back_button.dart';

class PageTugas extends StatefulWidget {
  const PageTugas({
    super.key,
  });

  @override
  State<PageTugas> createState() => _PageTugasState();
}

class _PageTugasState extends State<PageTugas> with TickerProviderStateMixin {
  late TabController _tabController;

  void _handleTabSelection() {
    setState(() {});
  }

  final SpinKitFadingCircle _spinkit = SpinKitFadingCircle(
    color: ConfigColor.colorGreen1,
    size: 50.0,
  );
  late bool _isLoading;

  @override
  void initState() {
    Future.delayed(const Duration(milliseconds: 500), () {
      setState(() {
        _isLoading = false;
      });
    });
    _tabController = TabController(length: 2, vsync: this);
    _tabController.addListener(_handleTabSelection);
    super.initState();
  }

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
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: Theme.of(context).colorScheme.background,
        appBar: AppBar(
          backgroundColor: ConfigColor.colorGreen1,
          elevation: 0.5,
          shadowColor: ConfigColor.colorMenu,
          leading: const ButtonBack(),
          title: Text(
            getTranslated(context, 'tugas'),
            style: TextStyle(
              color: ConfigColor.colorWhite,
            ),
          ),
          bottom: TabBar(
            overlayColor: MaterialStateProperty.all<Color>(Colors.transparent),
            labelColor: ConfigColor.colorWhite,
            labelStyle: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
            indicatorColor: Colors.transparent,
            indicatorSize: TabBarIndicatorSize.tab,
            controller: _tabController,
            unselectedLabelStyle: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
            tabs: <Widget>[
              Tab(
                text: getTranslated(context, 'tugas_anda'),
              ),
              Tab(
                text: getTranslated(context, 'tugas_staff'),
              ),
            ],
          ),
        ),
        body: TabBarView(
          physics: const NeverScrollableScrollPhysics(),
          controller: _tabController,
          children: <Widget>[
            ListView(
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
              physics: const BouncingScrollPhysics(),
              children: <Widget>[
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: <Widget>[
                    Text(
                      getTranslated(context, 'cari_tugas_anda'),
                      style: TextStyle(
                        letterSpacing: 0.5,
                        fontWeight: FontWeight.w500,
                        fontSize: 20,
                        color: ConfigColor.colorBlack,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: <Widget>[
                        Row(
                          children: <Widget>[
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
                                height: 35,
                                width: 100,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(7),
                                  color: ConfigColor.colorGreen1,
                                ),
                                child: Center(
                                  child: Text(
                                    startDate != null
                                        ? DateFormat("dd, MMM")
                                            .format(startDate!)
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
                                height: 35,
                                width: 100,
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
                        InkWell(
                          onTap: () {
                            searchTasks();
                          },
                          child: Container(
                            height: 35,
                            width: 100,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(7),
                              color: ConfigColor.colorGreen1,
                            ),
                            child: const Center(
                              child: Text(
                                'Cari',
                                style: TextStyle(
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
            Center(
              child: Text(
                getTranslated(context, 'belum_ada_tugas_staff'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
