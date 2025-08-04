import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/modules/comic_list_by_tag/view.dart';
import 'package:yuseman_app/components/keep_alive_wrapper.dart';

import 'controller.dart';

class ComicListByTagPage extends StatefulWidget {
  const ComicListByTagPage({super.key});

  @override
  State<ComicListByTagPage> createState() => _ComicListByTagPageState();
}

class _ComicListByTagPageState extends State<ComicListByTagPage> {
  final controller = Get.find<ComicListByTagController>();

  Widget buildTabbar() {
    final controller = Get.find<ComicListByTagController>();

    return TabBar(
        controller: controller.tabController,
        dividerColor: Colors.transparent,
        labelPadding: EdgeInsets.only(left: 0.w, right: 0.w),
        tabAlignment: TabAlignment.center,
        labelStyle: TextStyle(
          color: const Color(0xff000000),
          fontSize: 15.w,
          fontWeight: FontWeight.w600,
        ),
        unselectedLabelStyle: TextStyle(
            color: const Color(0xffffffff),
            fontSize: 15.w,
            fontWeight: FontWeight.w500),
        indicatorSize: TabBarIndicatorSize.tab,
        indicator: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/comics/bg_sort_type.png"),
          ),
        ),
        tabs: controller.sortTypes
            .map((v) => Tab(
                  child: SizedBox(
                    width: 74.6.w,
                    height: 41.5.w,
                    child: Center(child: Text(controller.sortTypeNames[v])),
                  ),
                ))
            .toList());
  }

  Widget _buildTabBarViewChild(int sortType) {
    return Container(
      padding: EdgeInsets.only(left: 15.w, right: 15.w, top: 0.w),
      decoration: BoxDecoration(
        color: const Color(0xffffffff),
        borderRadius: BorderRadius.only(
            topLeft: Radius.circular(10.w), topRight: Radius.circular(10.w)),
      ),
      child: KeepAliveWrapper(
        child: ComicListByTagView(
          tagId: controller.tagId,
          orderType: sortType,
        ),
      ),
    );
  }

  Widget _buildTabBarView() {
    return TabBarView(
        controller: controller.tabController,
        children:
            controller.sortTypes.map((v) => _buildTabBarViewChild(v)).toList());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        shadowColor: Colors.transparent,
        title: Text(
          controller.tagName,
          style: TextStyle(
            fontSize: 18.w,
            letterSpacing: 0.9.w,
            color: Colors.white,
          ),
        ),
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(41.5.w),
          child: buildTabbar(),
        ),
      ),
      body: _buildTabBarView(),
    );
  }
}
