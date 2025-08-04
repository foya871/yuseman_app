import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/model/mine/message_conter_model.dart';
import 'package:yuseman_app/routes/routes.dart';
import 'package:yuseman_app/components/no_more/no_data.dart';
import 'package:yuseman_app/utils/ad_jump.dart';
import 'package:yuseman_app/utils/extension.dart';
import 'package:yuseman_app/generate/app_image_path.dart';

import 'package:yuseman_app/assets/styles.dart';
import 'package:yuseman_app/components/base_refresh/base_refresh_widget.dart';
import 'package:yuseman_app/components/image_view.dart';
import 'package:yuseman_app/theme/color.dart';
import 'message_center_page_controller.dart';

class MessageCenterPage extends GetView<MessageCenterPageController> {
  const MessageCenterPage({super.key});

  AppBar _buildAppBar() => AppBar(
        title: Text(controller.title),
        backgroundColor: COLOR.white,
        elevation: 0,
        scrolledUnderElevation: 0,
        iconTheme: const IconThemeData(color: COLOR.black),
        centerTitle: true,
        // actions: [
        //   GestureDetector(
        //     onTap: () {
        //       controller.cleanNoticeNum();
        //     },
        //     behavior: HitTestBehavior.opaque,
        //     child: Text(
        //       "全部已读",
        //       style: TextStyle(fontSize: 15.w, color: COLOR.black),
        //     ),
        //   ).marginOnly(right: 15.w)
        // ],
      );

  @override
  Widget build(BuildContext context) {
    controller.informationType.value = 1;
    return Scaffold(
      backgroundColor: COLOR.white,
      appBar: _buildAppBar(),
      body: _buildBodyView(context),
    );
  }

  Widget _buildBodyView(BuildContext context) {
    return BaseRefreshWidget(controller,
        child: GetBuilder<MessageCenterPageController>(builder: (_) {
      return CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Column(
              children: [
                Row(
                  children: [
                    Image.asset(AppImagePath.mine_message_service,
                        width: 40.w, height: 40.w),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "在线客服",
                          style: TextStyle(
                              fontSize: Styles.fontSize.sm,
                              color: COLOR.black,
                              fontWeight: FontWeight.w600),
                        ),
                        Text(
                          "有什么问题和我说哦，我马上来帮您！",
                          style: TextStyle(
                              fontSize: Styles.fontSize.s,
                              color: COLOR.color_8e8e93),
                        )
                      ],
                    ).marginOnly(left: 10.w)
                  ],
                )
                    .paddingOnly(
                        left: 15.w, right: 15.w, top: 10.w, bottom: 15.w)
                    .onTap(() {
                  kOnLineService();
                }),
                Obx(() => GestureDetector(
                      onTap: () {
                        Get.toNamed(Routes.sysNotice);
                      },
                      behavior: HitTestBehavior.opaque,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Image.asset(AppImagePath.mine_message_system,
                                  width: 40.w, height: 40.w),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "系统公告",
                                    style: TextStyle(
                                        fontSize: Styles.fontSize.sm,
                                        color: COLOR.black,
                                        fontWeight: FontWeight.w600),
                                  ),
                                  Text(
                                    "完成任务：发表1个评论",
                                    style: TextStyle(
                                        fontSize: Styles.fontSize.s,
                                        color: COLOR.color_8e8e93),
                                  )
                                ],
                              ).marginOnly(left: 10.w)
                            ],
                          ),
                          if (controller.messageNumModel.value.sysNoticeNum !=
                                  null &&
                              controller.messageNumModel.value.sysNoticeNum !=
                                  0)
                            Container(
                              height: 18.w,
                              width: 18.w,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(18.w),
                                  color: COLOR.color_f57266),
                              child: Text(
                                "${controller.messageNumModel.value.sysNoticeNum}",
                                style: TextStyle(
                                    fontSize: Styles.fontSize.s,
                                    color: COLOR.white),
                              ),
                            )
                        ],
                      ).paddingOnly(left: 15.w, right: 15.w, bottom: 15.w),
                    )),
                Image.asset(AppImagePath.mine_message_line,
                    width: 375.w, height: 14.7.w),
              ],
            ),
          ),
          _buildMessage()
        ],
      );
    }));
  }

  Widget _buildMessage() {
    return Obx(() {
      return controller.items.isNotEmpty
          ? SliverPadding(
              padding: EdgeInsets.only(top: 15.w),
              sliver: SliverList.builder(
                  itemCount: controller.items.length,
                  itemBuilder: (context, index) {
                    MessageConterModel item = controller.items[index];
                    return Row(
                      children: [
                        Stack(
                          children: [
                            ImageView(
                              "${item.quoteMsg?.quoteSubImg}",
                              width: 40.w,
                              height: 40.w,
                              borderRadius: BorderRadius.circular(40.w),
                            ),
                            Positioned(
                                right: 0,
                                child: Container(
                                  width: 10.w,
                                  height: 10.w,
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(10.w),
                                      color: COLOR.color_f57266),
                                ))
                          ],
                        ),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "${item.producerName}",
                                style: TextStyle(
                                    fontSize: Styles.fontSize.sm,
                                    color: COLOR.color_1a1d29,
                                    fontWeight: FontWeight.w600),
                              ),
                              Text(
                                "${item.msgActionDesc}${item.content}",
                                maxLines: 2,
                                style: TextStyle(
                                    fontSize: Styles.fontSize.s,
                                    color: COLOR.color_1a1d29),
                              ).marginOnly(top: 2)
                            ],
                          ).marginOnly(left: 10.w),
                        )
                      ],
                    ).paddingOnly(left: 15.w, right: 15.w, bottom: 15.w);
                  }),
            )
          : SliverToBoxAdapter(child: const NoData().marginOnly(top: 100.w));
    });
  }
}
