import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_utils/src/extensions/widget_extensions.dart';
import 'package:yuseman_app/model/community/community_classify_model.dart';
import 'package:yuseman_app/pages/community/views/custom_tab_view.dart';
import 'package:yuseman_app/pages/forbidden/views/search_community_list_page.dart';
import 'package:yuseman_app/pages/forbidden/views/search_manga_video_list_page.dart';
import 'package:yuseman_app/pages/forbidden/views/search_video_list_page.dart';
import 'package:yuseman_app/theme/color.dart';
import 'package:yuseman_app/utils/extension.dart';
import 'package:yuseman_app/generate/app_image_path.dart';

class ForbiddenSearchPage extends StatefulWidget {
  const ForbiddenSearchPage({super.key});

  @override
  State createState() => _ForbiddenSearchPageState();
}

class _ForbiddenSearchPageState extends State<ForbiddenSearchPage>
    with SingleTickerProviderStateMixin {
  FocusNode focusNode = FocusNode();
  TextEditingController textEditingController = TextEditingController();
  var tabs = <CommunityClassifyModel>[];
  var selectedIndex = 0;
  late TabController tabController = TabController(length: 3, vsync: this);
  var searchTxt = '';
  var searchWord = '';

  AppBar _buildAppBar() {
    return AppBar(
      shadowColor: const Color.fromRGBO(0, 0, 0, 0),
      iconTheme: const IconThemeData(color: COLOR.black),
      backgroundColor: COLOR.white,
      title: Container(
        width: double.infinity,
        height: 32.w,
        decoration: BoxDecoration(
          color: COLOR.color_f5f5f5,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: <Widget>[
            Image.asset(
              AppImagePath.forbidden_search_icon_black,
              width: 13.w,
              height: 13.w,
            ).marginOnly(left: 10.w, right: 5.w),
            Expanded(
              child: TextField(
                focusNode: focusNode,
                controller: textEditingController,
                maxLines: 1,
                keyboardType: TextInputType.multiline,
                style: TextStyle(
                  color: COLOR.black,
                  fontSize: 12.w,
                ),
                decoration: InputDecoration(
                  contentPadding: EdgeInsets.symmetric(vertical: 10.w),
                  hintText: '请输入关键词',
                  counterText: '',
                  hintStyle: TextStyle(
                    color: COLOR.color_a0a0a0,
                    fontSize: 13.w,
                  ),
                  border: InputBorder.none,
                ),
                onChanged: (text) {
                  searchWord = text;
                },
              ),
            ),
          ],
        ),
      ),
      actions: <Widget>[
        Text(
          '搜索',
          style: TextStyle(
            fontSize: 15.w,
            color: COLOR.black,
          ),
        ).marginOnly(right: 15.w).onOpaqueTap(() {
          updateTxt(searchWord);
          FocusManager.instance.primaryFocus?.unfocus();
        }),
      ],
    );
  }

  Widget _buildTabBar() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: <Widget>[
        CustomTabView(
          text: tabs[0].name ?? '',
          isSelected: selectedIndex == 0,
        ).onOpaqueTap(() {
          setSelectedIndex(0);
        }),
        CustomTabView(
          text: tabs[1].name ?? '',
          isSelected: selectedIndex == 1,
        ).marginOnly(left: 10.w).onOpaqueTap(() {
          setSelectedIndex(1);
        }),
        CustomTabView(
          text: tabs[2].name ?? '',
          isSelected: selectedIndex == 2,
        ).marginOnly(left: 10.w).onOpaqueTap(() {
          setSelectedIndex(2);
        }),
      ],
    ).marginOnly(top: 5.w);
  }

  Widget _buildTabBarView() {
    return TabBarView(
      controller: tabController,
      children: <Widget>[
        SearchVideoListPage(
          searchWord: searchTxt,
        ),
        SearchMangaVideoListPage(
          searchWord: searchTxt,
        ),
        SearchCommunityListPage(
          searchWord: searchTxt,
        ),
      ],
    );
  }

  Future getTabs() async {
    tabs.add(CommunityClassifyModel.addTab('禁片', 1, true));
    tabs.add(CommunityClassifyModel.addTab('禁漫', 2, false));
    tabs.add(CommunityClassifyModel.addTab('暗圈', 3, false));
  }

  Future setSelectedIndex(int index) async {
    selectedIndex = index;
    setTabIndex(index);
  }

  void setTabIndex(int index) {
    setState(() {
      tabController.animateTo(index);
    });
  }

  void updateTxt(String txt) {
    setState(() {
      searchTxt = txt;
    });
  }

  @override
  void initState() {
    getTabs();
    super.initState();
    tabController.addListener(() {
      selectedIndex = tabController.index;
      setTabIndex(selectedIndex);
    });
  }

  @override
  void dispose() {
    textEditingController.dispose();
    focusNode.dispose();
    tabController.removeListener(() {});
    tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR.white,
      appBar: _buildAppBar(),
      body: Column(
        children: <Widget>[
          _buildTabBar(),
          Expanded(
            child: _buildTabBarView(),
          ),
        ],
      ),
    ).onOpaqueTap(() {
      FocusManager.instance.primaryFocus?.unfocus();
    });
  }
}
