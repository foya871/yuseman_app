import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:yuseman_app/assets/styles.dart';
import 'package:yuseman_app/components/base_refresh/base_refresh_tab_key.dart';
import 'package:yuseman_app/components/base_refresh/base_refresh_tab_widget.dart';
import 'package:yuseman_app/components/image_view.dart';
import 'package:yuseman_app/components/no_more/no_data_masonry_grid_view.dart';
import 'package:yuseman_app/components/short_widget/video_type_banner.dart';
import 'package:yuseman_app/components/tab_bar_indicator/easy_bezier_indicator.dart';
import 'package:yuseman_app/utils/extension.dart';
import 'package:yuseman_app/utils/utils.dart';
import 'package:yuseman_app/model/video_base_model.dart';
import 'package:yuseman_app/routes/routes.dart';
import 'package:yuseman_app/theme/color.dart';
import 'short_discover_page_controller.dart';

class ShortDiscoverPage extends GetView<ShortDiscoverPageController> {
  final double topHeight;

  const ShortDiscoverPage({super.key, required this.topHeight});

  ///头部tab
  Widget _buildTabHeaders() {
    final titles = ShortDiscoverPageController.tabs;
    return TabBar(
      tabs: titles.map((e) => Tab(text: e)).toList(),
      isScrollable: true,
      tabAlignment: TabAlignment.center,
      dividerHeight: 0,
      indicator: EasyBezierIndicator(
        color: COLOR.color_ffe585,
      ),
      labelStyle: kTextStyle(COLOR.color_ffe585,
          fontsize: 16.w, weight: FontWeight.w600),
      unselectedLabelStyle: kTextStyle(COLOR.color_d3d3d3,
          fontsize: 15.w, weight: FontWeight.w500),
      labelPadding: EdgeInsets.symmetric(horizontal: 10.w),
      indicatorPadding: EdgeInsets.only(bottom: 8.w),
    );
  }

  _buildVideos(List<VideoBaseModel> items, bool dataInited) {
    return NoDataMasonryGridView.count(
      mainAxisSpacing: 15.w,
      crossAxisSpacing: 10.w,
      crossAxisCount: 2,
      noData: dataInited,
      itemBuilder: (context, index) {
        final itemW = (Get.width - 30.w - 10.w) / 2.0;
        final item = items[index];
        return SizedBox(
          width: itemW,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                height: 223.w,
                width: itemW,
                clipBehavior: Clip.hardEdge,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10.w),
                ),
                child: Stack(
                  children: [
                    Positioned.fill(child: ImageView(item.hCover)),
                    Positioned(
                      left: 0,
                      right: 0,
                      bottom: 0,
                      height: 30.w,
                      child: Container(
                        decoration:
                            BoxDecoration(image: Styles.gradient.gradientImage),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text(
                              '观看:${Utils.numFmtCh(item.fakeWatchNum ?? 0)}',
                              style: kTextStyle(Colors.white, fontsize: 12.w),
                            ).marginLeft(5.w),
                            Text(
                              Utils.secondsToTime(item.playTime ?? 0),
                              style: kTextStyle(Colors.white, fontsize: 12.w),
                            ).marginRight(5.w),
                          ],
                        ),
                      ),
                    ),
                    Positioned(
                      top: 0,
                      right: 0,
                      child: VideoTypeBanner(
                        videoType: item.videoType!,
                        price: item.price,
                      ),
                    )
                  ],
                ),
              ),
              SizedBox(height: 5.w),
              SizedBox(
                width: itemW,
                child: Text(
                  item.title ?? '',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: kTextStyle(COLOR.black, fontsize: 13.w),
                ),
              )
            ],
          ),
        ).onTap(() {
          Get.toShortVideoPlay(
            items.map((e) => e.videoId ?? 0).toList(),
            idx: index,
          );
        });
      },
      itemCount: items.length,
    );
  }

  _buildTabBoxs() {
    final items = ShortDiscoverPageController.tabs;
    return TabBarView(
      children: items.mapIndexed(
        (i, e) {
          final tabKey = BaseRefreshTabIndexKey(i);
          return Container(
            decoration: BoxDecoration(
              borderRadius: Styles.borderRadius.top(14.5.w),
              color: COLOR.white,
            ),
            padding: EdgeInsets.only(top: 14.5.w),
            child: BaseRefreshTabWidget(
              controller,
              tabKey: tabKey,
              child: Obx(() {
                final data = controller.getData<VideoBaseModel>(tabKey);
                final dataInited = controller.dataInited(tabKey);
                return _buildVideos(data, dataInited);
              }),
            ).baseMarginHorizontal,
          ).keepAlive;
        },
      ).toList(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR.black,
      body: DefaultTabController(
        length: ShortDiscoverPageController.tabs.length,
        child: Column(
          children: [
            SizedBox(height: 5.w + topHeight),
            Align(
              alignment: Alignment.centerLeft,
              child: _buildTabHeaders().marginLeft(5.w),
            ),
            SizedBox(height: 10.w),
            Expanded(child: _buildTabBoxs()),
          ],
        ),
      ),
    );
  }
}
