import 'package:yuseman_app/pages/community/controllers/community_recommend_page_controller.dart';
import 'package:yuseman_app/pages/community/views/community_list_page.dart';
import 'package:yuseman_app/pages/community/views/community_release_view.dart';
import 'package:yuseman_app/pages/community/views/custom_tab_view.dart';
import 'package:yuseman_app/components/ad_banner/ad_banner.dart';
import 'package:yuseman_app/utils/enum.dart';
import 'package:yuseman_app/utils/extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class CommunityRecommendPage extends StatelessWidget {
  CommunityRecommendPage({
    super.key,
    required this.classifyId,
  });

  final int classifyId;

  final controller = Get.put(CommunityRecommendPageController());

  Widget _buildTabBar() {
    return SliverAppBar(
      pinned: true,
      title: Row(
        children: <Widget>[
          Obx(() {
            return CustomTabView(
              text: controller.tabs[0].name ?? '',
              isSelected: controller.selectedIndex.value == 0,
            ).onOpaqueTap(() {
              controller.setSelectedIndex(0);
            });
          }),
          Obx(() {
            return CustomTabView(
              text: controller.tabs[1].name ?? '',
              isSelected: controller.selectedIndex.value == 1,
            ).marginOnly(left: 10.w).onOpaqueTap(() {
              controller.setSelectedIndex(1);
            });
          }),
          Obx(() {
            return CustomTabView(
              text: controller.tabs[2].name ?? '',
              isSelected: controller.selectedIndex.value == 2,
            ).marginOnly(left: 10.w).onOpaqueTap(() {
              controller.setSelectedIndex(2);
            });
          }),
          Obx(() {
            return CustomTabView(
              text: controller.tabs[3].name ?? '',
              isSelected: controller.selectedIndex.value == 3,
            ).marginOnly(left: 10.w).onOpaqueTap(() {
              controller.setSelectedIndex(3);
            });
          }),
        ],
      ),
      elevation: 0,
      leadingWidth: 0,
      shadowColor: const Color.fromRGBO(0, 0, 0, 0),
      surfaceTintColor: const Color.fromRGBO(0, 0, 0, 0),
      leading: const SizedBox.shrink(),
    );
  }

  Widget _buildTabBarView() {
    return Container(
      height: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(15.w),
          topRight: Radius.circular(15.w),
        ),
      ),
      child: TabBarView(
        controller: controller.tabController,
        children: <Widget>[
          CommunityListPage(
            dataType: 1,
            classifyId: classifyId,
            isRecommend: true,
          ).marginOnly(top: 15.w),
          CommunityListPage(
            dataType: 2,
            classifyId: classifyId,
            isRecommend: true,
          ).marginOnly(top: 15.w),
          CommunityListPage(
            dataType: 3,
            classifyId: classifyId,
            isRecommend: true,
          ).marginOnly(top: 15.w),
          CommunityListPage(
            dataType: 4,
            classifyId: classifyId,
            isRecommend: true,
          ).marginOnly(top: 15.w),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.bottomRight,
      children: <Widget>[
        NestedScrollView(
          headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
            return <Widget>[
              const AdBanner(adress: AdPlaceNameEnum.INDEXBANNER)
                  .marginOnly(left: 15.w, right: 15.w)
                  .sliver,
              _buildTabBar(),
            ];
          },
          body: _buildTabBarView(),
        ),
        CommunityReleaseView(),
      ],
    );
  }
}
