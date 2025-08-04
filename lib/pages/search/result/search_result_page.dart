import 'package:yuseman_app/pages/search/result/search_comics_result.dart';
import 'package:yuseman_app/pages/search/result/search_game_result.dart';
import 'package:yuseman_app/pages/search/result/search_novel_result.dart';
import 'package:yuseman_app/pages/search/result/search_yp_result.dart';
import 'package:yuseman_app/generate/app_image_path.dart';

import 'package:yuseman_app/pages/search/result/search_dynamic_result.dart';

import 'package:yuseman_app/pages/search/search_controller.dart';
import 'package:yuseman_app/pages/search/result/search_video_result.dart';
import 'package:yuseman_app/theme/color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class SearchResultPage extends StatefulWidget {
  const SearchResultPage({super.key});

  @override
  State createState() => _SearchResultPage();
}

class _SearchResultPage extends State<SearchResultPage>
    with SingleTickerProviderStateMixin {
  TextEditingController searchTextController = TextEditingController();

  final searchvc = Get.find<SearchPageController>();

  late TabController tabController;
  final _tabs = [
    {
      'name': '漫画',
      'type': 1,
    },
    {
      'name': '动漫',
      'type': 2,
    },
    {
      'name': '视频',
      'type': 3,
    },
    {
      'name': '小说',
      'type': 4,
    },
    {
      'name': '动态',
      'type': 5,
    },
    {
      'name': '约炮',
      'type': 6,
    },
    {
      'name': '游戏',
      'type': 7,
    },
  ];

  void handleSearch([String? v]) {
    if (searchTextController.text.isEmpty && v == null) return;
    String words = v ?? searchTextController.text;

    searchvc.addHistory(words);
  }

  @override
  void initState() {
    searchTextController.text = Get.arguments['word'];

    tabController = TabController(
      length: _tabs.length,
      vsync: this,
    );
    super.initState();
  }

  @override
  void dispose() {
    tabController.dispose();
    super.dispose();
  }

  initListWidget(type) {
    switch (type) {
      case 1:
        return SearchComicsResult(searchType: type);
      case 4:
        return SearchNovelResult(searchType: type);
      case 5:
        return SearchDynamicResult(searchType: type);
      case 6:
        return SearchYpResult(searchType: type);
      case 7:
        return SearchGameResult(searchType: type);
      default:
        return SearchVideoResult(searchType: type);
    }
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
        length: _tabs.length,
        child: Scaffold(
          appBar: AppBar(
            elevation: 0,
            shadowColor: Colors.white,
            surfaceTintColor: Colors.white,
            backgroundColor: Colors.white,
            automaticallyImplyLeading: false,
            title: Flex(
              direction: Axis.horizontal,
              children: [
                IconButton(
                  iconSize: 24.w,
                  icon: Icon(
                    Icons.arrow_back_ios,
                    color: COLOR.hexColor('#000'),
                  ),
                  onPressed: () => Navigator.pop(context),
                ),
                Expanded(
                    child: Container(
                        width: 273.w,
                        height: 32.w,
                        clipBehavior: Clip.hardEdge,
                        alignment: Alignment.center,
                        margin: EdgeInsets.only(right: 10.w),
                        padding: EdgeInsets.symmetric(horizontal: 15.w),
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16.w),
                            color: COLOR.hexColor('#ededed')),
                        child: Flex(
                          direction: Axis.horizontal,
                          children: [
                            Image.asset(
                              'assets/search/ic_search.png',
                              width: 13.w,
                              height: 13.w,
                            ),
                            Expanded(
                                child: TextField(
                              style: TextStyle(
                                  color: Colors.black, fontSize: 13.w),
                              controller: searchTextController,
                              onSubmitted: (value) {
                                searchvc.addHistory(value);
                                handleSearch(value);
                              },
                              decoration: InputDecoration(
                                  isCollapsed: true,
                                  contentPadding: EdgeInsets.only(left: 9.w),
                                  hintText: "请输入内容",
                                  hintStyle: TextStyle(
                                      color: COLOR.hexColor('#8e8e93'),
                                      fontSize: 13.w),
                                  enabledBorder: const UnderlineInputBorder(
                                      borderSide: BorderSide(
                                          color: Color.fromRGBO(0, 0, 0, 0))),
                                  focusedBorder: const UnderlineInputBorder(
                                      borderSide: BorderSide(
                                          color: Color.fromRGBO(0, 0, 0, 0)))),
                            ))
                          ],
                        ))),
                GestureDetector(
                  onTap: handleSearch,
                  child: Text(
                    '搜索',
                    style: TextStyle(
                        color: COLOR.hexColor('#333333'), fontSize: 16.w),
                  ),
                )
              ],
            ),
            bottom: PreferredSize(
                preferredSize: const Size.fromHeight(kToolbarHeight),
                child: TabBar(
                    tabAlignment: TabAlignment.start,
                    isScrollable: true,
                    labelColor: COLOR.hexColor('#1a1d29'),
                    unselectedLabelColor: COLOR.hexColor('#9f9f9f'),
                    indicatorColor: Colors.transparent,
                    labelStyle: TextStyle(
                      fontSize: 15.w,
                    ),
                    unselectedLabelStyle: TextStyle(
                      fontSize: 15.w,
                    ),
                    dividerColor: Colors.transparent,
                    controller: tabController,
                    padding: EdgeInsets.only(left: 15.w, right: 15.w),
                    labelPadding: const EdgeInsets.all(0),
                    indicator: const BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage(AppImagePath.community_tab_selected),
                      ),
                    ),
                    tabs: _tabs
                        .map((v) => Tab(
                              child: Container(
                                alignment: Alignment.center,
                                width: 55.w,
                                height: 28.w,
                                child: Text('${v['name']}'),
                              ),
                            ))
                        .toList())),
          ),
          body: TabBarView(
            controller: tabController,
            children: _tabs.map((v) {
              return Container(
                  padding: EdgeInsets.symmetric(
                      horizontal:
                          (v['type'] == 6 || v['type'] == 5) ? 0 : 15.w),
                  color: Colors.white,
                  child: initListWidget(v['type']));
            }).toList(),
          ),
        ));
  }
}
