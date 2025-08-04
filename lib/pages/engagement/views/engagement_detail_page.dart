import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/pages/engagement/controllers/engagement_detail_page_controller.dart';
import 'package:yuseman_app/pages/engagement/views/engagement_strategy_page.dart';
import 'package:yuseman_app/routes/routes.dart';
import 'package:yuseman_app/theme/color.dart';
import 'package:yuseman_app/components/image_view.dart';
import 'package:yuseman_app/utils/extension.dart';
import 'package:yuseman_app/utils/utils.dart';
import 'package:yuseman_app/generate/app_image_path.dart';

class EngagementDetailPage extends GetView<EngagementDetailPageController> {
  const EngagementDetailPage({super.key});

  Future vipDialog(BuildContext context) {
    return showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          backgroundColor: COLOR.transparent,
          child: Container(
            width: 275.w,
            height: 153.w,
            decoration: BoxDecoration(
              color: COLOR.white,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Column(
              children: <Widget>[
                Text(
                  '温馨提示',
                  style: TextStyle(
                    color: COLOR.black,
                    fontSize: 18.w,
                    fontWeight: FontWeight.w700,
                  ),
                ).marginOnly(top: 20.w),
                Text(
                  '开通会员解锁',
                  style: TextStyle(
                    color: COLOR.color_666666,
                    fontSize: 15.w,
                  ),
                ).marginOnly(top: 15.w),
                Row(
                  children: <Widget>[
                    Expanded(
                      child: Container(
                        width: double.infinity,
                        height: 37.w,
                        decoration: BoxDecoration(
                          color: COLOR.color_f2f2f2,
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: Center(
                          child: Text(
                            '取消',
                            style: TextStyle(
                              color: COLOR.color_8e8e93,
                              fontSize: 15.w,
                            ),
                          ),
                        ),
                      ).onOpaqueTap(() {
                        Navigator.pop(context);
                      }),
                    ),
                    SizedBox(
                      width: 10.w,
                    ),
                    Expanded(
                      child: Container(
                        width: double.infinity,
                        height: 37.w,
                        decoration: BoxDecoration(
                          color: COLOR.color_5c1bc2,
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: Center(
                          child: Text(
                            '会员升级',
                            style: TextStyle(
                              color: COLOR.white,
                              fontSize: 15.w,
                            ),
                          ),
                        ),
                      ).onOpaqueTap(() async {
                        Navigator.pop(context);
                        await Get.toVip();
                      }),
                    ),
                  ],
                ).marginOnly(left: 15.w, top: 15.w, right: 15.w),
              ],
            ),
          ),
        );
      },
    );
  }

