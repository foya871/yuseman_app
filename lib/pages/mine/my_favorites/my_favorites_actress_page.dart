import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:yuseman_app/api/api.dart';
import 'package:yuseman_app/model/actress/actress_models.dart';
import 'package:yuseman_app/components/no_more/no_data.dart';
import 'package:yuseman_app/components/no_more/no_data_masonry_grid_view.dart';
import 'package:yuseman_app/components/short_widget/actress/actress_portrait_cell.dart';

class MyFavoritesActressPage extends StatefulWidget {
  const MyFavoritesActressPage({
    super.key,
  });

  @override
  State createState() => _MyFavoritesActressPageState();
}

class _MyFavoritesActressPageState extends State<MyFavoritesActressPage> {
  var actressList = <ActressModel>[];

  late int _page = 1;
  final _pageSize = 20;
  var shouldShowDialog = false;

  Future<IndicatorResult> initListData(int page) async {
    shouldShowDialog = true;
    List<ActressModel> resp = await Api.getActressLikes(
      page: page,
      pageSize: _pageSize,
    );
    setState(() {
      if (page == 1) {
        actressList = resp;
      } else {
        actressList.addAll(resp);
      }
      shouldShowDialog = false;
    });
    return IndicatorResult.success;
  }

  @override
  void initState() {
    initListData(_page);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return EasyRefresh(
      onRefresh: () {
        _page = 1;
        return initListData(_page);
      },
      onLoad: () {
        _page++;
        return initListData(_page);
      },
      child: NoDataMasonryGridView.builder(
          mainAxisSpacing: 15.w,
          crossAxisSpacing: 10.w,
          gridDelegate: const SliverSimpleGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 4,
          ),
          padding: EdgeInsets.only(top: 20.w, right: 15.w, left: 15.w),
          itemCount: actressList.length,
          emptyWidget: Padding(
            padding: EdgeInsets.only(top: 150.w),
            child: const NoData(),
          ),
          itemBuilder: (context, index) {
            ActressModel item = actressList[index];
            return ActressPortraitCell(
              item,
            );
          }),
    );
  }
}
