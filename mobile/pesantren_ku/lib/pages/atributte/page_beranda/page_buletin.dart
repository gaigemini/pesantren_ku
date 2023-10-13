// ignore_for_file: unused_field

import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:page_transition/page_transition.dart';
import 'package:pesantren_ku/pages/atributte/page_beranda/detail_buletin/page_detail_buletin.dart';
import 'package:pesantren_ku/services/server/server_cbor.dart';
import 'package:pesantren_ku/utils/config/config.dart';
import 'package:pesantren_ku/utils/connectivity.dart';
import 'package:pesantren_ku/utils/localization/localization_constans.dart';
import 'package:pesantren_ku/utils/msg_reader.dart';
import 'package:pesantren_ku/widget/custom_back_button.dart';
import 'package:pesantren_ku/services/drift/drift_database.dart' as db;
import 'package:drift/drift.dart' as df;
import 'package:pesantren_ku/widget/refresh.dart';
import 'package:provider/provider.dart';
import 'package:pull_to_refresh_plus/pull_to_refresh_plus.dart';

class PageBuletin extends StatefulWidget {
  const PageBuletin({super.key});

  @override
  State<PageBuletin> createState() => _PageBuletinState();
}

class _PageBuletinState extends State<PageBuletin> {

  final RefreshController _refreshController = RefreshController();
  final ScrollController _scrollController = ScrollController();
  final List<db.Berita> _beritas = <db.Berita>[];
  final int _countData = 10;
  int _searchPositionClosed = 0;
  final SpinKitFadingCircle _spinkit = SpinKitFadingCircle(
    color: ConfigColor.colorGreen1,
    size: 50.0,
  );
  late bool _isLoading;

