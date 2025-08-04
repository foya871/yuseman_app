import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/model/tag/tags_model.dart';
import 'package:yuseman_app/generate/app_image_path.dart';

import 'package:yuseman_app/components/app_bar/app_bar_view.dart';
import 'package:yuseman_app/components/base_page/base_error_widget.dart';
import 'package:yuseman_app/components/base_page/base_loading_widget.dart';
import 'package:yuseman_app/components/base_refresh/base_refresh_tab_key.dart';
import 'package:yuseman_app/components/base_refresh/base_refresh_tab_widget.dart';
import 'package:yuseman_app/components/divider/default_divider.dart';
import 'package:yuseman_app/components/grid_view/heighted_grid_view.dart';
import 'package:yuseman_app/components/no_more/no_data.dart';
import 'package:yuseman_app/components/short_widget/video_base_cell.dart';
import 'package:yuseman_app/components/tab_bar_indicator/easy_bezier_indicator.dart';
import 'package:yuseman_app/utils/extension.dart';
import 'package:yuseman_app/model/video_base_model.dart';
import 'package:yuseman_app/theme/color.dart';
import '../controllers/video_tag_list_page_controller.dart';

class VideoTagListPage extends GetView<VideoTagListPageController> {
  const VideoTagListPage({super.key});

  Widget _buildTypeTabBar() {
    return TabBar(
      tabs:
          VideoTagListPageController.typeTabs.map((e) => Tab(text: e)).toList(),
      isScrollable: true,
      tabAlignment: TabAlignment.start,
      dividerColor: COLOR.transparent,
      dividerHeight: 0,
      indicator: EasyBezierIndicator(color: COLOR.color_ff813e),
      labelStyle: TextStyle(
        color: COLOR.color_ff813e,
        fontSize: 12.w,
        fontWeight: FontWeight.bold,
      ),
      unselectedLabelStyle: TextStyle(color: COLOR.black, fontSize: 12.w),
      indicatorPadding: EdgeInsets.only(bottom: 10.w),
      padding: EdgeInsets.zero,
      labelPadding: EdgeInsets.symmetric(horizontal: 7.5.w),
    ).marginHorizontal(7.5.w);
  }

  Widget _buildOneTag(int typeTabIndex, TagsModel tag,
      {required bool selected}) {
    return Text(
      tag.tagsTitle ?? '',
      style: TextStyle(
        fontSize: 12.w,
        color: selected ? COLOR.color_ff813e : COLOR.color_1a1d29,
        fontWeight: selected ? FontWeight.bold : null,
      ),
    ).onTap(() => controller.onTapTag(typeTabIndex, tag));
  }

  Widget _buildTagList(int typeTabIndex) {
    return Wrap(
      spacing: 20.w,
      runSpacing: 10.w,
      children: controller.tagList[typeTabIndex]
          .mapIndexed(
            (i, e) => Obx(
              () {
                final selected =
                    controller.selectedTags[typeTabIndex]?.tagsId == e.tagsId;
                return _buildOneTag(typeTabIndex, e, selected: selected);
              },
            ),
          )
          .toList(),
    );
  }

  Widget _buildSortTabBar(int typeTabIndex) {
    return Obx(() {
      return Row(
        children: VideoTagListPageController.sortTabs
            .mapIndexed(
              (i, e) {
                final selected =
                    controller.selectedSortIndex[typeTabIndex] == i;
                return Text(
                  e,
                  style: TextStyle(
                    color: selected ? COLOR.color_ff813e : COLOR.color_1a1d29,
                    fontSize: 12.w,
                    fontWeight: selected ? FontWeight.bold : null,
                  ),
                ).onTap(() => controller.onTapSortTab(typeTabIndex, i));
              },
            )
            .toList()
            .joinWidth(20.w),
      );
    });
  }

  Widget _buildTypeTabBarView() {
    return TabBarView(
      children: VideoTagListPageController.typeTabs.mapIndexed(
        (typeTabIndex, e) {
          if (controller.tagList[typeTabIndex].isEmpty) {
            return const NoData();
          }
          final tabKey = BaseRefreshTabIndexKey(typeTabIndex);
          return BaseRefreshTabWidget(
            controller,
            tabKey: tabKey,
            child: CustomScrollView(
              slivers: [
                SizedBox(height: 10.w).sliver,
                _buildTagList(typeTabIndex).baseMarginHorizontal.sliver,
                SizedBox(height: 10.w).sliver,
                const DefaultDivider().sliver,
                SizedBox(height: 10.w).sliver,
                _buildSortTabBar(typeTabIndex).baseMarginHorizontal.sliver,
                SizedBox(height: 10.w).sliver,
                Image.asset(AppImagePath.shi_pin_classify_divider, height: 7.w)
                    .sliver,
                SizedBox(height: 10.w).sliver,
                SliverPadding(
                  padding: EdgeInsets.symmetric(horizontal: 15.w),
                  sliver: Obx(() {
                    final data = controller.getData<VideoBaseModel>(tabKey);
                    final dataInited = controller.dataInited(tabKey);
                    return HeightedGridView.sliver(
                      crossAxisCount: 2,
                      itemCount: data.length,
                      itemBuilder: (ctx, i) => typeTabIndex ==
                              VideoTagListPageController.typeTabIndexLong
                          ? VideoBaseCell.small(data[i])
                          : VideoBaseCell.smallVertical(data[i]),
                      rowSepratorBuilder: (ctx, i) => SizedBox(height: 15.w),
                      noData: dataInited,
                    );
                  }),
                )
              ],
            ),
          ).keepAlive;
        },
      ).toList(),
    );
  }

  Widget _buildBody() {
    return DefaultTabController(
      length: VideoTagListPageController.typeTabs.length,
      child: Column(
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: _buildTypeTabBar(),
          ),
          SizedBox(height: 9.8.w),
          const DefaultDivider(),
          Expanded(child: _buildTypeTabBarView()),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR.white,
      appBar: const AppBarView(
        titleText: '分类',
        backgroundColor: COLOR.white,
        leadingIconColor: COLOR.black,
      ),
      body: controller.obx(
        (_) => _buildBody(),
        onLoading: const BaseLoadingWidget(),
        onError: (_) => const BaseErrorWidget(),
      ),
    );
  }
}
