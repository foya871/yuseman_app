/*
 * @Author: wangdazhuang
 * @Date: 2024-12-09 20:07:56
 * @LastEditTime: 2025-03-14 11:31:57
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /yuseman_app/lib/app/pages/main/views/tabs/bottom_tab2.dart
 */
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/theme/color.dart';

import 'package:yuseman_app/components/base_page/base_error_widget.dart';
import 'package:yuseman_app/components/base_page/base_loading_widget.dart';
import 'package:yuseman_app/components/no_more/no_data.dart';
import 'package:yuseman_app/components/search_view.dart';
import 'package:yuseman_app/components/tab_bar/easy_tab_bar.dart';
import 'package:yuseman_app/utils/extension.dart';
import 'package:yuseman_app/pages/shi_pin/common/shi_pin_tab/shi_pin_tab_factory.dart';
import 'package:yuseman_app/pages/main/controllers/shi_pin_tab_controller.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BottomTab2 extends GetView<ShiPinTabController> {
  const BottomTab2({super.key});

  Widget _buildTabBar() {
    return EasyTabBar(
      tabs: controller.classifyList
          .map((e) => Tab(text: e.classifyTitle))
          .toList(),
    );
  }

  Widget _buildTabBarView() {
    final views = controller.classifyList
        .map((e) => Container(
            color: Colors.white, child: ShiPinTabFactory.create(e).keepAlive))
        .toList();
    return TabBarView(children: views);
  }

  Widget _buildBody() {
    return DefaultTabController(
      length: controller.classifyList.length,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildTabBar().marginHorizontal(5.w),
          const SearchView(),
          SizedBox(height: 15.w),
          Expanded(child: _buildTabBarView()),
          Container(
            color: COLOR.white,
            height: ScreenUtil().bottomBarHeight,
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        top: true,
        bottom: false,
        child: controller.obx(
          (_) => _buildBody(),
          onLoading: const BaseLoadingWidget(),
          onEmpty: NoData.reload(onTap: controller.fetchClassify),
          onError: (_) => BaseErrorWidget(onTap: controller.fetchClassify),
        ),
      ),
    );
  }
}
