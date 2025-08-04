import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher_string.dart';
import 'package:yuseman_app/theme/color.dart';
import 'package:yuseman_app/generate/app_image_path.dart';
import 'package:yuseman_app/utils/extension.dart';
import 'package:yuseman_app/components/app_bar/app_bar_view.dart';
import 'package:yuseman_app/components/image_view.dart';
import 'package:yuseman_app/model/mine/official_community_model.dart';
import 'official_group_page_controller.dart';

class OfficialGroupPage extends GetView<OfficialGroupPageController> {
  const OfficialGroupPage({super.key});

  @override
  Widget build(BuildContext context) {
    return _buildBodyView();
  }

  _buildBodyView() {
    return Obx(() => Container(
          color: COLOR.black,
          child: Stack(
            children: [
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                child: ImageView(AppImagePath.mine_official_group_background,
                    width: double.infinity, height: 621.w),
              ),
              Positioned.fill(
                child: Column(
                  children: [
                    const AppBarView(
                      shadowColor: COLOR.transparent,
                      backgroundColor: COLOR.transparent,
                      titleText: "官方群组",
                      titleTextColor: COLOR.white,
                      iconTheme: IconThemeData(color: COLOR.white),
                    ),
                    Expanded(
                        child: Container(
                      alignment: Alignment.topLeft,
                      padding: EdgeInsets.symmetric(horizontal: 15.w),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: 10.w),
                          Text(
                            "官方用户交流社区群",
                            style:
                                TextStyle(fontSize: 18.w, color: COLOR.white),
                          ),
                          SizedBox(height: 5.w),
                          Text(
                            "一起看片 一起分享心得",
                            style: TextStyle(
                                fontSize: 15.w, color: COLOR.color_8e8e93),
                          ),
                          SizedBox(height: 5.w),
                          Container(
                            width: 345.w,
                            padding: EdgeInsets.only(
                                left: 15.w,
                                top: 15.w,
                                right: 15.w,
                                bottom: 15.w),
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(5),
                                color: COLOR.color_1a1d29),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: List.generate(controller.items.length,
                                  (index) {
                                OfficialCommunityModel model =
                                    controller.items[index];
                                return Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Row(
                                      children: [
                                        Image.asset(
                                          AppImagePath
                                              .mine_official_group_telegram,
                                          width: 40.w,
                                          height: 40.w,
                                        ),
                                        Text(
                                          "${model.name}",
                                          style: TextStyle(
                                              fontSize: 15.w,
                                              color: COLOR.white,
                                              fontWeight: FontWeight.w500),
                                        ).marginOnly(left: 10.w)
                                      ],
                                    ),
                                    Container(
                                      width: 80.w,
                                      height: 30.w,
                                      alignment: Alignment.center,
                                      decoration: BoxDecoration(
                                          color: COLOR.color_ffe585,
                                          borderRadius:
                                              BorderRadius.circular(15.w)),
                                      child: Text(
                                        "立即加入",
                                        style: TextStyle(
                                            fontSize: 14.w, color: COLOR.black),
                                      ),
                                    )
                                  ],
                                ).onTap(() {
                                  launchUrlString(model.link ?? "",
                                      mode: LaunchMode.externalApplication);
                                });
                              }).toList(),
                            ),
                          ),
                          SizedBox(height: 20.w),
                          Text(
                            "商务合作",
                            style:
                                TextStyle(fontSize: 18.w, color: COLOR.white),
                          ),
                          SizedBox(height: 5.w),
                          Text(
                            "代理合作/商务合作",
                            style: TextStyle(
                                fontSize: 15.w, color: COLOR.color_8e8e93),
                          ),
                          SizedBox(height: 5.w),
                          Column(
                            children: List.generate(
                                controller.businessItems.length, (index) {
                              OfficialCommunityModel model =
                                  controller.businessItems[index];
                              return Container(
                                width: 345.w,
                                height: 70.w,
                                padding: EdgeInsets.only(
                                    left: 15.w,
                                    top: 15.w,
                                    right: 15.w,
                                    bottom: 15.w),
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(5),
                                    color: COLOR.color_1a1d29),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Row(
                                      children: [
                                        Image.asset(
                                          AppImagePath
                                              .mine_official_group_telegram,
                                          width: 40.w,
                                          height: 40.w,
                                        ),
                                        Text(
                                          "${model.name}",
                                          style: TextStyle(
                                              fontSize: 15.w,
                                              color: COLOR.white,
                                              fontWeight: FontWeight.w500),
                                        ).marginOnly(left: 10.w)
                                      ],
                                    ),
                                    Container(
                                      width: 80.w,
                                      height: 30.w,
                                      alignment: Alignment.center,
                                      decoration: BoxDecoration(
                                          color: COLOR.color_ffe585,
                                          borderRadius:
                                              BorderRadius.circular(15.w)),
                                      child: Text(
                                        "立即加入",
                                        style: TextStyle(
                                            fontSize: 14.w, color: COLOR.black),
                                      ),
                                    )
                                  ],
                                ),
                              ).onTap(() {
                                launchUrlString(model.link ?? "",
                                    mode: LaunchMode.externalApplication);
                              });
                            }).toList(),
                          ),
                        ],
                      ),
                    ))
                  ],
                ),
              ),
            ],
          ),
        ));
  }
}
