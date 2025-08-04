import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/pages/mine/records/records_novel_page.dart';
import 'package:yuseman_app/pages/mine/records/records_video_page.dart';
import 'package:yuseman_app/pages/mine/records/records_video_page_controller.dart';
import 'package:yuseman_app/theme/color.dart';
import 'package:yuseman_app/assets/styles.dart';
import 'package:yuseman_app/components/keep_alive_wrapper.dart';

import 'package:yuseman_app/components/tab_bar/easy_tab_bar.dart';
import 'records_comic_page.dart';
import 'records_blogger_page.dart';

class RecordsPage extends StatefulWidget {
  const RecordsPage({super.key});

  @override
  State<RecordsPage> createState() => _RecordsPageState();
}

class _RecordsPageState extends State<RecordsPage>
    with SingleTickerProviderStateMixin {
  AppBar _buildAppBar() => AppBar(
        title: Text(
          "浏览记录",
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
    Tab(text: "视频"),
    Tab(text: "贴子"),
    Tab(text: "小说"),
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: tabs.length, vsync: this);
    Get.lazyPut(
      () => RecordsVideoPageController(searchType: 2),
      tag: "2",
    );
    Get.lazyPut(
      () => RecordsVideoPageController(searchType: 3),
      tag: "3",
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
        child: RecordsComicPage(
          tabIndex: 0,
          filterIndex: 0,
        ),
      ),
      KeepAliveWrapper(
        child: RecordsVideoPage(
          searchType: 2,
        ),
      ),
      KeepAliveWrapper(
        child: RecordsVideoPage(
          searchType: 3,
        ),
      ),
      KeepAliveWrapper(
        child: RecordsBloggerPage(
          tabIndex: 3,
          filterIndex: 0,
        ),
      ),
      KeepAliveWrapper(
        child: RecordsNovelPage(
          tabIndex: 4,
          filterIndex: 0,
        ),
      )
    ];
  }
}
