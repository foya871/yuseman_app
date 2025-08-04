import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/pages/mine/mine_page_controller.dart';
import 'package:yuseman_app/assets/styles.dart';
import 'package:yuseman_app/utils/extension.dart';
import 'package:yuseman_app/generate/app_image_path.dart';

import 'package:yuseman_app/components/tab_bar/easy_tab_bar.dart';
import 'package:yuseman_app/theme/color.dart';

class MovieTicketsPage extends StatefulWidget {
  const MovieTicketsPage({super.key});

  @override
  State<MovieTicketsPage> createState() => _MovieTicketsPageState();
}

class _MovieTicketsPageState extends State<MovieTicketsPage>
    with SingleTickerProviderStateMixin {
  AppBar _buildAppBar() => AppBar(
        title: Text(
          "观影券",
          style: TextStyle(fontSize: 18.w, color: COLOR.white),
        ),
        backgroundColor: Styles.color.bgColor,
        elevation: 0,
        scrolledUnderElevation: 0,
        iconTheme: const IconThemeData(color: COLOR.white),
        centerTitle: true,
      );
  late TabController _tabController;

  List<Tab> tabs = const [
    Tab(text: "未使用"),
    Tab(text: "已使用"),
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: tabs.length, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    MinePageController controller = Get.find<MinePageController>();
    return Scaffold(
      appBar: _buildAppBar(),
      body: GetBuilder<MinePageController>(builder: (_) {
        return Column(
          children: [
            Center(
                child: EasyTabBar(tabController: _tabController, tabs: tabs)),
            Expanded(
                child: Container(
              margin: EdgeInsets.only(top: 12.w),
              decoration: const BoxDecoration(
                  color: COLOR.white,
                  borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(14.5),
                      topRight: Radius.circular(14.5))),
              child: TabBarView(
                controller: _tabController,
                children: _buildTabViews(controller),
              ),
            ))
          ],
        );
      }),
    );
  }

  _buildTabViews(MinePageController controller) {
    return [
      Container(
        margin: EdgeInsets.only(left: 15.w, right: 15.w, top: 15.w),
        child: Stack(
          children: [
            Image.asset(
              AppImagePath.mine_movie_item_tickets,
              width: 345.w,
              height: 45.w,
            ),
            Positioned(
              right: 102.w,
              top: 14.w,
              child: Text(
                "x${controller.userService.user.goldWatchNum}张",
                style: TextStyle(fontSize: 15.w, color: COLOR.color_5c1bc2),
              ),
            )
          ],
        ).onTap(() => Get.back()),
      ),
      Container(
        margin: EdgeInsets.only(left: 15.w, right: 15.w, top: 15.w),
        child: Stack(
          children: [
            Image.asset(
              AppImagePath.mine_movie_item_tickets_off,
              width: 345.w,
              height: 45.w,
            ),
            Positioned(
              right: 102.w,
              top: 14.w,
              child: Text(
                "x${controller.userService.user.usedGoldWatchNum}张",
                style: TextStyle(fontSize: 15.w, color: COLOR.color_9f9f9f),
              ),
            )
          ],
        ).onTap(() => Get.back()),
      )
    ];
  }
}
