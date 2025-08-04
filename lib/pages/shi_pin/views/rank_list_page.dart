import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/model/rank/sys_rank_model.dart';
import 'package:yuseman_app/pages/shi_pin/common/base/rank_list_item_view.dart';
import 'package:yuseman_app/theme/color.dart';
import 'package:yuseman_app/components/tab_bar_indicator/easy_bezier_indicator.dart';
import 'package:yuseman_app/http/api_service.dart';

class RankListPage extends StatefulWidget {
  const RankListPage({super.key, required this.type});
  final int type;

  @override
  State createState() => _RankListPageState();
}

class _RankListPageState extends State<RankListPage>
    with SingleTickerProviderStateMixin {
  late TabController tabController;
  var ranks = <SysRankModel>[];
  var tabIsInIt = false.obs;
  RxList<Tab> tabs = <Tab>[].obs;

  Future<List<SysRankModel>?> fetchRanking(
      {required int page, required int pageSize, required int type}) async {
    try {
      final resp = await httpInstance.get(
        url: 'sys/getRanking',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
          'type': type,
        },
        complete: SysRankModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  Future<IndicatorResult> initListData() async {
    List<SysRankModel>? result = await httpInstance.get(
      url: 'sys/getRanking',
      queryMap: {
        'page': 1,
        'pageSize': 20,
        'type': widget.type,
      },
      complete: SysRankModel.fromJson,
    );
    if (result == null) {
      return IndicatorResult.fail;
    }
    setState(() {
      ranks = result;
      tabIsInIt.value = true;
      tabs.assignAll(List.generate(ranks.length, (index) {
        return Tab(
          text: ranks[index].rankingName,
        );
      }));
      tabController = TabController(length: ranks.length, vsync: this);
    });
    return IndicatorResult.success;
  }

  @override
  void initState() {
    initListData();
    super.initState();
  }

  Widget _buildTabBarView() {
    return TabBarView(
      controller: tabController,
      children: List.generate(ranks.length, (index) {
        return RankListItemView(type: widget.type, rankModel: ranks[index]);
      }),
    );
  }

  Widget _buildStatusTabBar({required TabController tabController}) {
    return Row(
      children: [
        TabBar(
          controller: tabController,
          isScrollable: true,
          labelPadding: EdgeInsets.symmetric(horizontal: 20.0.w),
          tabAlignment: TabAlignment.start,
          tabs: tabs,
          indicatorPadding: EdgeInsets.only(bottom: 6.w),
          indicator: EasyBezierIndicator(
            color: COLOR.color_1a1d29,
          ),
          labelStyle: TextStyle(color: COLOR.color_1a1d29, fontSize: 15.w),
          dividerHeight: 0,
          padding: EdgeInsets.only(left: 15.w, bottom: 0),
          unselectedLabelStyle: TextStyle(
            color: COLOR.color_9f9f9f,
            fontSize: 15.w,
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      backgroundColor: COLOR.white,
      primary: false,
      appBar: AppBar(
          automaticallyImplyLeading: false,
          elevation: 0,
          bottom: null,
          titleSpacing: 0,
          primary: false,
          backgroundColor: COLOR.white,
          title: Obx(() => tabIsInIt.value
              ? _buildStatusTabBar(tabController: tabController)
              : const SizedBox.shrink())),
      body: ranks.isNotEmpty ? _buildTabBarView() : const SizedBox.shrink(),
    );
  }
}
