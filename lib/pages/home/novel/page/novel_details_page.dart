import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/model/novel/novel_details_model.dart';
import 'package:yuseman_app/pages/home/novel/page/novel_comment_page.dart';
import 'package:yuseman_app/pages/home/novel/page/novel_recommend_page.dart';
import 'package:yuseman_app/routes/routes.dart';
import 'package:yuseman_app/routes/routes_parameters_jump.dart';
import 'package:yuseman_app/theme/color.dart';
import 'package:yuseman_app/components/image_view.dart';
import 'package:yuseman_app/components/keep_alive_wrapper.dart';
import 'package:yuseman_app/components/tab_bar/easy_tab_bar.dart';
import 'package:yuseman_app/components/text_view.dart';
import 'package:yuseman_app/utils/extension.dart';
import 'package:yuseman_app/utils/utils.dart';
import 'package:yuseman_app/generate/app_image_path.dart';

import 'package:yuseman_app/components/common_permission_alert.dart';
import 'package:yuseman_app/model/common_tag_model.dart';
import '../controller/novel_details_page_controller.dart';
import 'novel_catalog_dialog_view.dart';

class NovelDetailsPage extends StatefulWidget {
  const NovelDetailsPage({super.key});

  @override
  State<NovelDetailsPage> createState() => _NovelDetailsPageState();
}

