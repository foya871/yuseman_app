import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:yuseman_app/routes/routes.dart';
import 'package:yuseman_app/assets/assets.dart';
import 'package:yuseman_app/components/app_bar/app_bar_view.dart';
import 'package:yuseman_app/components/base_refresh/base_refresh_widget.dart';
import 'package:yuseman_app/components/no_more/no_data.dart';
import 'package:yuseman_app/components/no_more/no_more.dart';
import 'package:yuseman_app/components/text_view.dart';

import 'package:yuseman_app/components/image_view.dart';
import 'package:yuseman_app/model/mine/fans_follower_model.dart';
import 'package:yuseman_app/theme/color.dart';
import 'followers_fans_page_controller.dart';

class FollowersFansPage extends GetView<FollowersFansPageController> {
  const FollowersFansPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBarView(
        backgroundColor: Colors.white,
        titleWidget: Obx(() => TextView(controller.title.value)),
        iconTheme: const IconThemeData(color: COLOR.black),
      ),
      body: _bodyViews(),
    );
  }

  _bodyViews() {
    return Container(
      width: double.infinity,
      height: double.infinity,
      margin: EdgeInsets.all(16.w),
      child: BaseRefreshWidget(
        controller,
        child: PagedListView<int, FansFollowerModel>(
            pagingController: controller.pagingController,
            builderDelegate: PagedChildBuilderDelegate<FansFollowerModel>(
                firstPageProgressIndicatorBuilder: (context) =>
                    const SizedBox.shrink(),
                newPageProgressIndicatorBuilder: (context) =>
                    const SizedBox.shrink(),
                noMoreItemsIndicatorBuilder: (context) => const NoMore(),
                noItemsFoundIndicatorBuilder: (context) => const NoData(),
                itemBuilder: (context, value, index) {
                  return _buildItemFollowersFansView(value);
                })),
      ),
    );
  }

  _buildItemFollowersFansView(FansFollowerModel model) {
    return InkWell(
      onTap: () {
        Get.toBloggerDetail(userId: model.userId ?? 0);
      },
      child: Container(
        padding: EdgeInsets.all(10.w),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            ImageView(
              model.logo ?? "",
              width: 48.w,
              height: 48.w,
              fit: BoxFit.cover,
              borderRadius: BorderRadius.circular(24.w),
              defaultPlace: Assets.avatarplaceholer,
            ),
            Expanded(
              child: Container(
                alignment: Alignment.centerLeft,
                padding: EdgeInsets.symmetric(horizontal: 12.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TextView(
                      model.nickName ?? "",
                      textColor: COLOR.color_333333,
                      textSize: 15.w,
                      fontWeight: FontWeight.w600,
                    ),
                    TextView(
                      controller.title.value == "我的关注"
                          ? "粉丝数：${model.bu}"
                          : "${model.nickName}关注了你",
                      textColor: COLOR.color_9b9b9b,
                      textSize: 12.w,
                      fontWeight: FontWeight.w600,
                    ),
                  ],
                ),
              ),
            ),
            InkWell(
              onTap: () {
                controller.followersOrCanelFollowers(
                    model.userId, model.attention);
              },
              child: Container(
                alignment: Alignment.center,
                width: 50.w,
                height: 25.w,
                decoration: BoxDecoration(
                  color: controller.title.value == "我的关注"
                      ? COLOR.color_ff813e
                      : model.attention == true
                          ? COLOR.color_F2F2F2
                          : Colors.transparent,
                  borderRadius: BorderRadius.circular(11.5.w),
                  border: Border.all(
                      color: controller.title.value == "我的粉丝"
                          ? model.attention == false
                              ? COLOR.color_ff813e
                              : Colors.transparent
                          : Colors.transparent),
                ),
                child: TextView(
                  controller.title.value == "我的关注"
                      ? "已关注"
                      : model.attention == true
                          ? "互关"
                          : "关注",
                  textSize: 12.w,
                  fontWeight: FontWeight.w600,
                  textColor: controller.title.value == "我的关注"
                      ? COLOR.white
                      : model.attention == true
                          ? COLOR.color_9b9b9b
                          : COLOR.color_ff813e,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