  Future goldDialog(BuildContext context, int unlockGold) {
    return showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          backgroundColor: COLOR.transparent,
          child: Container(
            width: 275.w,
            height: 153.w,
            decoration: BoxDecoration(
              color: COLOR.white,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Column(
              children: <Widget>[
                Text(
                  '温馨提示',
                  style: TextStyle(
                    color: COLOR.black,
                    fontSize: 18.w,
                    fontWeight: FontWeight.w700,
                  ),
                ).marginOnly(top: 20.w),
                Text(
                  '$unlockGold金币立即解锁',
                  style: TextStyle(
                    color: COLOR.color_666666,
                    fontSize: 15.w,
                  ),
                ).marginOnly(top: 15.w),
                Row(
                  children: <Widget>[
                    Expanded(
                      child: Container(
                        width: double.infinity,
                        height: 37.w,
                        decoration: BoxDecoration(
                          color: COLOR.color_f2f2f2,
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: Center(
                          child: Text(
                            '取消',
                            style: TextStyle(
                              color: COLOR.color_8e8e93,
                              fontSize: 15.w,
                            ),
                          ),
                        ),
                      ).onOpaqueTap(() {
                        Navigator.pop(context);
                      }),
                    ),
                    SizedBox(
                      width: 10.w,
                    ),
                    Expanded(
                      child: Container(
                        width: double.infinity,
                        height: 37.w,
                        decoration: BoxDecoration(
                          color: COLOR.color_5c1bc2,
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: Center(
                          child: Text(
                            '支付解锁',
                            style: TextStyle(
                              color: COLOR.white,
                              fontSize: 15.w,
                            ),
                          ),
                        ),
                      ).onOpaqueTap(() async {
                        Navigator.pop(context);
                        await controller.unlock(
                            controller.engagement.value.meetUserId ?? 0);
                      }),
                    ),
                  ],
                ).marginOnly(left: 15.w, top: 15.w, right: 15.w),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR.color_f3f5f8,
      body: Stack(
        alignment: Alignment.bottomRight,
        children: <Widget>[
          CustomScrollView(
            slivers: <Widget>[
              SliverAppBar(
                expandedHeight: 345.h,
                pinned: true,
                centerTitle: true,
                iconTheme: const IconThemeData(
                  color: COLOR.white,
                ),
                flexibleSpace: FlexibleSpaceBar(
                  background: Obx(() {
                    return PageView.builder(
                      controller: controller.pageController,
                      itemCount: controller.engagement.value.bgImgs?.length,
                      itemBuilder: (_, index) {
                        return Stack(
                          children: [
                            ImageView(
                              controller.engagement.value.bgImgs?[index].url ??
                                  '',
                              width: double.infinity,
                              height: double.infinity,
                              fit: BoxFit.cover,
                            ),
                          ],
                        );
                      },
                    );
                  }),
                ),
              ),
              SliverToBoxAdapter(
                child: Obx(() {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: <Widget>[
                          Text(
                            controller.engagement.value.nickName ?? '',
                            maxLines: 1,
                            softWrap: true,
                            textAlign: TextAlign.left,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: COLOR.color_1b1b1b,
                              fontSize: 15.w,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Row(
                            children: <Widget>[
                              Image.asset(
                                controller.engagement.value.isAttention == true
                                    ? AppImagePath.engagement_attention_selected
                                    : AppImagePath.engagement_attention_default,
                                width: 18.w,
                                height: 18.w,
                              ),
                              Text(
                                '${controller.engagement.value.bu ?? 0}',
                                style: TextStyle(
                                  color: COLOR.color_333333,
                                  fontSize: 14.w,
                                ),
                              ).marginOnly(left: 5.w),
                            ],
                          ).onOpaqueTap(() {
                            controller.engagementAttention(
                                controller.engagement.value.meetUserId ?? 0,
                                controller.engagement.value.isAttention ??
                                    false);
                          }),
                        ],
                      ).marginOnly(left: 15.w, top: 10.w, right: 15.w),
                      Text(
                        Utils.dateAgo(
                            controller.engagement.value.createdAt ?? ''),
                        style: TextStyle(
                          fontSize: 13.w,
                          color: COLOR.color_a0a0a0,
                        ),
                      ).marginOnly(left: 15.w, top: 5.w),
                      Row(
                        children: <Widget>[
                          Image.asset(
                            AppImagePath.engagement_certification,
                            width: 12.w,
                            height: 12.w,
                          ),
                          Text(
                            '探花必看',
                            style: TextStyle(
                              fontSize: 13.w,
                              color: COLOR.color_5c1bc2,
                              fontWeight: FontWeight.w500,
                            ),
                          ).marginOnly(left: 5.w),
                          Expanded(
                            child: RichText(
                              text: TextSpan(
                                children: <InlineSpan>[
                                  TextSpan(
                                    text: '新手请先看防骗攻略，谨记“',
                                    style: TextStyle(
                                      fontSize: 13.w,
                                      color: COLOR.color_8e8e93,
                                      height: 1.5,
                                    ),
                                  ),
                                  TextSpan(
                                    text: '先服务后给钱',
                                    style: TextStyle(
                                      fontSize: 13.w,
                                      color: COLOR.color_1b1b1b,
                                      height: 1.5,
                                    ),
                                  ),
                                  TextSpan(
                                    text: '”原则“先给钱被骗，平台概不负责！',
                                    style: TextStyle(
                                      fontSize: 13.w,
                                      color: COLOR.color_8e8e93,
                                      height: 1.5,
                                    ),
                                  ),
                                ],
                              ),
                            ).marginOnly(left: 5.w, top: 13.w),
                          ),
                        ],
                      ).marginOnly(left: 15.w, right: 15.w),
                      Container(
                        height: 37.w,
                        decoration: BoxDecoration(
                          color: COLOR.white,
                          borderRadius: BorderRadius.circular(5),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: <Widget>[
                            Row(
                              children: <Widget>[
                                Text(
                                  '联系方式：',
                                  style: TextStyle(
                                    fontSize: 13.w,
                                    color: COLOR.color_1b1b1b,
                                  ),
                                ).marginOnly(left: 15.w),
                                Stack(
                                  children: <Widget>[
                                    controller.engagement.value.isUnlock != true
                                        ? Text(
                                            '********',
                                            style: TextStyle(
                                              fontSize: 13.w,
                                              color: COLOR.color_ff813e,
                                            ),
                                          ).marginOnly(top: 5.w)
                                        : const SizedBox.shrink(),
                                    controller.engagement.value.isUnlock == true
                                        ? Text(
                                            controller.engagement.value
                                                    .contactDtl ??
                                                '',
                                            style: TextStyle(
                                              fontSize: 13.w,
                                              color: COLOR.color_1b1b1b,
                                            ),
                                          )
                                        : const SizedBox.shrink(),
                                  ],
                                ),
                                controller.engagement.value.isUnlock != true &&
                                        controller.engagement.value.meetMark ==
                                            1
                                    ? Image.asset(
                                        AppImagePath.engagement_hide,
                                        width: 15.w,
                                        height: 15.w,
                                      ).marginOnly(left: 10.w)
                                    : const SizedBox.shrink(),
                              ],
                            ),
                            Stack(
                              children: <Widget>[
                                controller.engagement.value.isUnlock != true
                                    ? Image.asset(
                                        AppImagePath.engagement_unlock,
                                        width: 90.w,
                                        height: 25.w,
                                      ).marginOnly(right: 10.w).onOpaqueTap(() {
                                        vipDialog(context);
                                      })
                                    : const SizedBox.shrink(),
                                controller.engagement.value.isUnlock == true
                                    ? Image.asset(
                                        AppImagePath.engagement_copy,
                                        width: 15.w,
                                        height: 15.w,
                                      ).marginOnly(right: 15.w).onOpaqueTap(() {
                                        controller.copyTextToClipboard(
                                            controller.engagement.value
                                                    .contactDtl ??
                                                '');
                                      })
                                    : const SizedBox.shrink(),
                              ],
                            ),
                          ],
                        ),
                      ).marginOnly(left: 15.w, top: 13.w, right: 15.w),
                      Stack(
                        alignment: Alignment.topRight,
                        children: <Widget>[
                          Container(
                            width: double.infinity,
                            decoration: BoxDecoration(
                              color: COLOR.white,
                              borderRadius: BorderRadius.circular(5),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Text(
                                  'TA的资料',
                                  style: TextStyle(
                                    fontSize: 14.w,
                                    color: COLOR.color_1b1b1b,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                RichText(
                                  text: TextSpan(
                                    children: <InlineSpan>[
                                      TextSpan(
                                        text: '服务地区：',
                                        style: TextStyle(
                                          fontSize: 12.w,
                                          color: COLOR.color_78797f,
                                        ),
                                      ),
                                      TextSpan(
                                        text: controller
                                                .engagement.value.cityName ??
                                            '',
                                        style: TextStyle(
                                          fontSize: 12.w,
                                          color: COLOR.color_1b1b1b,
                                        ),
                                      ),
                                    ],
                                  ),
                                  maxLines: 1,
                                  softWrap: true,
                                  textAlign: TextAlign.left,
                                  overflow: TextOverflow.ellipsis,
                                ).marginOnly(top: 5.w),
                                RichText(
                                  text: TextSpan(
                                    children: <InlineSpan>[
                                      TextSpan(
                                        text: '小姐年龄：',
                                        style: TextStyle(
                                          fontSize: 12.w,
                                          color: COLOR.color_78797f,
                                        ),
                                      ),
                                      TextSpan(
                                        text: controller.engagement.value.age,
                                        style: TextStyle(
                                          fontSize: 12.w,
                                          color: COLOR.color_1b1b1b,
                                        ),
                                      ),
                                    ],
                                  ),
                                  maxLines: 1,
                                  softWrap: true,
                                  textAlign: TextAlign.left,
                                  overflow: TextOverflow.ellipsis,
                                ).marginOnly(top: 5.w),
                                RichText(
                                  text: TextSpan(
                                    children: <InlineSpan>[
                                      TextSpan(
                                        text: '消费形式：',
                                        style: TextStyle(
                                          fontSize: 12.w,
                                          color: COLOR.color_78797f,
                                        ),
                                      ),
                                      TextSpan(
                                        text: controller.engagement.value
                                                .useModel!.isNotEmpty
                                            ? controller
                                                .engagement.value.useModel
                                            : '上门',
                                        style: TextStyle(
                                          fontSize: 12.w,
                                          color: COLOR.color_1b1b1b,
                                        ),
                                      ),
                                    ],
                                  ),
                                  maxLines: 1,
                                  softWrap: true,
                                  textAlign: TextAlign.left,
                                  overflow: TextOverflow.ellipsis,
                                ).marginOnly(top: 5.w),
                                RichText(
                                  text: TextSpan(
                                    children: <InlineSpan>[
                                      TextSpan(
                                        text: '服务价格：',
                                        style: TextStyle(
                                          fontSize: 12.w,
                                          color: COLOR.color_78797f,
                                        ),
                                      ),
                                      TextSpan(
                                        text:
                                            '${controller.engagement.value.price ?? 0}-${controller.engagement.value.nightPrice ?? 0}',
                                        style: TextStyle(
                                          fontSize: 12.w,
                                          color: COLOR.color_1b1b1b,
                                        ),
                                      ),
                                    ],
                                  ),
                                  maxLines: 1,
                                  softWrap: true,
                                  textAlign: TextAlign.left,
                                  overflow: TextOverflow.ellipsis,
                                ).marginOnly(top: 5.w),
                                RichText(
                                  text: TextSpan(
                                    children: <InlineSpan>[
                                      TextSpan(
                                        text: '服务项目：',
                                        style: TextStyle(
                                          fontSize: 12.w,
                                          color: COLOR.color_78797f,
                                        ),
                                      ),
                                      TextSpan(
                                        text:
                                            '${controller.engagement.value.serviceTags?.join(',')}',
                                        style: TextStyle(
                                          fontSize: 12.w,
                                          color: COLOR.color_1b1b1b,
                                        ),
                                      ),
                                    ],
                                  ),
                                  maxLines: 1,
                                  softWrap: true,
                                  textAlign: TextAlign.left,
                                  overflow: TextOverflow.ellipsis,
                                ).marginOnly(top: 5.w),
                                RichText(
                                  text: TextSpan(
                                    children: <InlineSpan>[
                                      TextSpan(
                                        text: '环境设备：',
                                        style: TextStyle(
                                          fontSize: 12.w,
                                          color: COLOR.color_78797f,
                                        ),
                                      ),
                                      TextSpan(
                                        text: '公寓环境',
                                        style: TextStyle(
                                          fontSize: 12.w,
                                          color: COLOR.color_1b1b1b,
                                        ),
                                      ),
                                    ],
                                  ),
                                  maxLines: 1,
                                  softWrap: true,
                                  textAlign: TextAlign.left,
                                  overflow: TextOverflow.ellipsis,
                                ).marginOnly(top: 5.w),
                                RichText(
                                  text: TextSpan(
                                    children: <InlineSpan>[
                                      TextSpan(
                                        text: '详细介绍：',
                                        style: TextStyle(
                                          fontSize: 12.w,
                                          color: COLOR.color_78797f,
                                        ),
                                      ),
                                      TextSpan(
                                        text: controller.engagement.value.info,
                                        style: TextStyle(
                                          fontSize: 12.w,
                                          color: COLOR.color_1b1b1b,
                                          height: 1.5,
                                        ),
                                      ),
                                    ],
                                  ),
                                  softWrap: true,
                                  textAlign: TextAlign.left,
                                ).marginOnly(top: 5.w),
                              ],
                            ).marginOnly(
                                left: 15.w,
                                top: 10.w,
                                right: 15.w,
                                bottom: 10.w),
                          ).marginOnly(top: 10.w),
                          controller.engagement.value.isUnlock != true &&
                                  controller.engagement.value.meetMark == 2
                              ? Container(
                                  width: 90.w,
                                  height: 25.w,
                                  decoration: const BoxDecoration(
                                    image: DecorationImage(
                                      image: AssetImage(
                                          AppImagePath.engagement_gold),
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                  child: Center(
                                    child: Text(
                                      '${controller.engagement.value.unlockGold}金币解锁',
                                      style: TextStyle(
                                        fontSize: 13.w,
                                        color: COLOR.color_8d2a10,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ),
                                ).marginOnly(right: 10.w).onOpaqueTap(() {
                                  goldDialog(
                                      context,
                                      controller.engagement.value.unlockGold ??
                                          0);
                                })
                              : const SizedBox.shrink(),
                        ],
                      ).marginOnly(
                          left: 15.w, top: 5.w, right: 15.w, bottom: 25.w),
                    ],
                  );
                }),
              ),
            ],
          ),
          Image.asset(
            AppImagePath.engagement_strategy,
            width: 25.w,
            height: 78.w,
          ).marginOnly(bottom: 15.w).onOpaqueTap(() {
            Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => const EngagementStrategyPage()),
            );
          }),
        ],
      ),
    );
  }
}