  Future<void> _reqBeritaLocal(BuildContext context, int sp, {bool nextPaging = false, String param = ''}) async {

    final db.BeritaDao dao = Provider.of<db.BeritaDao>(context, listen: false);

    setState((){
      if(nextPaging == false) _beritas.clear();
    });

    await dao.getAllBerita(
      sp,
      _countData,
      param,
    ).then((List<db.Berita> value) async {
      setState(() {
        for(final db.Berita v in value){
          final int index = _beritas.indexWhere((db.Berita e) => e.id == v.id);
          if(index == -1){
            _beritas.add(v);
          } else {
            _beritas[index] = v;
          }
        }
        _searchPositionClosed = sp + _countData;
      });
    });

  }
  Future<void> _reqBerita(BuildContext context, int sp, {bool nextPaging = false, String param = ''}) async {
    final db.BeritaDao dao = Provider.of<db.BeritaDao>(context, listen: false);

    setState((){
      if(nextPaging == false) _beritas.clear();
    });

    //tampilkan dulu yang di local
    await dao.getAllBerita(
      sp,
      _countData,
      param,
    ).then((List<db.Berita> value) async {
      if(mounted){
        setState(() {
          for(final db.Berita v in value){
            final int index = _beritas.indexWhere((db.Berita e) => e.id == v.id);
            if(index == -1){
              _beritas.add(v);
            } else {
              _beritas[index] = v;
            }
          }
        });
      }
    });

    fetchDataCbor('news-public?&start=$sp&count=$_countData').then((Uint8List list) async {
      final Map<String, dynamic>? value = MsgReader.readReceivedData(list).toJson() as Map<String, dynamic>?;

      if(value!.containsKey('data') == true){
        dao.getAllBerita(
          sp,
          _countData,
          '',
        ).then((List<db.Berita> beritas){
          for(final db.Berita cb in beritas) {
            if(!List<String>.from(value['data'].map((dynamic element) {
              return element['id'] as String;
            }) as Iterable<dynamic>, ).contains(cb.id)){
              dao.deleteBerita(cb);
              setState(() => _beritas.removeWhere((db.Berita e) => e.id == cb.id));
            }
          }
        });

        for(final dynamic data in value['data'] as Iterable<dynamic>){
          dao.getBerita(data['id'] as String).then((db.Berita? s){
            final db.BeritasCompanion berita = db.BeritasCompanion(
              id: df.Value<String>(data['id'] as String),
              date: data['date'] != null ? df.Value<int>((data['date']['epoch_time'] as num).toInt()) : const df.Value<int>(0),
              description: data['description'] != null ? df.Value<String>(data['description'] as String) : const df.Value<String>(''),
              title: data['title'] != null ? df.Value<String>(data['title'] as String) : const df.Value<String>(''),
              img: data['img'] != null ? df.Value<String>(jsonEncode(data['img'])) : const df.Value<String>('{}'),
              org_id: data['org_id'] != null ? df.Value<String>(data['org_id'] as String) : const df.Value<String>(''),
              view: data['view'] != null ? df.Value<int>(data['view'] as int) : const df.Value<int>(0),
              category: data['category'] != null ? df.Value<String>(data['category'] as String) : const df.Value<String>(''),
              category_name: data['category_name'] != null ? df.Value<String>(data['category_name'] as String) : const df.Value<String>(''),
            );

            final int index = _beritas.indexWhere((db.Berita element) => element.id == data['id'] as String);
            final db.Berita t = db.Berita(
              id: berita.id.value,
              img: berita.img.value,
              date: berita.date.value,
              description: berita.description.value,
              title: berita.title.value,
              org_id: berita.org_id.value,
              category_name: berita.category_name.value,
              category: berita.category.value,
              view: berita.view.value,
            );

            //check apa sudah ada di list
            if(mounted){
              setState((){
                if(index == -1){
                  _beritas.add(t);
                } else {
                  _beritas[index] = t;
                }
              });
            }

            if(s==null){
              dao.insertBerita(berita);
            } else {
              dao.updateBerita(berita);
            }
          });
        }

        if(mounted){
          setState(() {
            final int pos = int.parse(value['pos'].toString());
            _searchPositionClosed = pos + _countData;
          });
        }

      }
    });
  }
  @override
  void initState() {
    _isLoading = true;
    Future.delayed(const Duration(milliseconds: 500), () {
      setState(() {
        _isLoading = false;
      });
    });
    _reqBerita(context, 0);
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
        title: Text(
          'Buletin',
          style: TextStyle(
            color: ConfigColor.colorWhite,
          ),
        ),
      ),
      body: Center(
        child: _isLoading
            ? _spinkit
            : RefreshCustom(
          refreshController: _refreshController,
          scrollController: _scrollController,
          onRefresh: () async {
            checkConnectivity().then((bool connection) async {

              setState((){
                _searchPositionClosed = 0;
              });

              if (connection) {
                _reqBerita(context, 0);
                await Future<void>.delayed(const Duration(milliseconds: 2000));
                _refreshController.refreshCompleted();
              } else {
                _reqBeritaLocal(context, 0);
                await Future<void>.delayed(const Duration(milliseconds: 2000));
                _refreshController.refreshCompleted();
              }
            });
          },
          child:_beritas.isNotEmpty ? ListView.separated(
            physics: const  BouncingScrollPhysics(),
            padding: const EdgeInsets.all(15),
            controller: _scrollController,
            itemCount: _beritas.length,
            separatorBuilder: (_,__) => const SizedBox(height: 30),
            itemBuilder: (BuildContext context, int i){
              return InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    PageTransition<void>(
                      child: CustomButletin(
                        title: 'Penerimaan Santri Baru 2022 - 2023',
                        desTitle: 'Diorganisir Oleh DMI',
                        dateMonth: 'Sept',
                        dateTgl: '1',
                        dateDay: 'Senin',
                        time1: '10.00',
                        dateYear: '21 September',
                        time2: '09.00',
                        onTapSimpan: () {},
                        image: 'assets/images/bule2.jpeg',
                        desk:
                        'Penerimaan santri baru akan dilaksanakan pada tanggal 1 September 2022 sampai dengan 30 September 2022. Pendaftaran dapat dilakukan secara online maupun offline.',
                      ),
                      type: PageTransitionType.fade,
                    ),
                  );
                },
                child: Container(
                  padding: const EdgeInsets.all(15),
                  width: MediaQuery.of(context).size.width,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(6),
                    color: Colors.grey.withOpacity(0.1),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Row(
                        children: <Widget>[
                          Row(
                            children: <Widget>[
                              Container(
                                height: 45,
                                width: 45,
                                decoration: const BoxDecoration(
                                  shape: BoxShape.circle,
                                ),
                                child: Image.asset(
                                  'assets/images/icon_remove.png',
                                ),
                              ),
                              const SizedBox(width: 15),
                              const Text(
                                'Yayasan DMI',
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                          const Spacer(),
                          Text(
                            DateFormat.yMMMd(getTranslated(context, 'locale')).add_Hm().format(DateTime.fromMillisecondsSinceEpoch(_beritas[i].date!*1000)),
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w200,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Text(
                        _beritas[i].title??'',
                        style: GoogleFonts.poppins(
                          letterSpacing: 0.5,
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        _beritas[i].description??'',
                        style: GoogleFonts.lato(
                          height: 1.4,
                          fontSize: 13,
                          wordSpacing: 1,
                          fontWeight: FontWeight.w500,
                        ),
                        maxLines: 5,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 15),
                      Container(
                        height: 170,
                        width: MediaQuery.of(context).size.width,
                        decoration: const BoxDecoration(
                          image: DecorationImage(
                            fit: BoxFit.fill,
                            image: AssetImage(
                              'assets/images/bule2.jpeg',
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ) : Center(
            child: Text(
              getTranslated(context, 'tidak_ada_berita'),
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                fontWeight : FontWeight.w400,
                fontSize: 14,
              ),
              textAlign: TextAlign.left,
            ),
          ),
          onLoading: () async {
            checkConnectivity().then((bool connection) async {
              if (connection) {
                _reqBerita(context, _searchPositionClosed, nextPaging: true);
                await Future<void>.delayed(const Duration(milliseconds: 2000));
                _refreshController.loadComplete();
              } else {
                _reqBeritaLocal(context, _searchPositionClosed, nextPaging: true);
                await Future<void>.delayed(const Duration(milliseconds: 2000));
                _refreshController.loadComplete();
              }
            });
          },
        ),
      ),
    );
  }
}
