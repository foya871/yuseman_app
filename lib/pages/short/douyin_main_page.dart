/*
 * @Author: wangdazhuang
 * @Date: 2024-11-25 09:26:54
 * @LastEditTime: 2024-12-06 09:08:35
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /yuseman_app/lib/app/pages/short/douyin_main_page.dart
 */
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/pages/short/discover/short_discover_page.dart';
import 'package:yuseman_app/pages/short/short_video_play/short_video_player_controller.dart';
import 'package:yuseman_app/pages/short/short_video_play/short_video_player_page.dart';
import 'package:yuseman_app/components/tab_bar_indicator/easy_bezier_indicator.dart';
import 'package:yuseman_app/utils/extension.dart';
import 'package:yuseman_app/components/app_bar/extend_transparent_app_bar.dart';
import 'package:yuseman_app/theme/color.dart';
import 'dou_yin_main_page_controller.dart';

class DouyinMainPage extends GetView<DouYinMainPageController> {
  const DouyinMainPage({super.key});

  AppBar _buildAppBar() {
    return ExtendTransparentAppBar(
      backColor: COLOR.white,
      title: SizedBox(width: 130.w, child: _buildTabBar()),
      centerTitle: true,
      // actions: [
      //   Obx(() {
      //     return controller.currentIndex.value == 0
      //         ? const ShortVPSelectLineCell(ShortVideoPlayTypeValue.recommend)
      //         : const SizedBox.shrink();
      //   })
      // ],
    );
  }

  Widget _buildTabBar() {
    return TabBar(
      controller: controller.controller,
      tabs: controller.tabs.map((e) => Tab(text: e)).toList(),
      indicator: EasyBezierIndicator(
        color: COLOR.white,
      ),
      dividerColor: Colors.transparent,
      dividerHeight: 0,
      indicatorPadding: EdgeInsets.only(bottom: 5.w),
      labelStyle: TextStyle(
          color: COLOR.white, fontSize: 18.w, fontWeight: FontWeight.bold),
      unselectedLabelStyle:
          TextStyle(color: COLOR.white.withOpacity(0.7), fontSize: 18.w),
      labelPadding: EdgeInsets.zero,
    );
  }

  Widget _buildTabBarView(BuildContext context, {required double topHeight}) {
    return TabBarView(
      controller: controller.controller,
      children: [
        const ShortVideoPlayerPage(type: ShortVideoPlayTypeValue.recommend)
            .keepAlive,
        MediaQuery.removePadding(
          context: context,
          removeTop: true,
          child: ShortDiscoverPage(topHeight: topHeight).keepAlive,
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final appBar = _buildAppBar();
    final topHeight =
        ScreenUtil().statusBarHeight + appBar.preferredSize.height;
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: appBar,
      body: _buildTabBarView(context, topHeight: topHeight),
    );
  }
}
