/*
 * @Author: wangdazhuang
 * @Date: 2024-12-04 19:01:44
 * @LastEditTime: 2025-03-14 11:37:57
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /yuseman_app/lib/app/pages/home/anime/views/anime_home_page.dart
 */
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:yuseman_app/components/search_view.dart';
import 'package:yuseman_app/components/tab_bar/easy_tab_bar.dart';
import 'package:yuseman_app/utils/extension.dart';
import 'package:yuseman_app/theme/color.dart';
import 'package:yuseman_app/pages/shi_pin/common/shi_pin_tab/shi_pin_tab_factory.dart';
import '../controllers/anime_home_page_controller.dart';

class AnimeHomePage extends GetView<AnimeHomePageController> {
  const AnimeHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        elevation: 0,
        titleSpacing: 0,
        title: Obx(() => controller.tabIsInIt.value
            ? EasyTabBar(
                    tabController: controller.tabController,
                    tabs: controller.classifyList
                        .map((e) => Tab(text: e.classifyTitle))
                        .toList())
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
          ? TabBarView(
              controller: controller.tabController,
              children: controller.classifyList
                  .map((e) => ShiPinTabFactory.create(e).keepAlive)
                  .toList())
          : const SizedBox.shrink()),
    );
  }
}
