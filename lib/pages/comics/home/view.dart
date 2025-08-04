import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/modules/comic_category_mark_0_1/view.dart';
import 'package:yuseman_app/modules/comic_list_by_%20category/view.dart';
import 'package:yuseman_app/theme/color.dart';
import 'package:yuseman_app/components/home_comic_enters/view.dart';
import 'package:yuseman_app/components/keep_alive_wrapper.dart';
import 'package:yuseman_app/components/notice_bar/view.dart';
import 'package:yuseman_app/components/tab_bar/easy_tab_bar.dart';
import 'package:yuseman_app/components/search_view.dart';
import 'package:yuseman_app/components/tab_bar/tab_bar_filter.dart';

import 'controller.dart';

class ComicsHomePage extends GetView<ComicsHomeController> {
  const ComicsHomePage({super.key, this.tabIndex = 0});

  final int tabIndex;

  Widget _buildClassMarkIs0_1(
      BuildContext context, int categoryId, int classMark) {
    return ComicCategoryMark01View(
        categoryId: categoryId, classMark: classMark);
  }

  Widget _buildClassMarkIs2(BuildContext context, int categoryId) {
    return TabBarFilter(
        tabs: const ['最新', '推荐', '人气'],
        children: List.generate(3, (filterIndex) {
          return Container(
            padding: EdgeInsets.only(top: 0.w, left: 15.w, right: 15.w),
            // margin: EdgeInsets.only(top: -15.w),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(10.w),
                  topRight: Radius.circular(10.w)),
            ),
            child: KeepAliveWrapper(
              child: ComicListByCategoryView(
                categoryId: categoryId,
                orderType: controller.orderTypes[filterIndex],
              ),
            ),
          );
        }));
  }

  Widget _build0Header() {
    return SliverToBoxAdapter(
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
              topLeft: Radius.circular(10.w), topRight: Radius.circular(10.w)),
        ),
        padding: EdgeInsets.only(top: 19.5.w),
        child: Column(
          children: [
            Padding(
                padding: EdgeInsets.symmetric(horizontal: 38.5.w),
                child: HomeComicEntersView()),
            SizedBox(height: 5.w),
            GetBuilder<ComicsHomeController>(builder: (controller) {
              if (controller.comicMarqueeAnn.isNotEmpty) {
                return NoticeBar(
                    messages: controller.comicMarqueeAnn
                        .map((e) => e.content ?? '')
                        .toList());
              }
              return const SizedBox.shrink();
            }),
            SizedBox(height: 15.w),
          ],
        ),
      ),
    );
  }

  Widget _buildWrap(Widget child, int classMark) {
    return KeepAliveWrapper(
      child: NestedScrollView(
        headerSliverBuilder: (context, innerBoxIsScrolled) {
          if (classMark == 0) {
            return [
              _build0Header(),
            ];
          }

          if (classMark == 1) {
            return [
              SliverToBoxAdapter(
                child: Container(
                  height: 10.w,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(10.w),
                        topRight: Radius.circular(10.w)),
                  ),
                ),
              )
            ];
          }

          return [];
        },
        body: Container(
          color: Colors.white,
          // padding: EdgeInsets.only(top: 15.w),
          child: child,
        ),
      ),
    );
  }

  Widget _buildTabBarView(BuildContext context, int index) {
    return TabBarView(
        controller: controller.tabController,
        children: List.generate(controller.tabs.length, (index) {
          final classify = controller.classifys[index];
          final classMark = classify.classMark ?? 0;
          final categoryId = classify.categoryId ?? 0;

          /// classMark
          /// 0-首页 1-频道 2-普通
          /// 0,1 主题都是频道,
          /// 2, 就是列表了,根据分类拉的
          switch (classMark) {
            case 0:
              return _buildWrap(
                  _buildClassMarkIs0_1(context, categoryId, classMark),
                  classMark);
            case 1:
              return _buildWrap(
                  _buildClassMarkIs0_1(context, categoryId, classMark),
                  classMark);
            default:
              return _buildWrap(
                  _buildClassMarkIs2(context, categoryId), classMark);
          }
        }));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // backgroundColor: Colors.white,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        elevation: 0,
        titleSpacing: 0,
        title: Obx(() => controller.tabIsInIt.value
            ? EasyTabBar(
                    tabController: controller.tabController,
                    tabs: controller.tabs)
                .marginOnly(left: 5.w)
            : const SizedBox.shrink()),
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(40.w),
          child: SearchView(
            fillColor: COLOR.color_36274e,
            margin: EdgeInsets.only(
              left: 15.w,
              right: 15.w,
              bottom: 15.w,
            ),
          ),
        ),
      ),
      body: Obx(() => controller.tabIsInIt.value
          ? _buildTabBarView(context, controller.tabs.length)
          : const SizedBox.shrink()),
    );
  }
}
