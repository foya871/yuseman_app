import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:yuseman_app/assets/styles.dart';
import 'package:yuseman_app/components/ad_banner/top_icon_rect_ad.dart';
import 'package:yuseman_app/components/base_refresh/base_refresh_share_tab_widget.dart';
import 'package:yuseman_app/components/grid_view/heighted_grid_view.dart';
import 'package:yuseman_app/components/short_widget/video_base_cell.dart';
import 'package:yuseman_app/utils/enum.dart';
import 'package:yuseman_app/utils/extension.dart';
import 'package:yuseman_app/generate/app_image_path.dart';
import 'package:yuseman_app/theme/color.dart';
import '../shi_pin_tab_base_widget.dart';
import 'shi_pin_tab_videos_sort_and_layout_base_controller.dart';

abstract class ShiPinTabVideosSortAndLayoutBaseWidget
    extends ShiPinTabBaseWidget {
  const ShiPinTabVideosSortAndLayoutBaseWidget(
      {super.key, required super.controllerTag});

  ShiPinTabVideosSortAndLayoutBaseController get controller;

  @protected
  Widget buildHeader();

  Widget _buildTabBar(ShiPinTabVideosSortAndLayoutBaseController _) => TabBar(
        controller: _.tabController,
        tabs: controller.tabs.map((e) => Text(e)).toList(),
        labelStyle: TextStyle(
          color: COLOR.color_1a1d29,
          fontSize: 14.w,
          fontWeight: FontWeight.w500,
        ),
        tabAlignment: TabAlignment.start,
        isScrollable: true,
        labelPadding: EdgeInsets.only(right: 23.w),
        unselectedLabelStyle: TextStyle(
          color: COLOR.color_8e8e93,
          fontSize: 14.w,
        ),
        indicator: const BoxDecoration(),
        dividerColor: COLOR.transparent,
        dividerHeight: 0,
      );

  Widget _buildLayoutSwitch(ShiPinTabVideosSortAndLayoutBaseController _) =>
      Obx(
        () {
          final small = _.layout.value == VideoLayout.small;
          return Image.asset(
            small
                ? AppImagePath.shi_pin_layout_to_big
                : AppImagePath.shi_pin_layout_to_small,
            width: 15.w,
            height: 15.w,
          ).onTap(_.toggleLayout);
        },
      );

  Widget _buildTabBarRow(ShiPinTabVideosSortAndLayoutBaseController _) =>
      Container(
        padding: EdgeInsets.symmetric(vertical: 10.w),
        child: Row(
          children: [
            Expanded(child: _buildTabBar(_)),
            22.horizontalSpace,
            _buildLayoutSwitch(_),
          ],
        ),
      );

  Widget _buildSilverVideos(ShiPinTabVideosSortAndLayoutBaseController _) =>
      Obx(() {
        final small = _.layout.value == VideoLayout.small;
        final data = _.getCurrentData();
        final dataInited = _.currentDataInited;
        return HeightedGridView.sliver(
          crossAxisCount: small ? 2 : 1,
          itemCount: data.length,
          itemBuilder: (ctx, i) => small
              ? VideoBaseCell.small(
                  data[i],
                  showTagCommentRow: true,
                  classifyId: controller.classify.classifyId,
                )
              : VideoBaseCell.big(
                  data[i],
                  showTagCommentRow: true,
                  classifyId: controller.classify.classifyId,
                ),
          rowSepratorBuilder: (context, index) => 12.verticalSpaceFromWidth,
          noData: dataInited,
        );
      });

  Widget _buildAd() => const TopIconRectAd(AdPlaceNameEnum.INDEXBANNER);

  Widget _buildHeader(ShiPinTabVideosSortAndLayoutBaseController _) =>
      Container(
        decoration: BoxDecoration(
          color: COLOR.white,
          borderRadius: Styles.borderRadius.top(14.5.w),
        ),
        padding:
            EdgeInsets.only(top: 14.5.w, left: 15.w, right: 15.w, bottom: 10.w),
        child: Column(
          children: [
            buildHeader(),
            _buildTabBarRow(_),
          ],
        ),
      );

  Widget _buildBody(ShiPinTabVideosSortAndLayoutBaseController _) =>
      BaseRefreshShareTabWidget(
        _,
        headerColor: COLOR.white,
        child: CustomScrollView(
          slivers: [
            _buildAd().marginHorizontal(15.w).sliver,
            10.verticalSpaceFromWidth.sliver,
            _buildHeader(_).sliver,
            DecoratedSliver(
              decoration: const BoxDecoration(color: COLOR.white),
              sliver: _buildSilverVideos(_).sliverPaddingHorizontal(15.w),
            ),
            SliverFillRemaining(
              fillOverscroll: true,
              child: Container(color: COLOR.white),
            )
          ],
        ),
      );

  @override
  Widget build(BuildContext context) {
    final _ = controller;
    return Scaffold(body: _buildBody(_));
  }
}
