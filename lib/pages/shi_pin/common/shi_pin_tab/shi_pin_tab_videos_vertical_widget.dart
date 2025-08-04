import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/model/video_base_model.dart';

import 'package:yuseman_app/assets/styles.dart';
import 'package:yuseman_app/components/base_refresh/base_refresh_tab_key.dart';
import 'package:yuseman_app/components/base_refresh/base_refresh_tab_widget.dart';
import 'package:yuseman_app/components/grid_view/heighted_grid_view.dart';
import 'package:yuseman_app/components/short_widget/video_base_cell.dart';
import 'package:yuseman_app/components/tab_bar/tab_bar_filter.dart';
import 'package:yuseman_app/theme/color.dart';
import 'shi_pin_tab_base_widget.dart';
import 'shi_pin_tab_videos_latest_controller.dart';
import 'shi_pin_tab_videos_vertical_controller.dart';
import 'package:yuseman_app/utils/extension.dart';

class ShiPinTabVideosVerticalWidget extends ShiPinTabBaseWidget {
  const ShiPinTabVideosVerticalWidget(
      {super.key, required super.controllerTag});

  Widget _buildSliverVideos(ShiPinTabVideosVerticalController _) {
    return TabBarFilter(
      tabs: ShiPinTabVideosLatestController.sortTabs,
      // backgroundColor: _.classify.isAnime ? COLOR.color_271648 : null,
      children: ShiPinTabVideosLatestController.sortTabs
          .mapIndexed(
            (i, e) => BaseRefreshTabWidget(
              _,
              tabKey: BaseRefreshTabIndexKey(i),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: Styles.borderRadius.top(14.5.w),
                  color: COLOR.white,
                ),
                padding: EdgeInsets.only(top: 14.5.w, left: 15.w, right: 15.w),
                child: CustomScrollView(
                  slivers: [
                    Obx(
                      () {
                        final tabKey = BaseRefreshTabIndexKey(i);
                        final data = _.getData<VideoBaseModel>(tabKey);
                        return HeightedGridView.sliver(
                          crossAxisCount: 2,
                          itemCount: data.length,
                          itemBuilder: (ctx, i) => VideoBaseCell.smallVertical(
                            data[i],
                            videoListGetter: () => data,
                          ),
                          rowSepratorBuilder: (ctx, i) =>
                              SizedBox(height: 15.w),
                          noData: _.dataInited(tabKey),
                        );
                      },
                    ),
                    Container(color: COLOR.white, height: 45.w).sliver,
                  ],
                ),
              ),
            ).keepAlive,
          )
          .toList(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final _ = Get.find<ShiPinTabVideosVerticalController>(tag: controllerTag);
    return Scaffold(body: _buildSliverVideos(_));
  }
}
