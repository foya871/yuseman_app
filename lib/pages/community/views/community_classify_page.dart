import 'package:yuseman_app/api/api.dart';
import 'package:yuseman_app/model/community/community_classify_model.dart';
import 'package:yuseman_app/model/community/community_topic_model.dart';
import 'package:yuseman_app/pages/community/views/community_list_page.dart';
import 'package:yuseman_app/pages/community/views/custom_tab_view.dart';
import 'package:yuseman_app/pages/community/views/hot_topic_cell.dart';
import 'package:yuseman_app/components/ad_banner/ad_banner.dart';
import 'package:yuseman_app/utils/enum.dart';
import 'package:yuseman_app/utils/extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class CommunityClassifyPage extends StatefulWidget {
  const CommunityClassifyPage({super.key, required this.classifyId});

  final int classifyId;

  @override
  State createState() => _CommunityClassifyPageState();
}

class _CommunityClassifyPageState extends State<CommunityClassifyPage>
    with SingleTickerProviderStateMixin {
  var topics = <CommunityTopicModel>[];
  var tabs = <CommunityClassifyModel>[];
  var selectedIndex = 0;
  late TabController tabController = TabController(length: 4, vsync: this);

  Widget _buildTabBar() {
    return SliverAppBar(
      pinned: true,
      title: Row(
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
          CustomTabView(
            text: tabs[3].name ?? '',
            isSelected: selectedIndex == 3,
          ).marginOnly(left: 10.w).onOpaqueTap(() {
            setSelectedIndex(3);
          }),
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
          CommunityListPage(
            dataType: 1,
            classifyId: widget.classifyId,
            isRecommend: true,
          ).marginOnly(top: 15.w),
          CommunityListPage(
            dataType: 2,
            classifyId: widget.classifyId,
            isRecommend: true,
          ).marginOnly(top: 15.w),
          CommunityListPage(
            dataType: 3,
            classifyId: widget.classifyId,
            isRecommend: true,
          ).marginOnly(top: 15.w),
          CommunityListPage(
            dataType: 4,
            classifyId: widget.classifyId,
            isRecommend: true,
          ).marginOnly(top: 15.w),
        ],
      ),
    );
  }

  Widget _buildTopic() {
    return Visibility(
      maintainSize: false,
      maintainAnimation: true,
      maintainState: true,
      maintainInteractivity: false,
      visible: topics.isNotEmpty,
      child: Wrap(
        spacing: 10.w,
        runSpacing: 10.w,
        children: topics.map((e) {
          return HotTopicCell(
            data: e,
          );
        }).toList(),
      ).marginOnly(left: 15.w, top: 10.w),
    );
  }

  Future getHotTopic() async {
    final result = await Api.getHotTopic(
        classifyId: widget.classifyId, restricted: 0, pageSize: 9);

    if (result != null) {
      setState(() {
        topics = result;
      });
    }
  }

  Future getTabs() async {
    tabs.add(CommunityClassifyModel.addTab('最新', 1, false));
    tabs.add(CommunityClassifyModel.addTab('推荐', 2, true));
    tabs.add(CommunityClassifyModel.addTab('图文', 3, false));
    tabs.add(CommunityClassifyModel.addTab('视频', 4, false));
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

  @override
  void initState() {
    getHotTopic();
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
    return NestedScrollView(
      headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
        return <Widget>[
          const AdBanner(adress: AdPlaceNameEnum.INDEXBANNER)
              .marginOnly(left: 15.w, right: 15.w)
              .sliver,
          _buildTopic().sliver,
          _buildTabBar(),
        ];
      },
      body: _buildTabBarView(),
    );
  }
}
