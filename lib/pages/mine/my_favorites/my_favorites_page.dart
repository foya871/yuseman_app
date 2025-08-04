import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yuseman_app/pages/mine/my_favorites/my_favorites_actress_page.dart';
import 'package:yuseman_app/pages/mine/my_favorites/my_favorites_comic_page.dart';
import 'package:yuseman_app/pages/mine/my_favorites/my_favorites_list_page.dart';
import 'package:yuseman_app/pages/mine/my_favorites/my_favorites_novel_page.dart';
import 'package:yuseman_app/pages/mine/my_favorites/my_favorites_posts_page.dart';
import 'package:yuseman_app/assets/styles.dart';
import 'package:yuseman_app/components/keep_alive_wrapper.dart';
import 'package:yuseman_app/components/tab_bar/easy_tab_bar.dart';

import '../../../theme/color.dart';
import 'my_favorites_yuepao_page.dart';

class MyFavoritesPage extends StatefulWidget {
  const MyFavoritesPage({super.key});

  @override
  State<MyFavoritesPage> createState() => _MyFavoritesPageState();
}

class _MyFavoritesPageState extends State<MyFavoritesPage>
    with SingleTickerProviderStateMixin {
  AppBar _buildAppBar() => AppBar(
        title: Text(
          "我的收藏",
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
    Tab(text: "动漫"),
    Tab(text: "视频"),
    Tab(text: "约炮"),
    Tab(text: "帖子"),
    Tab(text: "女优"),
    Tab(text: "漫画"),
    Tab(text: "小说"),
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: tabs.length, vsync: this);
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
        child: MyFavoritesListPage(
          tabIndex: 2,
        ),
      ),
      KeepAliveWrapper(
        child: MyFavoritesListPage(
          tabIndex: 1,
        ),
      ),
      KeepAliveWrapper(
        child: MyFavoritesYuePaoPage(
          tabIndex: 2,
          filterIndex: 0,
        ),
      ),
      KeepAliveWrapper(
        child: MyFavoritesPostsPage(),
      ),
      KeepAliveWrapper(
        child: MyFavoritesActressPage(),
      ),
      KeepAliveWrapper(
        child: MyFavoritesComicPage(),
      ),
      KeepAliveWrapper(
        child: MyFavoritesNovelPage(),
      ),
    ];
  }
}
