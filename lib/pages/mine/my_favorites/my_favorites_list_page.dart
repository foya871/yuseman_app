import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/api/api.dart';
import 'package:yuseman_app/model/video_base_model.dart';
import 'package:yuseman_app/routes/routes.dart';
import 'package:yuseman_app/components/aspect_video_view.dart';
import 'package:yuseman_app/components/no_more/no_data.dart';
import 'package:yuseman_app/components/no_more/no_data_masonry_grid_view.dart';

class MyFavoritesListPage extends StatefulWidget {
  const MyFavoritesListPage({
    super.key,
    required this.tabIndex,
  });
  final int tabIndex;
  // final int? classifyId;

  @override
  State createState() => _MyFavoritesListPageState();
}

class _MyFavoritesListPageState extends State<MyFavoritesListPage> {
  var videoList = <VideoBaseModel>[];

  late int _page = 1;
  final _pageSize = 20;
  var shouldShowDialog = false;

  Future<IndicatorResult> initListData(int page) async {
    shouldShowDialog = true;
    List<VideoBaseModel> resp = await Api.getVideoLikes(
      mark: widget.tabIndex,
      page: page,
      pageSize: _pageSize,
    );
    // if (resp == null) {
    //   return IndicatorResult.fail;
    // }

    setState(() {
      if (page == 1) {
        videoList = resp;
      } else {
        videoList.addAll(resp);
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
            crossAxisCount: 2,
          ),
          padding: EdgeInsets.only(top: 20.w, right: 15.w, left: 15.w),
          itemCount: videoList.length,
          emptyWidget: Padding(
            padding: EdgeInsets.only(top: 150.w),
            child: const NoData(),
          ),
          itemBuilder: (context, index) {
            VideoBaseModel item = videoList[index];
            return GestureDetector(
              onTap: () {
                Get.toPlayVideo(videoId: item.videoId ?? 0);
              },
              behavior: HitTestBehavior.opaque,
              child: AspectVideoView(
                item: item,
                aspectRatio: item.height == 0 || item.width == 0
                    ? 168 / 95
                    : item.width! / item.height!,
              ),
            );
          }),
    );
  }
}