class _NovelDetailsPageState extends State<NovelDetailsPage> {
  final controller = Get.find<NovelDetailsPageController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR.white,
      body: _buildBodyView(context),
    );
  }

  _buildBodyView(context) {
    return Column(
      children: [
        Expanded(
          child: NestedScrollView(
            headerSliverBuilder:
                (BuildContext context, bool innerBoxIsScrolled) {
              controller.isTabBarPinned.value = innerBoxIsScrolled;
              return [
                SliverAppBar(
                  iconTheme: const IconThemeData(color: COLOR.white),
                  actions: [
                    IconButton(
                      onPressed: () {
                        Get.toShare();
                      },
                      icon: ImageView(
                        AppImagePath.icons_share_white,
                        width: 20.w,
                        height: 20.w,
                      ),
                    ),
                  ],
                ),
                SliverToBoxAdapter(
                  child: _buildNovelInfoView(),
                ),
                SliverAppBar(
                  automaticallyImplyLeading: false,
                  elevation: 0,
                  shadowColor: COLOR.transparent,
                  foregroundColor: COLOR.transparent,
                  titleSpacing: 7.w,
                  backgroundColor: COLOR.white,
                  centerTitle: false,
                  pinned: true,
                  primary: innerBoxIsScrolled,
                  title: EasyTabBar(
                    tabController: controller.tabController,
                    tabs: controller.tabs,
                    labelStyle: TextStyle(
                      fontSize: 16.w,
                      color: COLOR.color_ff813e,
                      fontWeight: FontWeight.w500,
                    ),
                    unselectedLabelStyle: TextStyle(
                      fontSize: 15.w,
                      color: COLOR.color_9f9f9f,
                    ),
                    labelColor: COLOR.color_ff813e,
                    indicatorColor: COLOR.color_ff813e,
                  ),
                ),
              ];
            },
            body: TabBarView(
              controller: controller.tabController,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                KeepAliveWrapper(
                  child: NovelRecommendPage(
                    fictionId: controller.fictionId,
                    onTapItem: (itemFictionId) {
                      Get.offNamed(
                        Routes.home_novel_details,
                        arguments: {
                          'fictionId': itemFictionId,
                        },
                        preventDuplicates: false,
                      );
                    },
                  ),
                ),
                KeepAliveWrapper(
                    child: NovelCommentPage(fictionId: controller.fictionId)),
              ],
            ),
          ),
        ),
        Obx(() => controller.tabIndex.value == 0
            ? _buildFloatingBottonView()
            : const SizedBox.shrink())
      ],
    );
  }

  _buildNovelInfoView() {
    return Container(
      height: 292.w,
      color: COLOR.white,
      child: Stack(
        children: [
          //背景
          Positioned(
            top: 0.w,
            left: 0,
            right: 0,
            child: Container(
              height: 189.w,
              color: COLOR.color_1a1d29,
            ),
          ),
          //小说简介信息
          Obx(() => _buildNovelDetailsView(controller.novelDetails.value)),
          //小说封面图
          Positioned(
            top: 5.w,
            right: 30.w,
            child: Obx(() => ImageView(
                  controller.novelDetails.value.coverImg ?? "",
                  width: 108.w,
                  height: 151.w,
                  borderRadius: BorderRadius.circular(5.w),
                )),
          )
        ],
      ),
    );
  }

  _buildNovelDetailsView(NovelDetailsModel model) {
    return Positioned(
      left: 15.w,
      right: 15.w,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 15.w),
          Padding(
            padding: EdgeInsets.only(left: 15.w),
            child: TextView(
              model.fictionTitle ?? "",
              textSize: 18.w,
              textColor: COLOR.white,
            ),
          ),
          SizedBox(height: 5.w),
          Padding(
            padding: EdgeInsets.only(left: 15.w),
            child: ImageView(
              AppImagePath.vip_free_watch,
              width: 78.w,
              height: 20.w,
              fit: BoxFit.fill,
            ),
          ),
          SizedBox(height: 15.w),
          //小说简介
          _buildNovelIntroductionView(model),
        ],
      ),
    );
  }

  ///小说简介
  _buildNovelIntroductionView(NovelDetailsModel model) {
    return Container(
      height: 210.w,
      padding: EdgeInsets.all(15.w),
      decoration: BoxDecoration(
        color: COLOR.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(10.w),
          topRight: Radius.circular(10.w),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10.w,
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Obx(() => TextView(
                    controller.isEnd.value
                        ? "已完结·共${controller.chapters.length}话"
                        : "连载中·更新${controller.chapterNewNum}话",
                    textSize: 12.w,
                    textColor:
                        // index % 5 == 0 ? COLOR.color_36a5e9 :
                        COLOR.color_ff813e,
                  )),
              SizedBox(width: 15.w),
              Container(
                decoration: BoxDecoration(
                  color: COLOR.color_f5f5f5, //连载
                  borderRadius: BorderRadius.circular(2.w),
                ),
                padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 2.w),
                child: TextView(
                  "${Utils.numFmt(model.fakeWatchTimes ?? 0)}人观看",
                  textSize: 12.w,
                  textColor: COLOR.color_7b808e,
                ),
              ),
            ],
          ),
          SizedBox(height: 12.w),
          Row(
            children: [
              TextView(
                "作者：",
                textSize: 12.w,
                textColor: COLOR.color_9f9f9f,
              ),
              SizedBox(width: 5.w),
              TextView(
                model.authorName ?? "佚名",
                textSize: 12.w,
                textColor: COLOR.color_1a1d29,
              ),
            ],
          ),
          SizedBox(height: 20.w),
          Expanded(
            child: SizedBox(
              width: double.infinity,
              child: TextView(
                model.info ?? "",
                textSize: 12.w,
                textColor: COLOR.color_1a1d29,
                textAlign: TextAlign.start,
                maxLines: 4,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
          SizedBox(height: 10.w),
          //标签
          Container(
            height: 28.w,
            alignment: Alignment.centerLeft,
            child: ListView.builder(
              shrinkWrap: true,
              padding: EdgeInsets.zero,
              scrollDirection: Axis.horizontal,
              itemCount: model.tagList?.length ?? 0,
              itemBuilder: (BuildContext context, int index) {
                return _buildItemTagView(model.tagList?[index]);
              },
            ),
          ),
        ],
      ),
    );
  }

  _buildItemTagView(CommonTagModel? tag) {
    return Container(
      height: 27.w,
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.w),
      margin: EdgeInsets.only(right: 10.w),
      decoration: BoxDecoration(
        color: COLOR.white, //连载
        borderRadius: BorderRadius.circular(5.w),
        border: Border.all(color: COLOR.color_36a5e9, width: 1.w),
      ),
      child: TextView(
        tag?.title ?? "",
        textSize: 12.w,
        textColor: COLOR.color_36a5e9,
      ),
    ).onTap(() {
      Get.toNovelTags(tagId: tag?.tagId ?? 0, tagName: tag?.title ?? "");
    });
  }

  _buildFloatingBottonView() {
    return Container(
      height: 60.w,
      color: COLOR.white,
      padding: EdgeInsets.symmetric(horizontal: 15.w),
      margin: EdgeInsets.only(bottom: kIsWeb ? 19.w : 0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ImageView(
                AppImagePath.home_novel_catalog,
                width: 22.w,
                height: 22.w,
              ),
              TextView(
                "目录",
                textSize: 12.w,
                textColor: COLOR.black,
              ),
            ],
          ).onTap(() {
            Get.bottomSheet(
              isScrollControlled: true,
              NovelCatalogDialogView(
                chapters: controller.chapters,
                currentChapterIndex: -1,
                onTapItem: (chapterIndex) {
                  Get.back();
                  if (controller.userService.isVIP) {
                    Get.toNovelReadContent(
                        fictionId: controller.fictionId, chapterIndex: 0);
                  } else {
                    permissionToast(
                      Get.context!,
                      desc: "",
                      info: '成为VIP观看该小说',
                      oktitle: '开通会员',
                      okAction: () => Get.toVip(),
                    );
                  }
                },
              ),
            );
          }),
          const Expanded(child: SizedBox.shrink()),
          Container(
            width: 100.w,
            height: 40.w,
            decoration: BoxDecoration(
              color: COLOR.white,
              borderRadius: BorderRadius.circular(20.w),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 10.w,
                ),
              ],
            ),
            alignment: Alignment.center,
            child: Obx(() => TextView(
                  controller.isFavorited.value ? "已收藏" : "收藏",
                  textSize: 15.w,
                  textColor: controller.isFavorited.value
                      ? COLOR.color_9f9f9f
                      : COLOR.black,
                )),
          ).onTap(() {
            controller.novelFavoriteOrCancel();
          }),
          SizedBox(width: 15.w),
          Container(
            width: 100.w,
            height: 40.w,
            decoration: BoxDecoration(
              color: COLOR.color_FF776A,
              borderRadius: BorderRadius.circular(20.w),
              boxShadow: [
                BoxShadow(
                  color: COLOR.color_ec613c_52,
                  blurRadius: 10.w,
                ),
              ],
            ),
            alignment: Alignment.center,
            child: TextView(
              "开始阅读",
              textSize: 15.w,
              textColor: COLOR.white,
            ),
          ).onTap(() {
            if (controller.userService.isVIP) {
              Get.toNovelReadContent(
                  fictionId: controller.fictionId, chapterIndex: 0);
            } else {
              permissionToast(
                Get.context!,
                desc: "",
                info: '成为VIP观看该小说',
                oktitle: '开通会员',
                okAction: () => Get.toVip(),
              );
            }
          }),
        ],
      ),
    );
  }
}
