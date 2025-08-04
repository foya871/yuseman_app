import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/model/video_base_model.dart';

import 'package:yuseman_app/assets/styles.dart';
import 'package:yuseman_app/components/base_refresh/base_refresh_tab_key.dart';
import 'package:yuseman_app/components/base_refresh/base_refresh_tab_widget.dart';
import 'package:yuseman_app/components/no_more/no_data_sliver_list.dart';
import 'package:yuseman_app/components/short_widget/video_base_cell.dart';
import 'package:yuseman_app/components/tab_bar/tab_bar_filter.dart';
import 'package:yuseman_app/utils/extension.dart';
import 'package:yuseman_app/theme/color.dart';
import 'shi_pin_tab_base_widget.dart';
import 'shi_pin_tab_videos_big_controller.dart';
import 'shi_pin_tab_videos_latest_controller.dart';

class ShiPinTabVideosBigWidget extends ShiPinTabBaseWidget {
  const ShiPinTabVideosBigWidget({super.key, required super.controllerTag});

  Widget _buildSliverVideos(ShiPinTabVideosBigController _) {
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
                        return NoDataSliverList.separated(
                          itemCount: data.length,
                          itemBuilder: (ctx, i) => VideoBaseCell.big(
                            data[i],
                            videoListGetter: () => data,
                          ),
                          separatorBuilder: (ctx, i) => SizedBox(height: 15.w),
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
    final _ = Get.find<ShiPinTabVideosBigController>(tag: controllerTag);
    return Scaffold(body: _buildSliverVideos(_));
  }
}
