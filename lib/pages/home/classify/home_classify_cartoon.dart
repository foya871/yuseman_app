import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:yuseman_app/api/api.dart';
import 'package:yuseman_app/model/classify/classify_models.dart';

import 'package:yuseman_app/model/video_base_model.dart';
import 'package:yuseman_app/routes/routes.dart';
import 'package:yuseman_app/theme/color.dart';
import 'package:yuseman_app/assets/styles.dart';
import 'package:yuseman_app/components/image_view.dart';

import 'package:yuseman_app/components/keep_alive_wrapper.dart';
import 'package:yuseman_app/components/no_more/no_data.dart';
import 'package:yuseman_app/components/no_more/no_more.dart';
import 'package:yuseman_app/http/api_service.dart';
import 'package:yuseman_app/utils/enum.dart';
import 'package:yuseman_app/utils/extension.dart';
import 'package:yuseman_app/utils/utils.dart';
import 'package:yuseman_app/generate/app_image_path.dart';

class HomeClassifyCartoon extends StatefulWidget {
  final int orderType;
  final List<ClassifyModel> classifys;
  const HomeClassifyCartoon({
    super.key,
    required this.orderType,
    required this.classifys,
  });

  @override
  State<StatefulWidget> createState() => _HomeClassifyCartoon();
}

class _HomeClassifyCartoon extends State<HomeClassifyCartoon> {
  ValueNotifier<String> tagsTitle = ValueNotifier('');

  final _pageSize = 48;
  final PagingController<int, VideoBaseModel> _pagingController =
      PagingController(firstPageKey: 1);

  Future _initListData(int pageKey) async {
    final resp = await Api.fetchVideosByTagsTitle(
          tagsTitle: tagsTitle.value,
          page: pageKey,
          pageSize: _pageSize,
          mark: ClassifyMarkEnum.anime,
        ) ??
        [];
    final isLastPage = resp.length < _pageSize;
    if (isLastPage) {
      _pagingController.appendLastPage(resp);
    } else {
      final nextPageKey = pageKey + 1;
      _pagingController.appendPage(resp, nextPageKey as int?);
    }
  }

  void init() {
    tagsTitle.value = widget.classifys.first.tagsTitle;
    _pagingController.addPageRequestListener((pageKey) {
      _initListData(pageKey);
    });
  }

  @override
  void initState() {
    init();

    super.initState();
  }

  Widget buildClassify() {
    return Container(
      width: 81.w,
      padding: EdgeInsets.only(bottom: 34.w),
      margin: EdgeInsets.only(right: 10.w),
      child: SingleChildScrollView(
        child: ValueListenableBuilder(
            valueListenable: tagsTitle,
            builder: (context, value, child) {
              return Column(
                children: widget.classifys.map((v) {
                  return Container(
                    alignment: Alignment.center,
                    margin: EdgeInsets.only(bottom: 8.w),
                    decoration: BoxDecoration(
                        color: COLOR.hexColor(
                            value == v.tagsTitle ? '#36a5e9' : '#fff'),
                        borderRadius: BorderRadius.only(
                            topRight: Radius.circular(
                              15.5.w,
                            ),
                            bottomRight: Radius.circular(15.5.w))),
                    width: 81.w,
                    height: 31.w,
                    child: Text(
                      v.tagsTitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                          color: COLOR
                              .hexColor(value == v.tagsTitle ? '#fff' : '#666'),
                          fontSize: 14.w),
                    ),
                  ).onOpaqueTap(() {
                    if (tagsTitle.value == v.tagsTitle) return;
                    tagsTitle.value = v.tagsTitle;
                    _pagingController.refresh();
                  });
                }).toList(),
              );
            }),
      ),
    );
  }

  Widget buildTag(VideoBaseModel video) {
    List<Widget> children = [];
    List tags =
        video.tagTitles != null ? video.tagTitles!.take(2).toList() : [];
    for (var v in tags) {
      children.add(Container(
        padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 1.w),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(2.w),
          color: COLOR.hexColor('#ffe6d8'),
        ),
        child: Text(
          '$v',
          style: TextStyle(color: COLOR.playerThemColor, fontSize: 10.w),
        ),
      ).marginRight(5.w));
    }
    var time = Utils.formatDuration(1000 * video.playTime!);
    children.add(Text(
      time,
      style: TextStyle(color: COLOR.hexColor('#9f9f9f'), fontSize: 12.w),
    ));
    return Wrap(
      spacing: 5.w,
      children: children,
    );
  }

  Widget _buildBottomRow(VideoBaseModel video) {
    return Container(
      width: 128.w,
      decoration: BoxDecoration(
        image: Styles.gradient.gradientImage,
        borderRadius: Styles.borderRadius.bottom(5.w),
      ),
      height: 38.w,
      padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 5.w),
      alignment: Alignment.bottomCenter,
      child: Row(
        children: [
          Image.asset(
            AppImagePath.icon_play_count,
            width: 13.w,
            height: 12.5,
          ),
          SizedBox(width: 3.w),
          Text(
            Utils.numFmt(video.fakeWatchNum ?? 0),
            style: TextStyle(color: COLOR.white, fontSize: 12.w),
          )
        ],
      ),
    );
  }

  Widget buildCartoonItem(VideoBaseModel video) {
    return Row(
      children: [
        Stack(
          children: [
            Container(
              width: 128.w,
              height: 72.w,
              clipBehavior: Clip.hardEdge,
              decoration:
                  BoxDecoration(borderRadius: BorderRadius.circular(5.w)),
              child: ImageView(video.coverImg![0]),
            ),
            video.videoType == 1
                ? Positioned(
                    right: 0,
                    top: 0,
                    child: Image.asset(
                      AppImagePath.icon_vip,
                      width: 30.w,
                      height: 20.w,
                    ))
                : const SizedBox.shrink(),
            Positioned(left: 0, bottom: 0, child: _buildBottomRow(video))
          ],
        ),
        SizedBox(
          width: 5.w,
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: 143.w,
              child: Text(
                '${video.title}',
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(color: Colors.black, fontSize: 13.w),
              ),
            ),
            SizedBox(
              height: 8.5.w,
            ),
            buildTag(video)
          ],
        )
      ],
    ).onOpaqueTap(() {
      Get.toPlayVideo(videoId: video.videoId!);
    });
  }

  Widget buildList() {
    return KeepAliveWrapper(
        child: RefreshIndicator(
      onRefresh: () => Future.sync(
        () => _pagingController.refresh(),
      ),
      child: PagedListView<int, VideoBaseModel>(
        pagingController: _pagingController,
        builderDelegate: PagedChildBuilderDelegate<VideoBaseModel>(
            noMoreItemsIndicatorBuilder: (_) {
          return const NoMore();
        }, noItemsFoundIndicatorBuilder: (_) {
          return const NoData();
        }, itemBuilder: (context, item, index) {
          return buildCartoonItem(item).paddingBottom(15.w);
        }),
      ),
    ));
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [buildClassify(), Expanded(child: buildList())],
    );
  }
}
