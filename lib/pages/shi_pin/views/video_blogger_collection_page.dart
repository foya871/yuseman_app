import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:yuseman_app/components/app_bar/app_bar_view.dart';
import 'package:yuseman_app/components/base_refresh/base_refresh_tab_key.dart';
import 'package:yuseman_app/components/base_refresh/base_refresh_tab_widget.dart';
import 'package:yuseman_app/components/grid_view/heighted_grid_view.dart';
import 'package:yuseman_app/components/no_more/no_data_sliver_list.dart';
import 'package:yuseman_app/components/short_widget/blogger_video_collection_cell.dart';
import 'package:yuseman_app/components/tab_bar/tab_bar_filter.dart';
import 'package:yuseman_app/utils/extension.dart';
import 'package:yuseman_app/model/blogger/blogger_video_collection.dart';
import 'package:yuseman_app/theme/color.dart';
import '../controllers/video_blogger_collection_page_controller.dart';

class VideoBloggerCollectionPage
    extends GetView<VideoBloggerCollectionPageController> {
  const VideoBloggerCollectionPage({super.key});

  @override
  Widget build(BuildContext context) {
    final typeTabs = VideoBloggerCollectionPageController.typeTabs;
    return Scaffold(
      backgroundColor: COLOR.white,
      appBar: const AppBarView(
        titleText: '合集',
        backgroundColor: COLOR.white,
        leadingIconColor: COLOR.black,
      ),
      body: Container(
        // margin: EdgeInsets.only(top: 10.w),
        child: TabBarFilter(
          backgroundColor: COLOR.white,
          tabAlignment: TabAlignment.center,
          tabs: typeTabs,
          tabBarSize: List.generate(typeTabs.length, (i) => Size(70.w, 36.w)),
          tabBarPadding: EdgeInsets.zero,
          enableSlide: true,
          children: typeTabs.mapIndexed((i, e) {
            final tabKey = BaseRefreshTabIndexKey(i);
            return BaseRefreshTabWidget(
              controller,
              tabKey: tabKey,
              child: CustomScrollView(
                slivers: [
                  Obx(
                    () {
                      final data = controller
                          .getData<BloggerVideoCollectionModel>(tabKey);
                      final dataInited = controller.dataInited(tabKey);
                      if (i ==
                          VideoBloggerCollectionPageController
                              .typeTabLongIndex) {
                        return NoDataSliverList.separated(
                          itemCount: data.length,
                          itemBuilder: (ctx, i) => BloggerVideoCollectionCell(
                            data[i],
                            onTapBuy: () => controller.onTapBuy(data[i]),
                          ),
                          separatorBuilder: (ctx, i) => SizedBox(height: 10.w),
                          noData: dataInited,
                        );
                      } else if (i ==
                          VideoBloggerCollectionPageController
                              .typeTabShortIndex) {
                        return HeightedGridView.sliver(
                          crossAxisCount: 2,
                          itemCount: data.length,
                          itemBuilder: (ctx, i) => BloggerVideoCollectionCell(
                            data[i],
                            onTapBuy: () => controller.onTapBuy(data[i]),
                          ),
                          rowSepratorBuilder: (ctx, i) =>
                              SizedBox(height: 10.w),
                          noData: dataInited,
                        );
                      } else {
                        return const SizedBox.shrink();
                      }
                    },
                  )
                ],
              ),
            ).keepAlive;
          }).toList(),
        ).baseMarginHorizontal,
      ),
    );
  }
}
