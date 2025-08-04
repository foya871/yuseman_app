// import 'package:yuseman_app/app/model/discover_video_by_tag_cell_model/discover_video_by_tag_cell_model.dart';
import 'package:yuseman_app/model/discover_video_tag_info_model/discover_video_tag_info_model.dart';
import 'package:yuseman_app/model/video_base_model.dart';
import 'package:yuseman_app/routes/routes.dart';
import 'package:yuseman_app/generate/app_image_path.dart';
import 'package:yuseman_app/components/keep_alive_wrapper.dart';
import 'package:yuseman_app/components/no_more/no_data.dart';
import 'package:yuseman_app/components/no_more/no_more.dart';
import 'package:yuseman_app/components/video_item_view.dart';
import 'package:yuseman_app/http/api_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yuseman_app/utils/extension.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

class _DiscoverVideoListByTag extends StatefulWidget {
  const _DiscoverVideoListByTag(
      {super.key, required this.tagsId, required this.sortType});

  final int tagsId;
  final int sortType;

  @override
  State<_DiscoverVideoListByTag> createState() =>
      __DiscoverVideoListByTagState();
}

class __DiscoverVideoListByTagState extends State<_DiscoverVideoListByTag> {
  final _pageSize = 10;

  final PagingController<int, VideoBaseModel> _pagingController =
      PagingController(firstPageKey: 1);

  @override
  void initState() {
    _pagingController.addPageRequestListener((pageKey) {
      _initListData(pageKey);
    });
    super.initState();
  }

  Future _initListData(int pageKey) async {
    final result = await httpInstance.get<VideoBaseModel>(
        url: '/video/queryVideosByTag',
        queryMap: {
          'tagsId': widget.tagsId,
          'sortType': widget.sortType,
          'pageSize': _pageSize,
          'page': pageKey,
        },
        complete: VideoBaseModel.fromJson);

    final isLastPage = result.length < _pageSize;
    if (isLastPage) {
      _pagingController.appendLastPage(result);
    } else {
      final nextPageKey = pageKey + 1;
      _pagingController.appendPage(result, nextPageKey as int?);
    }
  }

  @override
  Widget build(BuildContext context) {
    return KeepAliveWrapper(
      child: RefreshIndicator(
          onRefresh: () => Future.sync(
                () => _pagingController.refresh(),
              ),
          child: PagedListView(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            pagingController: _pagingController,
            builderDelegate: PagedChildBuilderDelegate<VideoBaseModel>(
                noMoreItemsIndicatorBuilder: (_) {
              return const NoMore();
            }, noItemsFoundIndicatorBuilder: (_) {
              return const NoData();
            }, itemBuilder: (context, value, index) {
              return GestureDetector(
                onTap: () {
                  // NavigatorUtils.push(context, VideoDetailPage(videoId: value.videoId));
                  Get.toPlayVideo(videoId: value.videoId!);
                },
                child: VideoItemView(
                  model: value,
                ),
              ).marginTop(8.w);
            }),
          )),
    );
  }
}

class DiscoverVideoTagDetail extends StatefulWidget {
  const DiscoverVideoTagDetail({super.key, required this.tagsId});

  final int tagsId;

  @override
  State<DiscoverVideoTagDetail> createState() => _DiscoverVideoTagDetailState();
}

class _DiscoverVideoTagDetailState extends State<DiscoverVideoTagDetail>
    with SingleTickerProviderStateMixin {
  static const _tabs = [
    {'name': '最新上传', 'sortType': 1},
    {'name': '最多播放', 'sortType': 2},
    {'name': '最多购买', 'sortType': 3},
  ];
  late TabController tabController;

  DiscoverVideoTagInfoModel tagInfo = DiscoverVideoTagInfoModel();

  ValueNotifier<bool> isFavorites = ValueNotifier(false);

  @override
  void initState() {
    tabController = TabController(length: _tabs.length, vsync: this);
    super.initState();
    initData();
  }

  Future initData() async {
    final tagInfo = await httpInstance.get<DiscoverVideoTagInfoModel>(
        url: '/video/getTagsInfo',
        queryMap: {'tagsId': widget.tagsId},
        complete: DiscoverVideoTagInfoModel.fromJson);
    if (tagInfo != null) {
      setState(() {
        this.tagInfo = tagInfo;
        isFavorites.value = tagInfo.isFavorite ?? false;
      });
    }
  }

  //收藏
  void handleSc(bool favorites) async {
    await httpInstance.post(
      url: '/video/favoriteTag',
      body: {
        'tagId': widget.tagsId,
        'type': isFavorites.value == false ? 1 : 0
      },
    );
    isFavorites.value = !favorites;
  }

  Widget buildTabbar() {
    return TabBar(
        labelPadding: EdgeInsets.only(left: 0, right: 40.w),
        tabAlignment: TabAlignment.start,
        isScrollable: true,
        labelColor: const Color(0xffff0331),
        unselectedLabelColor: const Color(0xff333333),
        indicatorColor: Colors.transparent,
        labelStyle: TextStyle(fontSize: 14.w, fontWeight: FontWeight.w600),
        unselectedLabelStyle:
            TextStyle(fontSize: 14.w, fontWeight: FontWeight.w500),
        dividerColor: Colors.transparent,
        controller: tabController,
        indicatorPadding: EdgeInsets.only(bottom: 6.w),
        tabs: _tabs.map((v) => Tab(text: '${v['name']}')).toList());
  }

  Widget buildAction() {
    return Row(
      children: [
        Text(
          '#${tagInfo.fakeWatchTimes}人浏览过',
          style: TextStyle(color: const Color(0xff666666), fontSize: 11.w),
        ).padding(EdgeInsets.only(left: 16.w, right: 22.w)),
        Expanded(
            child: Text(
          '#${tagInfo.fakeFavorites}人进行收藏',
          style: TextStyle(color: const Color(0xff666666), fontSize: 11.w),
        )),
        ValueListenableBuilder(
            valueListenable: isFavorites,
            builder: (context, value, child) {
              return Row(
                children: [
                  Image.asset(
                    value ? AppImagePath.home_sc_y : AppImagePath.home_sc_black,
                    width: 14.w,
                    height: 14.w,
                  ),
                  Padding(padding: EdgeInsets.only(left: 5.w)),
                  Text(
                    '${value ? '已' : ''}收藏',
                    style: TextStyle(
                        fontSize: 11.w,
                        color: value
                            ? const Color(0xffff0331)
                            : const Color(0xff666666)),
                  )
                ],
              ).paddingRight(16.w).onOpaqueTap(() {
                handleSc(value);
              });
            })
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          title: Text(tagInfo.tagsTitle ?? ''),
          elevation: 0,
          scrolledUnderElevation: 0),
      body: NestedScrollView(
        headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
          return <Widget>[
            Container(
              height: 32.w,
              color: const Color(0xfffdeeef),
              child: buildAction(),
            ).sliver,
            SliverAppBar(
              pinned: true,
              title: buildTabbar(),
              elevation: 0,
              leadingWidth: 0,
              shadowColor: Colors.transparent,
              surfaceTintColor: const Color(0xffffffff),
              leading: const SizedBox.shrink(),
            ),
          ];
        },
        body: TabBarView(
          controller: tabController,
          children: _tabs.map((v) {
            return _DiscoverVideoListByTag(
              tagsId: widget.tagsId,
              sortType: v['sortType'] as int,
            );
          }).toList(),
        ),
      ),
    );
  }
}
