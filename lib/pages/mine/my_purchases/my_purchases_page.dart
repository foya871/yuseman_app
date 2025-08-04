import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/pages/mine/my_purchases/my_purchases_game_page.dart';
import 'package:yuseman_app/pages/mine/my_purchases/my_purchases_video_page_controller.dart';
import 'package:yuseman_app/theme/color.dart';
import 'package:yuseman_app/assets/styles.dart';
import 'package:yuseman_app/components/keep_alive_wrapper.dart';
import 'package:yuseman_app/components/tab_bar/easy_tab_bar.dart';

import 'my_purchases_collection_page.dart';
import 'my_purchases_comic_page.dart';
import 'my_purchases_novel_page.dart';
import 'my_purchases_community_page.dart';
import 'my_purchases_video_page.dart';
import 'my_purchases_yuepao_page.dart';

class MyPurchasesPage extends StatefulWidget {
  const MyPurchasesPage({super.key});

  @override
  State<MyPurchasesPage> createState() => _MyPurchasesPageState();
}

class _MyPurchasesPageState extends State<MyPurchasesPage>
    with SingleTickerProviderStateMixin {
  AppBar _buildAppBar() => AppBar(
        title: Text(
          "我的购买",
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
    Tab(text: "漫画"),
    Tab(text: "动漫"),
    Tab(text: "小说"),
    Tab(text: "视频"),
    Tab(text: "合集"),
    Tab(text: "约泡"),
    Tab(text: "游戏"),
    Tab(text: "帖子"),
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: tabs.length, vsync: this);

    Get.lazyPut(
      () => MyPurchasesVideoPageController(mark: 1),
      tag: "1",
    );
    Get.lazyPut(
      () => MyPurchasesVideoPageController(mark: 2),
      tag: "2",
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: Column(
        children: [
          Center(child: EasyTabBar(tabController: _tabController, tabs: tabs)),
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
              children: _buildTabViews(),
            ),
          ))
        ],
      ),
    );
  }

  _buildTabViews() {
    return const [
      KeepAliveWrapper(
        child: MyPurchasesComicPage(
          tabIndex: 0,
          filterIndex: 0,
        ),
      ),
      KeepAliveWrapper(
        child: MyPurchasesVideoPage(2),
      ),
      KeepAliveWrapper(
        child: MyPurchasesNovelPage(
          tabIndex: 2,
          filterIndex: 0,
        ),
      ),
      KeepAliveWrapper(
        child: MyPurchasesVideoPage(1),
      ),
      KeepAliveWrapper(
        child: MyPurchasesCollectionPage(),
      ),
      KeepAliveWrapper(
        child: MyPurchasesYuePaoPage(
          tabIndex: 5,
          filterIndex: 0,
        ),
      ),
      KeepAliveWrapper(
        child: MyPurchasesGamePage(),
      ),
      KeepAliveWrapper(
        child: MyPurchasesCommunityPage(),
      ),
    ];
  }
}
