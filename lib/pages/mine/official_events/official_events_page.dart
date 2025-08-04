import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yuseman_app/components/keep_alive_wrapper.dart';
import 'package:yuseman_app/components/tab_bar/easy_tab_bar.dart';

import 'package:yuseman_app/assets/styles.dart';
import 'official_events_list_page.dart';

class OfficialEventsPage extends StatefulWidget {
  const OfficialEventsPage({super.key});

  @override
  State<StatefulWidget> createState() => _OfficialEventsPageState();
}

class _OfficialEventsPageState extends State<OfficialEventsPage>
    with SingleTickerProviderStateMixin {
  AppBar _buildAppBar() => AppBar(
        title: Text(
          "活动中心",
          style: TextStyle(fontSize: 18.w, color: Colors.white),
        ),
        backgroundColor: Styles.color.bgColor,
        elevation: 0,
        scrolledUnderElevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
        centerTitle: true,
      );
  late TabController _tabController;

  List<Tab> tabs = const [
    Tab(text: "官方活动"),
    Tab(text: "日常活动"),
    Tab(text: "社区活动"),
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
              color: Colors.white,
              borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(14.5),
                  topRight: Radius.circular(14.5)),
            ),
            child: TabBarView(
              controller: _tabController,
              children: _buildTabBarView(),
            ),
          )),
        ],
      ),
    );
  }

  _buildTabBarView() {
    return const [
      KeepAliveWrapper(
        child: OfficialEventsListPage(
          tabIndex: 0,
        ),
      ),
      KeepAliveWrapper(
        child: OfficialEventsListPage(
          tabIndex: 1,
        ),
      ),
      KeepAliveWrapper(
        child: OfficialEventsListPage(
          tabIndex: 2,
        ),
      ),
    ];
  }
}
