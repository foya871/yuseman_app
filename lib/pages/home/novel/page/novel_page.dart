/*
 * @Author: wangdazhuang
 * @Date: 2024-12-04 19:01:44
 * @LastEditTime: 2025-03-14 11:38:22
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /yuseman_app/lib/app/pages/home/novel/page/novel_page.dart
 */
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/pages/home/novel/controller/novel_page_controller.dart';
import 'package:yuseman_app/pages/home/novel/page/novel_tab_list_page.dart';
import 'package:yuseman_app/components/keep_alive_wrapper.dart';
import 'package:yuseman_app/components/search_view.dart';
import 'package:yuseman_app/components/tab_bar/easy_tab_bar.dart';
import 'package:yuseman_app/components/tab_bar/tab_bar_filter.dart';

import '../../../../theme/color.dart';

class NovelPage extends GetView<NovelPageController> {
  const NovelPage({super.key});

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
                    tabs: controller.tabs)
                .marginOnly(left: 5.w)
            : const SizedBox.shrink()),
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(40.w),
          child: SearchView(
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
              children: _buildTabViews(controller.tabs.length))
          : const SizedBox.shrink()),
    );
  }

  List<Widget> _buildTabViews(int length) {
    return List.generate(length, (index) {
      return TabBarFilter(
        tabs: const ["最新", "推荐", "人气"],
        children:
            _buildTabViewItemPages(controller.classifys[index].tagId ?? 0),
      );
    });
  }

  List<Widget> _buildTabViewItemPages(int tabIndex) {
    return List.generate(3, (filterIndex) {
      return KeepAliveWrapper(
        child: NovelTabListPage(
          categoriesIndex: tabIndex,
          filterIndex: filterIndex,
        ),
      );
    });
  }
}
