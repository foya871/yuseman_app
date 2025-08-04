import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:yuseman_app/assets/styles.dart';
import 'package:yuseman_app/components/app_bar/app_bar_view.dart';
import 'package:yuseman_app/components/base_refresh/base_refresh_tab_key.dart';
import 'package:yuseman_app/components/base_refresh/base_refresh_tab_widget.dart';
import 'package:yuseman_app/components/grid_view/heighted_grid_view.dart';
import 'package:yuseman_app/components/short_widget/video_base_cell.dart';
import 'package:yuseman_app/utils/extension.dart';
import 'package:yuseman_app/model/video_base_model.dart';
import 'package:yuseman_app/theme/color.dart';
import '../controllers/blogger_collection_detail_2_page_controller.dart';

class BloggerCollectionDetail2Page
    extends GetView<BloggerCollectionDetail2PageController> {
  const BloggerCollectionDetail2Page({super.key});

  Widget _buildTabBar() {
    return TabBar(
        dividerColor: Colors.transparent,
        labelPadding: EdgeInsets.only(left: 0.w, right: 0.w),
        tabAlignment: TabAlignment.center,
        labelStyle: TextStyle(
          color: COLOR.black,
          fontSize: 15.w,
          fontWeight: FontWeight.w600,
        ),
        unselectedLabelStyle: TextStyle(
            color: COLOR.white, fontSize: 15.w, fontWeight: FontWeight.w500),
        indicatorSize: TabBarIndicatorSize.tab,
        indicator: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/comics/bg_sort_type.png"),
          ),
        ),
        tabs: BloggerCollectionDetail2PageController.sortTabs
            .map(
              (v) => Tab(
                child: SizedBox(
                  width: 74.6.w,
                  height: 41.5.w,
                  child: Center(child: Text(v)),
                ),
              ),
            )
            .toList());
  }

  Widget _buildTabBarView() {
    return TabBarView(
        children:
            BloggerCollectionDetail2PageController.sortTabs.mapIndexed((i, e) {
      final tabKey = BaseRefreshTabIndexKey(i);
      return BaseRefreshTabWidget(
        controller,
        tabKey: tabKey,
        child: CustomScrollView(
          slivers: [
            Obx(() {
              final data = controller.getData<VideoBaseModel>(tabKey);
              final dataIninted = controller.dataInited(tabKey);
              return HeightedGridView.sliver(
                crossAxisCount: 2,
                itemCount: data.length,
                itemBuilder: (ctx, i) => VideoBaseCell.small(
                  data[i],
                  videoListGetter: () => data,
                ),
                rowSepratorBuilder: (ctx, i) => SizedBox(height: 10.w),
                noData: dataIninted,
              );
            })
          ],
        ),
      ).keepAlive;
    }).toList());
  }

  Widget _buildBody() {
    return DefaultTabController(
      length: BloggerCollectionDetail2PageController.sortTabs.length,
      child: Column(
        children: [
          Container(
            color: COLOR.color_1a1d29,
            width: 1.sw,
            alignment: Alignment.center,
            child: _buildTabBar(),
          ),
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: COLOR.white,
                borderRadius: Styles.borderRadius.top(14.5),
              ),
              padding: EdgeInsets.only(top: 14.5.w),
              child: _buildTabBarView().baseMarginHorizontal,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR.color_1a1d29,
      appBar: AppBarView(
        titleText: controller.model.collectionName,
        titleTextColor: COLOR.white,
        leadingIconColor: COLOR.white,
        backgroundColor: COLOR.color_1a1d29,
      ),
      body: _buildBody(),
    );
  }
}
