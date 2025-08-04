import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/pages/forbidden/controllers/forbidden_community_page_controller.dart';
import 'package:yuseman_app/pages/forbidden/views/forbidden_community_list_page.dart';
import 'package:yuseman_app/theme/color.dart';
import 'package:yuseman_app/components/ad_banner/ad_banner.dart';
import 'package:yuseman_app/components/tab_bar_indicator/easy_fixed_indicator.dart';
import 'package:yuseman_app/utils/enum.dart';
import 'package:yuseman_app/utils/extension.dart';
import 'package:yuseman_app/generate/app_image_path.dart';

class ForbiddenCommunityPage extends StatelessWidget {
  ForbiddenCommunityPage({super.key});

  final controller = Get.put(ForbiddenCommunityPageController());

  Widget _buildTabBar() {
    final tabs = controller.tabs.asMap().entries.map((e) {
      return Tab(
        child: Container(
          width: 75.w,
          height: 30.w,
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage(controller.selectedIndex.value == e.key
                  ? AppImagePath.community_tab_selected
                  : AppImagePath.community_transparent),
              fit: BoxFit.fill,
            ),
          ),
          alignment: Alignment.center,
          padding: EdgeInsets.only(bottom: 5.w),
          child: Center(
            child: Text(
              e.value.name ?? '',
              style: TextStyle(
                color: controller.selectedIndex.value == e.key
                    ? COLOR.color_1a1d29
                    : COLOR.color_d3d3d3,
                fontSize: 15.w,
              ),
            ),
          ),
        ),
      );
    }).toList();
    return Container(
      alignment: Alignment.centerLeft,
      child: TabBar(
        controller: controller.tabController,
        tabAlignment: TabAlignment.start,
        tabs: tabs,
        isScrollable: true,
        dividerHeight: 0,
        indicator: EasyFixedIndicator(
          width: 0.w,
          height: 0.w,
        ),
        labelPadding: EdgeInsets.only(right: 10.w),
        overlayColor: WidgetStateProperty.all(Colors.transparent),
      ),
    );
  }

  Widget _buildTabBarView() {
    return TabBarView(
      controller: controller.tabController,
      children: controller.tabs.map((v) {
        return initTemplate(
          v.name ?? '',
        );
      }).toList(),
    );
  }

  Widget initTemplate(String name) {
    return ForbiddenCommunityListPage(
      topic: name,
    );
  }

  @override
  Widget build(BuildContext context) {
    return NestedScrollView(
      headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
        return <Widget>[
          const AdBanner(adress: AdPlaceNameEnum.INDEXBANNER)
              .marginOnly(left: 15.w, top: 15.w, right: 15.w)
              .sliver,
        ];
      },
      body: Column(
        children: <Widget>[
          Obx(() {
            return controller.tabs.isNotEmpty
                ? _buildTabBar().marginOnly(left: 15.w, top: 10.w)
                : const SizedBox.shrink();
          }),
          Obx(() {
            return controller.tabs.isNotEmpty
                ? Expanded(child: _buildTabBarView())
                : const SizedBox.shrink();
          }),
        ],
      ),
    );
  }
}
