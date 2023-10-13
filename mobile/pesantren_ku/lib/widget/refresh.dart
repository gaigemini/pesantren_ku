import 'package:flutter/material.dart';
import 'package:pesantren_ku/utils/config/config.dart';
import 'package:pesantren_ku/utils/localization/localization_constants.dart';
import 'package:pull_to_refresh_plus/pull_to_refresh_plus.dart';

///class refresher yang digunakan untuk meng-refresh data dari server dan local database.
class RefreshCustom extends StatelessWidget {

  final RefreshController refreshController;
  final Widget child;
  final VoidCallback onRefresh;
  final ScrollController? scrollController;
  final VoidCallback? onLoading;
  final Widget? header;
  final Axis? scrollDirection;

  const RefreshCustom({
    super.key,
    required this.refreshController,
    required this.child,
    required this.onRefresh,
    this.scrollController,
    this.onLoading,
    this.header,
    this.scrollDirection,
  });

  @override
  Widget build(BuildContext context) {
    return SmartRefresher(
      enablePullUp: onLoading != null ? true : false,
      enableTwoLevel: true,
      header: header ?? MaterialClassicHeader(color: ConfigColor.colorPrimary),
      scrollController: scrollController,
      scrollDirection: scrollDirection,
      footer: CustomFooter(
        builder: (BuildContext context, LoadStatus? mode){
          Widget body;
          if(mode==LoadStatus.idle){
            body =  Text(
              getTranslated(context, 'tarik_untuk_memuat'),
              style: Theme.of(context).textTheme.headlineMedium!.copyWith(
                fontSize: 12,
                fontWeight: FontWeight.w300,
              ),
              textAlign: TextAlign.left,
              overflow: TextOverflow.ellipsis,
              maxLines: 2,
            );
          }
          else if(mode == LoadStatus.failed){
            body = Text(
              getTranslated(context, 'gagal_memuat'),
              style: Theme.of(context).textTheme.headlineMedium!.copyWith(
                fontSize: 12,
                fontWeight: FontWeight.w300,
              ),
              textAlign: TextAlign.left,
              overflow: TextOverflow.ellipsis,
              maxLines: 2,
            );
          }
          else if(mode == LoadStatus.loading){
            body = RefreshProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(ConfigColor.colorPrimary),
            );
          }
          else if(mode == LoadStatus.canLoading){
            body = Text(
              getTranslated(context, 'lepas_untuk_memuat'),
              style: Theme.of(context).textTheme.headlineMedium!.copyWith(
                fontSize: 12,
                fontWeight: FontWeight.w300,
              ),
              textAlign: TextAlign.left,
              overflow: TextOverflow.ellipsis,
              maxLines: 2,
            );
          }
          else{
            body =Text(
              getTranslated(context, 'lepas_untuk_memuat'),
              style: Theme.of(context).textTheme.headlineMedium!.copyWith(
                fontSize: 12,
                fontWeight: FontWeight.w300,
              ),
              textAlign: TextAlign.left,
              overflow: TextOverflow.ellipsis,
              maxLines: 2,
            );
          }
          return SizedBox(
            height: 55.0,
            child: Center(child:body),
          );
        },
      ),
      controller: refreshController,
      onRefresh: onRefresh,
      onLoading: onLoading,
      child: child,
    );
  }
}
