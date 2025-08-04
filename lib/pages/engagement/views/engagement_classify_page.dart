import 'package:yuseman_app/model/community/community_classify_model.dart';
import 'package:yuseman_app/pages/community/views/custom_tab_view.dart';
import 'package:yuseman_app/pages/engagement/views/city_select_page.dart';
import 'package:yuseman_app/pages/engagement/views/engagement_list_page.dart';
import 'package:yuseman_app/theme/color.dart';
import 'package:yuseman_app/assets/styles.dart';
import 'package:yuseman_app/generate/app_image_path.dart';
import 'package:yuseman_app/components/ad_banner/ad_banner.dart';
import 'package:yuseman_app/utils/enum.dart';
import 'package:yuseman_app/utils/extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class EngagementClassifyPage extends StatefulWidget {
  const EngagementClassifyPage({super.key});

  @override
  State createState() => _EngagementClassifyPageState();
}

class _EngagementClassifyPageState extends State<EngagementClassifyPage>
    with SingleTickerProviderStateMixin {
  var tabs = <CommunityClassifyModel>[];
  var selectedIndex = 0;
  late TabController tabController = TabController(length: 3, vsync: this);
  var city = '全国';

  Widget _buildTabBar(BuildContext context) {
    return SliverAppBar(
      pinned: true,
      title: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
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
          ),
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
        controller: tabController,
        children: <Widget>[
          EngagementListPage(
            dataType: 1,
            cityName: city,
          ),
          EngagementListPage(
            dataType: 2,
            cityName: city,
          ),
          EngagementListPage(
            dataType: 3,
            cityName: city,
          ),
        ],
      ).marginOnly(top: 15.w),
    );
  }

  Future getTabs() async {
    tabs.add(CommunityClassifyModel.addTab('最新', 1, false));
    tabs.add(CommunityClassifyModel.addTab('推荐', 2, true));
    tabs.add(CommunityClassifyModel.addTab('最热', 3, false));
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

  void updateCity(String newCity) {
    setState(() {
      city = newCity;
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
    tabController.removeListener(() {});
    tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('约炮', style: kTextStyle(Colors.white)),
        toolbarHeight: kToolbarHeight - 20.w,
        elevation: 0,
        scrolledUnderElevation: 0,
        actions: [
          Row(
            children: <Widget>[
              Image.asset(
                AppImagePath.engagement_city,
                width: 15.w,
                height: 15.w,
              ).marginOnly(right: 5.w, bottom: 2.w),
              Text(
                city,
                style: TextStyle(
                  color: COLOR.white,
                  fontSize: 15.w,
                ),
              ),
            ],
          ).onOpaqueTap(() async {
            final selectedItem = await Navigator.push(context,
                MaterialPageRoute(builder: (context) {
              return CitySelectPage(
                city: city,
              );
            }));

            if (selectedItem != null) {
              updateCity(selectedItem);
            }
          }),
          SizedBox(width: 15.w),
        ],
      ),
      body: NestedScrollView(
        headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
          return <Widget>[
            _buildTabBar(context),
          ];
        },
        body: _buildTabBarView(),
      ),
    );
  }
}
