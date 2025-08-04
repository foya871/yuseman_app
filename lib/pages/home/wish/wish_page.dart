import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:yuseman_app/pages/home/wish/wish_item_view.dart';
import 'package:yuseman_app/routes/routes.dart';
import 'package:yuseman_app/routes/routes_parameters_jump.dart';
import 'package:yuseman_app/theme/color.dart';
import 'package:yuseman_app/components/app_bar/app_bar_view.dart';
import 'package:yuseman_app/components/base_refresh/base_refresh_widget.dart';
import 'package:yuseman_app/components/image_view.dart';
import 'package:yuseman_app/components/text_view.dart';
import 'package:yuseman_app/utils/extension.dart';
import 'package:yuseman_app/generate/app_image_path.dart';

import 'package:yuseman_app/components/common_permission_alert.dart';
import 'package:yuseman_app/components/no_more/no_data.dart';
import 'package:yuseman_app/components/no_more/no_more.dart';
import 'package:yuseman_app/model/wish/wish_comics_model.dart';
import 'wish_dialog_view.dart';
import 'wish_page_controller.dart';

class WishPage extends GetView<WishPageController> {
  const WishPage({super.key});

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
              AppImagePath.home_wish_bg,
              width: double.infinity,
              height: 333.w,
            ),
          ),
          Positioned.fill(
            child: Column(
              children: [
                const AppBarView(
                  shadowColor: COLOR.transparent,
                  backgroundColor: COLOR.transparent,
                  iconTheme: IconThemeData(color: COLOR.color_ABABAB),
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
                      //立即许愿、当前榜单
                      _buildButtonView(),
                      SizedBox(height: 15.w),
                      Expanded(
                        child: BaseRefreshWidget(controller,
                            child: PagedListView<int, WishComicsModel>(
                              pagingController: controller.pagingController,
                              padding: EdgeInsets.all(15.w),
                              builderDelegate:
                                  PagedChildBuilderDelegate<WishComicsModel>(
                                      firstPageProgressIndicatorBuilder:
                                          (context) => const SizedBox.shrink(),
                                      newPageProgressIndicatorBuilder:
                                          (context) => const SizedBox.shrink(),
                                      noMoreItemsIndicatorBuilder: (context) =>
                                          const NoMore(),
                                      noItemsFoundIndicatorBuilder: (context) =>
                                          const NoData(),
                                      itemBuilder: (context, value, index) {
                                        return _buildItemView(value);
                                      }),
                            )),
                      ),
                    ],
                  ),
                ))
              ],
            ),
          ),
        ],
      ),
    );
  }

  _buildButtonView() {
    return SizedBox(
      height: 35.w,
      child: Row(
        children: [
          Expanded(
            flex: 1,
            child: ImageView(
              AppImagePath.home_wish_button_wish,
              height: 35.w,
              fit: BoxFit.fill,
            ).onTap(() {
              if (controller.userService.isVIP) {
                SmartDialog.show(
                  clickMaskDismiss: true,
                  builder: (context) => WishDialogView(),
                );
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
          ),
          SizedBox(width: 12.w),
          Expanded(
            flex: 1,
            child: ImageView(
              AppImagePath.home_wish_button_most_popular,
              height: 35.w,
              fit: BoxFit.fill,
            ).onTap(() {
              if (controller.currentRanking.value > 0) {
                Get.toWishRanking(
                    currentRanking: controller.currentRanking.value);
              }
            }),
          ),
        ],
      ),
    );
  }

  _buildItemView(WishComicsModel model) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextView(
          "第${model.number ?? 0}期",
          textColor: COLOR.white,
          textSize: 18.w,
        ),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: model.comicsInfos?.length ?? 0,
          padding: EdgeInsets.symmetric(vertical: 10.w),
          itemBuilder: (context, index) {
            return WishItemView(model: model.comicsInfos?[index]);
          },
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            mainAxisSpacing: 9.w,
            crossAxisSpacing: 14.w,
            childAspectRatio: 109.w / 198.w,
          ),
        ),
      ],
    );
  }
}
