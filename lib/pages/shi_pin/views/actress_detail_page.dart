import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:yuseman_app/assets/styles.dart';
import 'package:yuseman_app/components/base_refresh/base_refresh_share_tab_widget.dart';
import 'package:yuseman_app/components/circle_image.dart';
import 'package:yuseman_app/components/easy_button.dart';
import 'package:yuseman_app/components/grid_view/heighted_grid_view.dart';
import 'package:yuseman_app/components/image_view.dart';
import 'package:yuseman_app/components/short_widget/video_base_cell.dart';
import 'package:yuseman_app/components/tab_bar/tab_bar_filter.dart';
import 'package:yuseman_app/utils/consts.dart';
import 'package:yuseman_app/utils/extension.dart';
import 'package:yuseman_app/utils/utils.dart';
import 'package:yuseman_app/generate/app_image_path.dart';
import 'package:yuseman_app/model/video_base_model.dart';
import 'package:yuseman_app/theme/color.dart';
import '../controllers/actress_detail_page_controller.dart';

class ActressDetailPage extends GetView<ActressDetailPageController> {
  const ActressDetailPage({super.key});

  Widget _buildProfile() {
    return Obx(() {
      final actress = controller.actress.value;
      return Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Stack(
                children: [
                  CircleImage.network(actress.headImg, size: 80.w),
                  if (actress.showV)
                    Positioned(
                      right: 0,
                      bottom: 0,
                      child: Image.asset(
                        AppImagePath.shi_pin_actress_v,
                        width: 20.w,
                        height: 20.w,
                      ),
                    ),
                ],
              ),
              SizedBox(width: 20.w),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    actress.actressName,
                    style: TextStyle(
                      fontSize: 18.w,
                      fontWeight: FontWeight.bold,
                      color: COLOR.white,
                    ),
                  ),
                  SizedBox(height: 6.w),
                  Text(
                    '片数 ${actress.videoNum}    观看 ${Utils.numFmt(actress.fakePlayNum)}',
                    style: TextStyle(fontSize: 13.w, color: COLOR.white),
                  )
                ],
              )
            ],
          ),
          EasyButton(
            actress.favorite ? '已收藏' : '收藏',
            height: 25.w,
            width: 55.w,
            textStyle: TextStyle(
              color: COLOR.white,
              fontSize: 12.w,
              fontWeight: FontWeight.bold,
            ),
            borderRadius: Styles.borderRadius.all(21.5.w),
            borderColor: COLOR.white,
            borderWidth: 1.5.w,
            onTap: controller.toogleFavorite,
          ),
        ],
      );
    });
  }

  Widget _buildSliverAppBar() {
    return SliverAppBar(
      stretch: true,
      pinned: true,
      leading: IconButton(
        onPressed: () => Get.back(),
        icon: const Icon(
          Consts.defaultBackButtonIcon,
          color: COLOR.white,
        ),
      ),
      bottom: PreferredSize(
        preferredSize: Size.fromHeight(130.w),
        child: Column(
          children: [
            _buildProfile().baseMarginHorizontal,
            SizedBox(height: 10.w),
            SizedBox(
              height: 30.w,
              child: TabBarFilter(
                enableSlide: true,
                backgroundColor: COLOR.transparent,
                tabs: ActressDetailPageController.sortTabs,
                tabController: controller.tabController,
                onTabIndexChange: controller.onTabIndexChange,
                children: const [],
              ),
            ).baseMarginHorizontal,
            Container(
              height: 14.5.w,
              decoration: BoxDecoration(
                color: COLOR.white,
                borderRadius: Styles.borderRadius.top(14.5.w),
              ),
            ),
          ],
        ),
      ),
      elevation: 0.0,
      backgroundColor: COLOR.transparent,
      flexibleSpace: FlexibleSpaceBar(
        background: DecoratedBox(
          position: DecorationPosition.foreground,
          decoration: BoxDecoration(color: COLOR.black.withOpacity(0.5)),
          child: Obx(
            () => ImageView(controller.actress.value.selfImg),
          ),
        ),
      ),
    );
  }

  Widget _buildSliverVideos() {
    return Obx(
      () {
        final data = controller.getCurrentData<VideoBaseModel>();
        final dataInited = controller.currentDataInited;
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
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR.white,
      body: BaseRefreshShareTabWidget(
        controller,
        child: CustomScrollView(
          controller: controller.scrollController,
          slivers: [
            _buildSliverAppBar(),
            DecoratedSliver(
              decoration: const BoxDecoration(color: COLOR.white),
              sliver: SliverPadding(
                padding: EdgeInsets.only(left: 15.w, right: 15.w),
                sliver: _buildSliverVideos(),
              ),
            ),
            SliverFillRemaining(
              hasScrollBody: false,
              child: Container(color: COLOR.white),
            )
          ],
        ),
      ),
    );
  }
}
