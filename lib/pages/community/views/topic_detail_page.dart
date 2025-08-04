import 'package:yuseman_app/pages/community/views/custom_tab_view.dart';
import 'package:yuseman_app/generate/app_image_path.dart';
import 'package:yuseman_app/assets/styles.dart';
import 'package:yuseman_app/pages/community/controllers/topic_detail_page_controller.dart';
import 'package:yuseman_app/pages/community/views/community_list_page.dart';
import 'package:yuseman_app/components/image_view.dart';
import 'package:yuseman_app/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yuseman_app/theme/color.dart';
import 'package:yuseman_app/utils/extension.dart';
import 'package:get/get.dart';

class TopicDetailPage extends GetWidget<TopicDetailPageController> {
  const TopicDetailPage({super.key});

  Widget _buildHead() {
    return Obx(() {
      return Row(
        children: <Widget>[
          ImageView(
            controller.communityTopic.value.logo ?? '',
            width: 140.w,
            height: 65.w,
            borderRadius: Styles.borderRaidus.xs,
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                controller.communityTopic.value.name ?? '',
                style: TextStyle(
                  fontSize: 15.w,
                  color: COLOR.white,
                ),
              ),
              Row(
                children: <Widget>[
                  Text(
                    '${Utils.numFmtCh(controller.communityTopic.value.postNum ?? 0)}个帖子',
                    style: TextStyle(
                      fontSize: 12.w,
                      color: COLOR.color_8e8e93,
                    ),
                  ),
                  Text(
                    '${Utils.numFmtCh(controller.communityTopic.value.fakeWatchTimes ?? 0)}浏览',
                    style: TextStyle(
                      fontSize: 12.w,
                      color: COLOR.color_8e8e93,
                    ),
                  ).marginOnly(left: 10.w),
                ],
              ),
            ],
          ).marginOnly(left: 10.w),
        ],
      ).marginOnly(left: 15.w, top: 15.w, right: 15.w);
    });
  }

  Widget _buildTabBar() {
    return Row(
      children: <Widget>[
        Obx(() {
          return CustomTabView(
            text: controller.tabs[0].name ?? '',
            isSelected: controller.selectedIndex.value == 0,
          ).marginOnly(left: 15.w).onOpaqueTap(() {
            controller.setSelectedIndex(0);
          });
        }),
        Obx(() {
          return CustomTabView(
            text: controller.tabs[1].name ?? '',
            isSelected: controller.selectedIndex.value == 1,
          ).marginOnly(left: 10.w).onOpaqueTap(() {
            controller.setSelectedIndex(1);
          });
        }),
        Obx(() {
          return CustomTabView(
            text: controller.tabs[2].name ?? '',
            isSelected: controller.selectedIndex.value == 2,
          ).marginOnly(left: 10.w).onOpaqueTap(() {
            controller.setSelectedIndex(2);
          });
        }),
        Obx(() {
          return CustomTabView(
            text: controller.tabs[3].name ?? '',
            isSelected: controller.selectedIndex.value == 3,
          ).marginOnly(left: 10.w).onOpaqueTap(() {
            controller.setSelectedIndex(3);
          });
        }),
      ],
    ).marginOnly(top: 10.w, bottom: 10.w);
  }

  Widget _buildTabBarView() {
    return Container(
      height: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(15.w),
          topRight: Radius.circular(15.w),
        ),
      ),
      child: TabBarView(
        controller: controller.tabController,
        children: <Widget>[
          CommunityListPage(
            dataType: 5,
            topic: controller.topic.value,
          ).marginOnly(top: 15.w),
          CommunityListPage(
            dataType: 6,
            topic: controller.topic.value,
          ).marginOnly(top: 15.w),
          CommunityListPage(
            dataType: 7,
            topic: controller.topic.value,
          ).marginOnly(top: 15.w),
          CommunityListPage(
            dataType: 8,
            topic: controller.topic.value,
          ).marginOnly(top: 15.w),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: <Widget>[
          Row(
            children: <Widget>[
              Image.asset(
                AppImagePath.blogger_image_back,
                width: 22.w,
                height: 22.w,
              ).onOpaqueTap(() {
                Navigator.of(context).pop();
              }),
              Expanded(
                child: Obx(() {
                  return Text(controller.topic.value,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: COLOR.white,
                        fontSize: 18.w,
                        fontWeight: FontWeight.w500,
                      ));
                }),
              ),
            ],
          ).marginOnly(left: 15.w, top: 50.w),
          _buildHead(),
          _buildTabBar(),
          Expanded(
            child: _buildTabBarView(),
          ),
        ],
      ),
    );
  }
}
