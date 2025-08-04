import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:yuseman_app/components/app_bar/app_bar_view.dart';
import 'package:yuseman_app/components/base_refresh/base_refresh_simple_widget.dart';
import 'package:yuseman_app/components/grid_view/heighted_grid_view.dart';
import 'package:yuseman_app/components/no_more/no_data_sliver_list.dart';
import 'package:yuseman_app/components/short_widget/video_base_cell.dart';
import 'package:yuseman_app/utils/extension.dart';
import 'package:yuseman_app/generate/app_image_path.dart';
import 'package:yuseman_app/theme/color.dart';
import '../controllers/blogger_collection_detail_page_controller.dart';

class BloggerCollectionDetailPage
    extends GetView<BloggerCollectionDetailPageController> {
  const BloggerCollectionDetailPage({super.key});

  Widget _buildBuyButton(double btnHeight) {
    return Container(
      height: btnHeight,
      width: 345.w,
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage(AppImagePath.blogger_collection_buy_btn_bg),
          fit: BoxFit.cover,
        ),
      ),
      alignment: Alignment.center,
      child: Text(
        '${controller.collection.value.price.toStringAsShort()}金币 立即解锁',
        style: TextStyle(
          color: COLOR.black,
          fontSize: 16.w,
          fontWeight: FontWeight.bold,
        ),
      ),
    ).onTap(controller.onTapBuy);
  }

  Widget _buildVideos() {
    return BaseRefreshSimpleWidget(
      controller,
      child: CustomScrollView(
        slivers: [
          Obx(() {
            final data = controller.data;
            final dataInited = controller.dataInited;
            if (controller.collection.value.isLong) {
              return NoDataSliverList.separated(
                itemCount: data.length,
                itemBuilder: (ctx, i) => VideoBaseCell.tile(
                  data[i],
                  isBuy: controller.isBuy.value,
                ),
                separatorBuilder: (ctx, i) => SizedBox(height: 10.w),
                noData: dataInited,
              );
            } else if (controller.collection.value.isShort) {
              return HeightedGridView.sliver(
                crossAxisCount: 2,
                itemCount: data.length,
                itemBuilder: (ctx, i) => VideoBaseCell.smallVertical(
                  data[i],
                  isBuy: controller.isBuy.value,
                  videoListGetter: () => data,
                ),
                rowSepratorBuilder: (ctx, i) => SizedBox(height: 15.w),
                noData: dataInited,
              );
            } else {
              return const SizedBox.shrink().sliver;
            }
          }),
        ],
      ),
    );
  }

  Widget _buildBody() {
    final btnHeight = 46.w;
    final bottomHeight = ScreenUtil().bottomBarHeight + btnHeight;
    return Stack(
      children: [
        Column(
          children: [
            Expanded(child: _buildVideos()),
            SizedBox(height: bottomHeight + 10.w)
          ],
        ),
        Positioned(
          bottom: 0,
          child: Obx(() {
            if (!controller.isBuy.value) {
              return Container(
                height: bottomHeight,
                color: COLOR.white,
                alignment: Alignment.topCenter,
                child: _buildBuyButton(btnHeight),
              );
            } else {
              return const SizedBox.shrink();
            }
          }),
        )
      ],
    ).baseMarginHorizontal;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR.white,
      appBar: AppBarView(
        backgroundColor: COLOR.white,
        titleWidget:
            Obx(() => Text(controller.collection.value.collectionName)),
        leadingIconColor: COLOR.black,
      ),
      body: _buildBody(),
    );
  }
}
