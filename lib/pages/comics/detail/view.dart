import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
// import 'package:yuseman_app/app/pages/comics/play/view.dart';
import 'package:yuseman_app/modules/comic_chapters_menu/view.dart';
import 'package:yuseman_app/modules/comic_detail_comment/comment_editing.dart';
import 'package:yuseman_app/modules/comic_detail_comment/view.dart';
import 'package:yuseman_app/modules/comic_list_by_recommend/view.dart';
import 'package:yuseman_app/routes/routes.dart';
import 'package:yuseman_app/routes/routes_parameters_jump.dart';
import 'package:yuseman_app/components/base_page/base_loading_widget.dart';
// import 'package:yuseman_app/components/dialog.dart';
import 'package:yuseman_app/components/image_view.dart';
import 'package:yuseman_app/components/keep_alive_wrapper.dart';
import 'package:yuseman_app/components/tab_bar/easy_tab_bar.dart';
import 'package:yuseman_app/utils/utils.dart';

import 'controller.dart';

class ComicDetailPage extends StatefulWidget {
  const ComicDetailPage({super.key});

  @override
  State<ComicDetailPage> createState() => _ComicDetailPageState();
}

class _ComicDetailPageState extends State<ComicDetailPage>
    with SingleTickerProviderStateMixin {
  final controller = Get.find<ComicDetailController>();

  final ScrollController _scrollController = ScrollController();

  late TabController tabController;

  double _scrollPosition = 0;

  double expandedHeight = 121.5.w + 250.w;

  get isShowTitle => _scrollPosition > expandedHeight;

  String chapterMenuDialogTag =
      'dialog_${DateTime.now().millisecondsSinceEpoch}_tag';

  @override
  void initState() {
    super.initState();

    ever(controller.loading, (v) {
      setState(() {});
    });

    tabController = TabController(length: 2, vsync: this);
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    tabController.dispose();

    super.dispose();
  }

  void _onScroll() {
    // 这里可以处理滑动事件
    _scrollPosition = _scrollController.position.pixels;
    setState(() {});
  }

  void _onCloseMenu() {
    SmartDialog.dismiss(tag: chapterMenuDialogTag);
  }

  void _onTapMenu() {
    SmartDialog.show(
      builder: (context) {
        return Obx(() {
          return ComicChaptersMenuView(
            tag: chapterMenuDialogTag,
            comicId: controller.comicDetail.value?.comicsId ?? 0,
            close: _onCloseMenu,
          );
        });
      },
      alignment: Alignment.bottomCenter,
      tag: chapterMenuDialogTag,
    );
  }

  Widget _buildTitleAndWatchInfo() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Obx(() {
          return Text(
            "${controller.comicDetail.value?.comicsTitle}",
            style: TextStyle(fontSize: 18.w, fontWeight: FontWeight.w600),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          );
        }),
        SizedBox(
          height: 5.w,
        ),
        Obx(() {
          return Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              if (controller.comicDetail.value?.watchCondition != null &&
                  controller.comicDetail.value?.watchCondition == 1)
                Padding(
                  padding: EdgeInsets.only(right: 10.w),
                  child: ImageView(
                    'assets/comics/ic_comic_vip_free.png',
                    width: 78.w,
                    height: 20.w,
                  ),
                ),
              Container(
                height: 20.w,
                padding: EdgeInsets.symmetric(
                  horizontal: 5.w,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xffF5F5F5),
                  borderRadius: BorderRadius.circular(3.w),
                ),
                child: Text(
                    "${Utils.numFmt(controller.comicDetail.value?.fakeWatchTimes ?? 0)}次观看"),
              )
            ],
          );
        })
      ],
    );
  }

  Widget _buildScoredInfo() {
    return GestureDetector(
      onTap: () {
        Get.toComicScored(comicId: controller.comicDetail.value?.comicsId ?? 0);
      },
      child: Padding(
        padding: EdgeInsets.only(left: 10.w),
        child: Obx(() {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    '${controller.comicDetail.value?.score ?? '-'}',
                    style: TextStyle(
                      fontSize: 25.w,
                      color: const Color(0xffff776a),
                      fontFamily: "DingTalkJinBuTi",
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Icon(
                    Icons.chevron_right_outlined,
                    size: 18.w,
                    color: const Color(0xffff776a),
                  )
                ],
              ),
              Row(
                children: List.generate(
                    5,
                    (index) => Icon(Icons.star,
                        size: 7.w,
                        color: index <=
                                (controller.comicDetail.value?.starRating ?? 0)
                            ? const Color(0xffff776a)
                            : const Color(0xff000000))),
              ),
              Text(
                '${Utils.numFmt(controller.comicDetail.value?.fakeReviewCount ?? 0)}人评分',
                style: TextStyle(
                  fontSize: 10.w,
                  color: const Color(0xff7b808e),
                ),
              )
            ],
          );
        }),
      ),
    );
  }

  Widget _buildTag(int index) {
    var tag = controller.comicDetail.value?.tagList?[index];

    if (tag == null) {
      return Container();
    }

    return GestureDetector(
      onTap: () {
        Get.toComicListByTag(tagId: tag.tagId ?? 0, tagName: tag.title ?? '');
      },
      child: Padding(
        padding: EdgeInsets.only(right: 10.w),
        child: Container(
          padding: EdgeInsets.symmetric(
            horizontal: 10.w,
            vertical: 5.w,
          ),
          decoration: BoxDecoration(
            // color: const Color(0xff36a5e9),
            borderRadius: BorderRadius.circular(5.w),
            border: Border.all(
              color: const Color(0xff36a5e9),
              width: 0.5.w,
            ),
          ),
          child: Text(
            controller.comicDetail.value?.tagList?[index].title ?? '',
            style: TextStyle(
              fontSize: 10.w,
              color: const Color(0xff36a5e9),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildComicBaseInfo() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(child: _buildTitleAndWatchInfo()),
            Container(
              width: 0.5.w,
              height: 40.w,
              color: const Color(0xffd6d6d6),
            ),
            _buildScoredInfo()
          ],
        ),
        // SizedBox(
        //   height: 15.w,
        // ),
        SizedBox(
          width: double.infinity,
          child: Obx(() {
            return Text(
              "${controller.comicDetail.value?.info}",
              style: TextStyle(
                fontSize: 12.w,
                color: const Color(0xff1a1d29),
              ),
              textAlign: TextAlign.left,
              maxLines: 5,
              overflow: TextOverflow.ellipsis,
            );
          }),
        ),

        Obx(() {
          return SizedBox(
            width: double.infinity,
            child: Text(
              '连载中·更新${controller.comicDetail.value?.chapterNewNum ?? '-'}话',
              style: TextStyle(fontSize: 12.w, color: const Color(0xffff813e)),
            ),
          );
        }),

        Obx(() {
          return SizedBox(
            width: double.infinity,
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: List.generate(
                    controller.comicDetail.value?.tagList?.length ?? 0,
                    (index) => _buildTag(index)),
              ),
            ),
          );
        }),

        Obx(() {
          return Row(
            children: [
              Text(
                '作者：',
                style:
                    TextStyle(fontSize: 12.w, color: const Color(0xff9f9f9f)),
              ),
              Text(
                '${controller.comicDetail.value?.authorName}',
                style:
                    TextStyle(fontSize: 12.w, color: const Color(0xff1a1d29)),
              ),
            ],
          );
        })
      ],
    );
  }

  Widget _buildSliverAppBar() {
    return SliverAppBar(
      shadowColor: Colors.transparent,
      expandedHeight: expandedHeight,
      title: Text(
        controller.comicDetail.value?.comicsTitle ?? '',
        style: TextStyle(
          fontSize: 16.w,
          fontWeight: FontWeight.w600,
          color: isShowTitle ? const Color(0xff000000) : Colors.transparent,
        ),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      flexibleSpace: FlexibleSpaceBar(
        collapseMode: CollapseMode.parallax,
        background: Column(
          children: [
            Container(
              width: 375.w,
              // height: 254.w,
              height: expandedHeight,
              color:
                  !isShowTitle ? const Color(0xffffffff) : Colors.transparent,
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  ImageView(
                    controller.comicDetail.value?.backImg ?? '',
                    width: double.infinity,
                    height: double.infinity,
                  ),
                  Positioned(
                    left: 0,
                    right: 0,
                    bottom: 0,
                    top: 0,
                    child: Container(
                      width: double.infinity,
                      height: double.infinity,
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Color.fromRGBO(255, 255, 255, 0), // 透明
                            Color(0xFFFFFFFF), // 白色
                          ],
                          stops: [0.52, 1], // 设置渐变停止点
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    width: 345.w,
                    height: 254.w,
                    // bottom: -157.w,
                    bottom: 0,
                    left: (MediaQuery.of(context).size.width - 345.w) / 2,
                    child: Container(
                      width: double.infinity,
                      height: double.infinity,
                      padding: EdgeInsets.symmetric(
                          horizontal: 15.w, vertical: 15.w),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10.w),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1), // 阴影颜色
                            blurRadius: 10, // 模糊半径
                            spreadRadius: 0, // 扩散半径
                            offset: const Offset(0, 0), // 阴影偏移
                          ),
                        ],
                      ),
                      child: _buildComicBaseInfo(),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      backgroundColor:
          isShowTitle ? const Color(0xffffffff) : Colors.transparent,
      foregroundColor:
          isShowTitle ? const Color(0xffffffff) : Colors.transparent,
      elevation: 0,
      pinned: true,
      floating: true,
      // snap: true,
      actions: [
        IconButton(
          onPressed: () {
            Get.toShare();
          },
          icon: Icon(
            Icons.share_outlined,
            size: 22.w,
            color:
                isShowTitle ? const Color(0xff000000) : const Color(0xffffffff),
          ),
        ),
      ],
    );
  }

  Widget _buildFixedBottomAboutComicActions() {
    return Container(
      padding: EdgeInsets.only(top: 5.w, bottom: 5.w),
      decoration: BoxDecoration(
        color: const Color(0xffffffff),
        border: Border(
            top: BorderSide(color: const Color(0xffe3e3e3), width: 0.5.w)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: EdgeInsets.only(left: 15.w),
            child: GestureDetector(
              onTap: () {
                _onTapMenu();
              },
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 4.w),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Image.asset(
                      "assets/comics/ic_menu.png",
                      width: 22.w,
                      height: 22.w,
                    ),
                    SizedBox(
                      height: 1.w,
                    ),
                    Text(
                      "目录",
                      style: TextStyle(
                          fontSize: 12.w, color: const Color(0xff000000)),
                      textAlign: TextAlign.center,
                    )
                  ],
                ),
              ),
            ),
          ),
          Row(
            children: [
              GestureDetector(onTap: () {
                controller.onAboutLike();
              }, child: Obx(() {
                return Image.asset(
                  controller.comicDetail.value?.isLike == true
                      ? "assets/comics/ic_fav_1.png"
                      : "assets/comics/bg_fav.png",
                  width: 130.w * 0.9,
                  height: 70.w * 0.9,
                );
              })),
              GestureDetector(
                  onTap: () {
                    if (controller.comicDetail.value?.comicsId != null) {
                      Get.toComicPlay(
                        comicsId: controller.comicDetail.value!.comicsId!,
                      );
                    }
                  },
                  child: Image.asset(
                    "assets/comics/bg_read.png",
                    width: 130.w * 0.9,
                    height: 70.w * 0.9,
                  ))
            ],
          )
        ],
      ),
    );
  }

  Widget _buildFixedBottom() {
    return SizedBox(
      height: 80.w,
      width: double.infinity,
      child: TabBarView(controller: tabController, children: [
        _buildFixedBottomAboutComicActions(),
        Container(
          decoration: BoxDecoration(
            color: const Color(0xffffffff),
            border: Border(
              top: BorderSide(color: const Color(0xffe3e3e3), width: 0.5.w),
            ),
          ),
          padding: EdgeInsets.only(
            left: 16.w,
            right: 16.w,
            // top: 10.w,
          ),
          child: const CommentEditingView(),
        )
      ]),
    );
  }

  Widget _buildRecommendTabView() {
    return Obx(() {
      return controller.comicDetail.value?.comicsId != null
          ? ComicListByRecommendView(
              comicId: controller.comicDetail.value?.comicsId ?? 0,
            )
          : Container();
    });
  }

  Widget _buildCommmentTabView() {
    return Obx(() {
      return ComicDetailCommentView(
        comicId: controller.comicDetail.value?.comicsId ?? 0,
      );
    });
  }

  Widget _buildNestedScrollView() {
    return NestedScrollView(
        controller: _scrollController,
        headerSliverBuilder: (context, innerBoxIsScrolled) => [
              _buildSliverAppBar(),
            ],
        body: Column(children: [
          Expanded(
              child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: EdgeInsets.only(right: 15.0.w, left: 5.0.w),
                child: EasyTabBar(
                  tabController: tabController,
                  labelColor: const Color(0xffff813e),
                  indicatorColor: const Color(0xffff813e),
                  paddingOnlyRight: 0,
                  tabs: const [
                    Tab(text: '推荐'),
                    Tab(text: '互动点评'),
                  ],
                ),
              ),
              Expanded(
                child: Padding(
                  padding: EdgeInsets.only(left: 15.w, right: 15.w, top: 6.w),
                  child: TabBarView(
                    controller: tabController,
                    children: [
                      KeepAliveWrapper(child: _buildRecommendTabView()),
                      KeepAliveWrapper(child: _buildCommmentTabView())
                    ],
                  ),
                ),
              )
            ],
          )),
          _buildFixedBottom(),
        ]));
  }

  @override
  Widget build(BuildContext context) {
    if (controller.loading.value) return const BaseLoadingWidget();
    return Scaffold(
      backgroundColor: const Color(0xffffffff),
      body: _buildNestedScrollView(),
    );
  }
}
