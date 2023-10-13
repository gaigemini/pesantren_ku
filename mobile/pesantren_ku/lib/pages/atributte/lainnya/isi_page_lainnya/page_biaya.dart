import 'package:page_transition/page_transition.dart';
import 'package:pesantren_ku/utils/config/config.dart';
import 'package:pesantren_ku/utils/localization/localization_constans.dart';
import 'package:pesantren_ku/widget/custom_back_button.dart';
import 'package:pesantren_ku/widget/page_bagikan_bukti.dart';
import 'package:flutter/material.dart';
import 'package:pesantren_ku/widget/pop_up_pembayaran.dart';

class PageBiaya extends StatefulWidget {
  const PageBiaya({super.key});

  @override
  State<PageBiaya> createState() => _PageBiayaState();
}

class _PageBiayaState extends State<PageBiaya> with TickerProviderStateMixin {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      appBar: AppBar(
        backgroundColor: ConfigColor.colorGreen1,
        elevation: 0,
        leading: const ButtonBack(),
        title: Text(
          'Histori Pembayaran',
          style: Theme.of(context)
              .textTheme
              .titleLarge!
              .copyWith(color: ConfigColor.colorWhite),
        ),
      ),
      body: ListView(
        children: <Widget>[
          InkWell(
            onTap: () {
              Navigator.push(
                context,
                PageTransition<void>(
                  child: const PageBagikanBukti(),
                  type: PageTransitionType.bottomToTop,
                ),
              );
            },
            child: Card(
              child: Container(
                decoration: BoxDecoration(
                  color: Theme.of(context).primaryColor,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: ConfigColor.colorWhite),
                ),
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: <Widget>[
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: <Widget>[
                        Text(
                          getTranslated(context, 'Iuran Bulanan'),
                        ),
                        Chip(
                          backgroundColor: ConfigColor.colorGreen,
                          label: Text(
                            getTranslated(context, 'Sudah Bayar'),
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium!
                                .copyWith(
                                  color: ConfigColor.colorWhite,
                                ),
                            textAlign: TextAlign.center,
                          ),
                          avatar: Icon(
                            Icons.check_circle_outline,
                            color: ConfigColor.colorWhite,
                          ),
                        ),
                      ],
                    ),
                    const Divider(),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: <Widget>[
                        Text(
                          getTranslated(context, 'Total'),
                        ),
                        const Text('Rp175.000')
                      ],
                    ),
                    const Divider(),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: <Widget>[
                        Text(
                          getTranslated(context, 'Dibayar'),
                        ),
                        const Text('12-10-2023 08:00 AM')
                      ],
                    )
                  ],
                ),
              ),
            ),
          ),
          InkWell(
            onTap: () {
              showModalBottomSheet(
                backgroundColor: Colors.transparent,
                context: context,
                isScrollControlled: true,
                transitionAnimationController: AnimationController(
                  vsync: this,
                  duration: const Duration(milliseconds: 500),
                ),
                builder: (BuildContext context) {
                  return popUpPembayaran(context);
                },
              );
            },
            child: Card(
              child: Container(
                decoration: BoxDecoration(
                  color: Theme.of(context).primaryColor,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: ConfigColor.colorWhite),
                ),
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: <Widget>[
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: <Widget>[
                        Text(
                          getTranslated(context, 'Iuran Bulanan'),
                        ),
                        Chip(
                          backgroundColor: ConfigColor.colorGreen,
                          label: Text(
                            getTranslated(context, 'Belum Bayar'),
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium!
                                .copyWith(
                                  color: ConfigColor.colorWhite,
                                ),
                            textAlign: TextAlign.center,
                          ),
                          avatar: Icon(
                            Icons.cancel_rounded,
                            color: ConfigColor.colorWhite,
                          ),
                        ),
                      ],
                    ),
                    const Divider(),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: <Widget>[
                        Text(
                          getTranslated(context, 'Total'),
                        ),
                        const Text('Rp175.000')
                      ],
                    ),
                    const Divider(),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: <Widget>[
                        Text(
                          getTranslated(context, 'Dibayar'),
                        ),
                        const Text('12-10-2023 08:00 AM')
                      ],
                    )
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
