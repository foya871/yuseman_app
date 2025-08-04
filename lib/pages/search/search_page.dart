import 'package:buttons_tabbar/buttons_tabbar.dart';
import 'package:yuseman_app/pages/search/search_rec_type2.dart';
import 'package:yuseman_app/pages/search/search_rec_type3.dart';
import 'package:yuseman_app/pages/search/search_rec_type4.dart';
import 'package:yuseman_app/routes/routes.dart';

import 'package:yuseman_app/utils/extension.dart';

import 'package:yuseman_app/pages/search/search_controller.dart';
import 'package:yuseman_app/pages/search/search_history.dart';
import 'package:yuseman_app/pages/search/search_hotword.dart';

import 'package:yuseman_app/theme/color.dart';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/generate/app_image_path.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State createState() => _SearchPage();
}

class _SearchPage extends State<SearchPage>
    with SingleTickerProviderStateMixin {
  TextEditingController searchTextController = TextEditingController();
  final searchvc = Get.find<SearchPageController>();
  ValueNotifier<int> idx = ValueNotifier(0);

  void handleSearch([String? v]) {
    if (searchTextController.text.isEmpty && v == null) return;
    String word = v ?? searchTextController.text;
    Get.toNamed(Routes.searchresult, arguments: {'word': word});
    searchvc.addHistory(word);
  }

  late TabController tabController;

  final _tabs = [
    {
      'name': '漫画',
      'type': 3,
    },
    {
      'name': '动漫',
      'type': 2,
    },
    {
      'name': '视频',
      'type': 1,
    },
    {
      'name': '小说',
      'type': 4,
    },
  ];

  initListWidget(type) {
    switch (type) {
      case 4:
        return SearchRecType4(searchType: type);
      case 3:
        return SearchRecType3(searchType: type);
      default:
        return SearchRecType2(searchType: type);
    }
  }

  @override
  void initState() {
    tabController = TabController(length: _tabs.length, vsync: this);
    tabController.addListener(() {
      idx.value = tabController.index;
    });
    super.initState();
  }

  @override
  void dispose() {
    searchTextController.dispose();
    tabController.dispose();
    super.dispose();
  }

  Widget buildTabbar() {
    return Row(
      children: [
        Text(
          '强力推荐',
          style: TextStyle(
              color: Colors.black, fontSize: 15.w, fontWeight: FontWeight.w600),
        ),
        const Spacer(),
        Container(
            height: 21.w,
            alignment: Alignment.center,
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10.5.w),
                border: Border.all(color: COLOR.hexColor('#ffe585'))),
            child: ButtonsTabBar(
              controller: tabController,
              tabs: _tabs
                  .map((v) => Tab(
                        text: '${v['name']}',
                      ))
                  .toList(),
              backgroundColor: COLOR.hexColor('#ffe585'),
              unselectedBackgroundColor: Colors.white,
              labelStyle: TextStyle(color: Colors.black, fontSize: 12.w),
              contentPadding: EdgeInsets.symmetric(horizontal: 10.w),
              buttonMargin: const EdgeInsets.all(0),
              unselectedLabelStyle: TextStyle(color: COLOR.hexColor('#9f9f9f')),
              radius: 10.5.w,
            )),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    precacheImage(
        const AssetImage(AppImagePath.community_tab_selected), context);
    return Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          shadowColor: const Color.fromRGBO(0, 0, 0, 0),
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
                            style:
                                TextStyle(color: Colors.black, fontSize: 13.w),
                            controller: searchTextController,
                            onSubmitted: (value) {
                              searchvc.addHistory(value);
                              handleSearch(value);
                            },
                            decoration: InputDecoration(
                                isCollapsed: true,
                                contentPadding: EdgeInsets.only(left: 5.w),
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
                  style: TextStyle(color: Colors.black, fontSize: 15.w),
                ),
              )
            ],
          ),
        ),
        body: Padding(
            padding: EdgeInsets.symmetric(horizontal: 15.w),
            child: NestedScrollView(
              headerSliverBuilder:
                  (BuildContext context, bool innerBoxIsScrolled) {
                return [
                  const SearchHistory().sliver,
                  const SearchHotWord().sliver,
                  SliverAppBar(
                    pinned: true,
                    elevation: 0,
                    leadingWidth: 0,
                    titleSpacing: 0,
                    backgroundColor: COLOR.hexColor('#ffffff'),
                    shadowColor: const Color.fromRGBO(0, 0, 0, 0),
                    surfaceTintColor: COLOR.hexColor('#ffffff'),
                    leading: const SizedBox.shrink(),
                    title: buildTabbar(),
                    // flexibleSpace: buildTabbar(),
                  )
                ];
              },
              body: TabBarView(
                controller: tabController,
                children: _tabs.map((v) {
                  return Container(child: initListWidget(v['type']));
                }).toList(),
              ),
            )));
  }
}
