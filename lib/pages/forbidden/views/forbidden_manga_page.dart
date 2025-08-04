import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/pages/community/views/custom_tab_view.dart';
import 'package:yuseman_app/pages/forbidden/controllers/forbidden_manga_page_controller.dart';
import 'package:yuseman_app/pages/forbidden/views/forbidden_manga_list_page.dart';
import 'package:yuseman_app/components/ad_banner/ad_banner.dart';
import 'package:yuseman_app/utils/enum.dart';
import 'package:yuseman_app/utils/extension.dart';

class ForbiddenMangaPage extends StatelessWidget {
  ForbiddenMangaPage({super.key});

  final controller = Get.put(ForbiddenMangaPageController());

  Widget _buildTabBar() {
    return Row(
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
      ],
    ).marginOnly(left: 15.w, top: 15.w);
  }

  Widget _buildTabBarView() {
    return TabBarView(
      controller: controller.tabController,
      children: const <Widget>[
        ForbiddenMangaListPage(
          sortType: 1,
        ),
        ForbiddenMangaListPage(
          sortType: 2,
        ),
        ForbiddenMangaListPage(
          sortType: 3,
        ),
      ],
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
          _buildTabBar(),
          Expanded(
            child: _buildTabBarView(),
          ),
        ],
      ),
    );
  }
}
