import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/model/video_base_model.dart';
import 'package:yuseman_app/assets/styles.dart';
import 'package:yuseman_app/components/app_bar/extend_transparent_app_bar.dart';
import 'package:yuseman_app/components/base_refresh/base_refresh_tab_key.dart';
import 'package:yuseman_app/components/base_refresh/base_refresh_tab_widget.dart';
import 'package:yuseman_app/components/grid_view/heighted_grid_view.dart';
import 'package:yuseman_app/components/image_view.dart';
import 'package:yuseman_app/components/short_widget/video_base_cell.dart';
import 'package:yuseman_app/components/tab_bar_indicator/easy_fixed_indicator.dart';
import 'package:yuseman_app/utils/extension.dart';
import 'package:yuseman_app/generate/app_image_path.dart';
import 'package:yuseman_app/theme/color.dart';
import '../controllers/video_choice_detail_page_controller.dart';

// 专题详情页

class VideoChoiceDetailPage extends GetView<VideoChoiceDetailPageController> {
  const VideoChoiceDetailPage({super.key});

  Widget _buildTabBar() {
    return Container(
      alignment: Alignment.bottomCenter,
      height: 25.w,
      width: 200.w,
      child: TabBar(
        tabAlignment: TabAlignment.fill,
        tabs: VideoChoiceDetailPageController.sortTabs
            .map((e) => Tab(text: e))
            .toList(),
        dividerColor: COLOR.transparent,
        dividerHeight: 0,
        indicator: EasyFixedIndicator(
          color: COLOR.white,
          width: 65.w,
          height: 25.w,
          borderRadius: Styles.borderRadius.top(15.w),
        ),
        labelColor: COLOR.black,
        labelStyle: TextStyle(fontSize: 15.w),
        unselectedLabelColor: COLOR.white,
        unselectedLabelStyle: TextStyle(fontSize: 15.w),
        indicatorPadding: EdgeInsets.only(bottom: 0.w),
      ),
    );
  }

  Widget _buildTabBarView() {
    return TabBarView(
      children: VideoChoiceDetailPageController.sortTabs.mapIndexed((i, e) {
        final tabKey = BaseRefreshTabIndexKey(i);
        return Container(
          color: COLOR.white,
          padding: EdgeInsets.only(top: 13.w),
          child: BaseRefreshTabWidget(
            controller,
            tabKey: tabKey,
            child: CustomScrollView(
              slivers: [
                Obx(() {
                  final data = controller.getData<VideoBaseModel>(tabKey);
                  final dataInited = controller.dataInited(tabKey);
                  return HeightedGridView.sliver(
                    crossAxisCount: 2,
                    itemCount: data.length,
                    itemBuilder: (ctx, i) => VideoBaseCell.small(
                      data[i],
                      videoListGetter: () => data,
                    ),
                    rowSepratorBuilder: (ctx, i) => SizedBox(height: 15.w),
                    noData: dataInited,
                  );
                })
              ],
            ),
          ).baseMarginHorizontal,
        ).keepAlive;
      }).toList(),
    );
  }

  Widget _buildChoiceTitle() {
    return Container(
      height: 35.w,
      width: 150.w,
      decoration: const BoxDecoration(
        image: DecorationImage(
          fit: BoxFit.fitWidth,
          image: AssetImage(AppImagePath.shi_pin_choice_detail_tab_bg_short),
        ),
      ),
      alignment: const Alignment(-0.35, 0),
      child: Text(
        controller.choice.choiceTitle,
        style: TextStyle(
          fontSize: 15.w,
          color: COLOR.black,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildAppBarRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        _buildChoiceTitle(),
        SizedBox(width: 10.w),
        _buildTabBar(),
      ],
    );
  }

  Widget _buildBody() {
    return Column(
      children: [
        _buildAppBarRow(),
        Expanded(child: _buildTabBarView()),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final bgImageHeight = 195.w + ScreenUtil().statusBarHeight;
    final titleBgHeight = 49.w;
    final titleBgOffset = bgImageHeight - titleBgHeight;
    return DefaultTabController(
      length: VideoChoiceDetailPageController.sortTabs.length,
      child: Scaffold(
        extendBodyBehindAppBar: true,
        appBar: ExtendTransparentAppBar(backColor: COLOR.white),
        body: Stack(
          children: [
            DecoratedBox(
              position: DecorationPosition.foreground,
              decoration: BoxDecoration(color: COLOR.black.withAlpha(153)),
              child: Container(
                height: 1.sh,
                alignment: Alignment.topCenter,
                child: ImageView(
                  controller.choice.coverImg,
                  height: bgImageHeight,
                ),
              ),
            ),
            Positioned.fill(top: titleBgOffset, child: _buildBody()),
          ],
        ),
      ),
    );
  }
}
