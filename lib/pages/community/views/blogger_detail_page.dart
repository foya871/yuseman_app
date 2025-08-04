import 'package:yuseman_app/components/base_page/base_loading_widget.dart';
import 'package:yuseman_app/generate/app_image_path.dart';
import 'package:yuseman_app/components/circle_image.dart';
import 'package:yuseman_app/components/no_more/no_data.dart';
import 'package:yuseman_app/pages/community/controllers/blogger_detail_page_controller.dart';
import 'package:yuseman_app/pages/community/views/community_person_cell.dart';
import 'package:yuseman_app/theme/color.dart';
import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yuseman_app/utils/extension.dart';
import 'package:get/get.dart';

class BloggerDetailPage extends GetView<BloggerDetailPageController> {
  const BloggerDetailPage({super.key});

  Widget _buildHead() {
    return Obx(() {
      return Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: <Widget>[
          Row(
            children: <Widget>[
              Stack(
                alignment: Alignment.bottomRight,
                children: <Widget>[
                  CircleImage.network(
                    controller.userInfo.value.logo ?? '',
                    size: 80.w,
                  ),
                  Image.asset(
                    AppImagePath.blogger_certification,
                    width: 20.w,
                    height: 20.w,
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    controller.userInfo.value.nickName ?? '',
                    style: TextStyle(
                      color: COLOR.white,
                      fontSize: 18.w,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Row(
                    children: <Widget>[
                      Text(
                        '关注 ${controller.userInfo.value.ua ?? 0}',
                        style: TextStyle(
                          color: COLOR.white,
                          fontSize: 13.w,
                        ),
                      ),
                      Text(
                        '粉丝 ${controller.userInfo.value.bu ?? 0}',
                        style: TextStyle(
                          color: COLOR.white,
                          fontSize: 13.w,
                        ),
                      ).marginOnly(left: 20.w),
                    ],
                  ).marginOnly(top: 6.w),
                ],
              ).marginOnly(left: 20.w),
            ],
          ),
          Image.asset(
            controller.userInfo.value.attentionHe == true
                ? AppImagePath.blogger_subscription_selected
                : AppImagePath.blogger_subscription_default,
            width: 50.w,
            height: 23.w,
          ).onOpaqueTap(() {
            controller.attention();
          }),
        ],
      ).marginOnly(left: 15.w, top: 20.w, right: 15.w, bottom: 10.w);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: <Widget>[
          Image.asset(
            AppImagePath.blogger_image_bg,
            width: MediaQuery.of(context).size.width,
            height: 200.w,
            fit: BoxFit.cover,
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Image.asset(
                AppImagePath.blogger_image_back,
                width: 22.w,
                height: 22.w,
                fit: BoxFit.fill,
              ).marginOnly(left: 15.w, top: 50.w).onOpaqueTap(() {
                Navigator.of(context).pop();
              }),
              Expanded(
                child: NestedScrollView(
                  headerSliverBuilder:
                      (BuildContext context, bool innerBoxIsScrolled) {
                    return <Widget>[
                      _buildHead().sliver,
                    ];
                  },
                  body: Container(
                    height: MediaQuery.of(context).size.height,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(15.w),
                        topRight: Radius.circular(15.w),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Obx(() {
                          return Text(
                            '帖子${controller.communityList.length}',
                            style: TextStyle(
                              color: COLOR.color_5c1bc2,
                              fontSize: 14.w,
                              fontWeight: FontWeight.w500,
                            ),
                          ).marginOnly(left: 15.w, top: 15.w);
                        }),
                        Expanded(
                          child: EasyRefresh(
                            onRefresh: () async {
                              return controller.onRefresh();
                            },
                            onLoad: () async {
                              return controller.onLoad();
                            },
                            child: Obx(() {
                              return controller.shouldShowDialog.value != true
                                  ? ListView.builder(
                                      padding: EdgeInsets.zero,
                                      itemCount:
                                          controller.communityList.isNotEmpty
                                              ? controller.communityList.length
                                              : 1,
                                      itemBuilder: (context, index) {
                                        if (controller
                                            .communityList.isNotEmpty) {
                                          return CommunityPersonCell(
                                            data:
                                                controller.communityList[index],
                                          );
                                        } else {
                                          return const NoData()
                                              .marginOnly(top: 150.w);
                                        }
                                      }).marginOnly(top: 10.w)
                                  : const BaseLoadingWidget();
                            }),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
