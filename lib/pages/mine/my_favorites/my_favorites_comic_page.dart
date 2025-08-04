import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:yuseman_app/api/api.dart';
import 'package:yuseman_app/model/comic_cell_model/comic_cell_model.dart';
import 'package:yuseman_app/components/comic_cell/comic_cell.dart';
import 'package:yuseman_app/components/no_more/no_data.dart';
import 'package:yuseman_app/components/no_more/no_data_masonry_grid_view.dart';

class MyFavoritesComicPage extends StatefulWidget {
  const MyFavoritesComicPage({
    super.key,
  });

  @override
  State createState() => _MyFavoritesComicPageState();
}

class _MyFavoritesComicPageState extends State<MyFavoritesComicPage> {
  var comicList = <ComicCellModel>[];

  late int _page = 1;
  final _pageSize = 20;
  var shouldShowDialog = false;

  Future<IndicatorResult> initListData(int page) async {
    shouldShowDialog = true;
    List<ComicCellModel> resp = await Api.getComicsLikes(
      page: page,
      pageSize: _pageSize,
    );
    setState(() {
      if (page == 1) {
        comicList = resp;
      } else {
        comicList.addAll(resp);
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
            crossAxisCount: 3,
          ),
          padding: EdgeInsets.only(top: 20.w, right: 15.w, left: 15.w),
          itemCount: comicList.length,
          emptyWidget: Padding(
            padding: EdgeInsets.only(top: 150.w),
            child: const NoData(),
          ),
          itemBuilder: (context, index) {
            ComicCellModel item = comicList[index];
            return ComicCell(model: item);
          }),
    );
  }
}
