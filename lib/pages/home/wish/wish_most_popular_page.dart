import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:yuseman_app/routes/routes.dart';
import 'package:yuseman_app/theme/color.dart';
import 'package:yuseman_app/components/app_bar/app_bar_view.dart';
import 'package:yuseman_app/components/common_permission_alert.dart';
import 'package:yuseman_app/components/image_view.dart';
import 'package:yuseman_app/components/text_view.dart';
import 'package:yuseman_app/utils/extension.dart';
import 'package:yuseman_app/generate/app_image_path.dart';

import 'package:yuseman_app/components/base_refresh/base_refresh_widget.dart';
import 'package:yuseman_app/components/no_more/no_data.dart';
import 'package:yuseman_app/components/no_more/no_more.dart';
import 'package:yuseman_app/model/wish/wish_ranking_model.dart';
import 'wish_dialog_view.dart';
import 'wish_most_popular_page_controller.dart';

class WishMostPopularPage extends GetView<WishMostPopularPageController> {
  const WishMostPopularPage({super.key});

  @override
  Widget build(BuildContext context) {
    return _buildBodyView();
  }

  _buildBodyView() {
    return Container(
      color: COLOR.black,
      child: Stack(
        children: [
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: ImageView(
              AppImagePath.home_wish_pupular_bg,
              width: double.infinity,
              height: 333.w,
            ),
          ),
          Positioned.fill(
            child: Column(
              children: [
                AppBarView(
                  shadowColor: COLOR.transparent,
                  backgroundColor: COLOR.transparent,
                  iconTheme: const IconThemeData(color: COLOR.color_ABABAB),
                  titleWidget: Obx(() => TextView(
                      "第${controller.currentRanking.value}期 期待漫画版",
                      textColor: COLOR.white)),
                ),
                Expanded(
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 15.w),
                    child: Column(
                      children: [
                        SizedBox(height: 10.w),
                        ImageView(
                          AppImagePath.home_wish_hint,
                          width: double.infinity,
                          height: 38.w,
                        ),
                        SizedBox(height: 20.w),
                        ImageView(
                          AppImagePath.home_wish_button_wish,
                          height: 35.w,
                          fit: BoxFit.fill,
                        ).onTap(() async {
                          if (controller.userService.isVIP) {
                            await SmartDialog.show(
                              clickMaskDismiss: true,
                              builder: (context) => WishDialogView(),
                            );
                            controller.getWishFountain(isRefresh: true);
                          } else {
                            permissionToast(
                              Get.context!,
                              desc: "",
                              info: '成为VIP方可许愿',
                              oktitle: '开通会员',
                              okAction: () => Get.toVip(),
                            );
                          }
                        }),
                        SizedBox(height: 10.w),
                        TextView(
                          "截止时间：${controller.deadline}",
                          textSize: 13.w,
                          textColor: COLOR.color_d7c88f,
                        ),
                        Expanded(
                          child: BaseRefreshWidget(
                            controller,
                            child: PagedListView<int, WishRankingModel>(
                              pagingController: controller.pagingController,
                              padding: EdgeInsets.all(15.w),
                              builderDelegate:
                                  PagedChildBuilderDelegate<WishRankingModel>(
                                      firstPageProgressIndicatorBuilder:
                                          (context) => const SizedBox.shrink(),
                                      newPageProgressIndicatorBuilder:
                                          (context) => const SizedBox.shrink(),
                                      noMoreItemsIndicatorBuilder: (context) =>
                                          const NoMore(),
                                      noItemsFoundIndicatorBuilder: (context) =>
                                          const NoData(),
                                      itemBuilder: (context, value, index) {
                                        return _buildItemView(value, index + 1);
                                      }),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }

  _buildItemView(WishRankingModel model, int index) {
    return Container(
      key: ValueKey(index),
      margin: EdgeInsets.only(bottom: 20.w),
      child: Row(
        children: [
          index == 1 || index == 2 || index == 3
              ? ImageView(
                  "assets/common/icon_popular_$index.png",
                  width: 25.w,
                  height: 25.w,
                )
              : Container(
                  width: 25.w,
                  height: 25.w,
                  decoration: const BoxDecoration(
                    color: COLOR.color_2b2d36,
                    shape: BoxShape.circle,
                  ),
                  alignment: Alignment.center,
                  child: TextView(
                    index.toString(),
                  ),
                ),
          SizedBox(width: 5.w),
          Expanded(
            child: TextView(
              model.comicsTitle ?? "",
              textColor: COLOR.white,
              textSize: 15.w,
              maxLines: 1,
              textAlign: TextAlign.left,
            ),
          ),
          SizedBox(width: 10.w),
          TextView(
            "助力人数：${model.supportCount ?? 0}",
            textColor: COLOR.color_9f9f9f,
            textSize: 13.w,
            maxLines: 1,
          ),
          SizedBox(width: 10.w),
          InkWell(
            onTap: () {
              controller.wishHelp(model);
            },
            child: Container(
              width: 55.w,
              height: 25.w,
              decoration: model.supportFlag == true
                  ? BoxDecoration(
                      border: Border.all(
                        color: COLOR.color_998950,
                        width: 1.w,
                      ),
                      borderRadius: BorderRadius.circular(13.w),
                    )
                  : BoxDecoration(
                      color: COLOR.color_ffe585,
                      borderRadius: BorderRadius.circular(13.w),
                    ),
              alignment: Alignment.center,
              child: TextView(
                model.supportFlag == true ? "已助力" : "助力",
                textSize: 13.w,
                textColor: model.supportFlag == true
                    ? COLOR.color_998950
                    : COLOR.black,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
