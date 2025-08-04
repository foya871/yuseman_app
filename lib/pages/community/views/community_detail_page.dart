import 'package:yuseman_app/model/comment/comment_send_model.dart';
import 'package:yuseman_app/pages/community/views/community_bottom_cell.dart';
import 'package:yuseman_app/routes/routes.dart';
import 'package:yuseman_app/components/base_page/base_loading_widget.dart';
import 'package:yuseman_app/generate/app_image_path.dart';
import 'package:yuseman_app/components/circle_image.dart';
import 'package:yuseman_app/pages/community/controllers/community_detail_page_controller.dart';
import 'package:yuseman_app/pages/community/views/community_info_cell.dart';
import 'package:yuseman_app/pages/home/comment_list.dart';
import 'package:yuseman_app/theme/color.dart';
import 'package:yuseman_app/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/utils/extension.dart';

class CommunityDetailPage extends StatelessWidget {
  CommunityDetailPage({super.key});

  final controller = Get.put(CommunityDetailPageController());

  AppBar _buildAppBar() {
    return AppBar(
      shadowColor: const Color.fromRGBO(0, 0, 0, 0),
      iconTheme: const IconThemeData(color: COLOR.black),
      backgroundColor: COLOR.white,
      title: Obx(() {
        return Row(
          children: <Widget>[
            CircleImage.network(
              controller.community.value.logo ?? '',
              size: 40.w,
            ),
            Expanded(
              child: Row(
                children: <Widget>[
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        controller.community.value.nickName ?? '',
                        style: TextStyle(
                          fontSize: 13.w,
                          color: COLOR.black,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        Utils.dateAgo(controller.community.value.checkAt ?? ''),
                        style: TextStyle(
                          fontSize: 11.w,
                          color: COLOR.color_8e8e93,
                        ),
                      ),
                    ],
                  ).marginOnly(left: 5.w),
                  controller.community.value.dynamicId != 0
                      ? Image.asset(
                          controller.community.value.isAttention == true
                              ? AppImagePath.community_attention_selected
                              : AppImagePath.community_attention_default,
                          width: 50.w,
                          height: 23.w,
                        ).marginOnly(left: 12.w).onOpaqueTap(() {
                          controller.communityAttention(
                              controller.community.value.dynamicId ?? 0,
                              controller.community.value.isAttention!);
                        })
                      : const SizedBox.shrink(),
                ],
              ),
            ),
          ],
        );
      }),
      titleSpacing: 0,
      actions: [
        Obx(() {
          return Row(
            children: <Widget>[
              Image.asset(
                AppImagePath.community_share,
                width: 44.w,
                height: 18.w,
              ).onOpaqueTap(() {
                Get.toShare();
              }),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  Image.asset(
                    controller.community.value.isFavorite == true
                        ? AppImagePath.community_collection_selected
                        : AppImagePath.community_collection_default,
                    width: 13.w,
                    height: 13.w,
                    fit: BoxFit.fill,
                  ),
                  Text(
                    '收藏',
                    style: TextStyle(
                      fontSize: 13.w,
                      color: COLOR.color_ff813e,
                    ),
                  ).marginOnly(left: 5.w),
                ],
              ).marginOnly(left: 15.w, right: 15.w).onOpaqueTap(() {
                controller.communityFavorite(
                    controller.community.value.dynamicId ?? 0,
                    controller.community.value.isFavorite!);
              }),
            ],
          );
        }),
      ],
    );
  }

  Widget _buildTitle() {
    return Obx(() {
      return Text(
        controller.community.value.title ?? '',
        style: TextStyle(
          color: COLOR.black,
          fontSize: 15.w,
          fontWeight: FontWeight.w600,
        ),
      ).marginOnly(bottom: 10.w);
    });
  }

  Widget _buildContent() {
    return Obx(() {
      return SliverPadding(
        padding: EdgeInsets.only(bottom: 10.w),
        sliver: SliverList.builder(
            itemCount: controller.communityInfoList.length,
            itemBuilder: (context, index) {
              return CommunityInfoCell(
                data: controller.communityInfoList[index],
                pictures: controller.pictures,
                community: controller.community.value,
              );
            }),
      );
    });
  }

  Widget _buildComment() {
    return Column(
      children: <Widget>[
        Row(
          children: <Widget>[
            Text(
              '评论',
              style: TextStyle(
                color: COLOR.black,
                fontSize: 15.w,
                fontWeight: FontWeight.w600,
              ),
            ),
            Text(
              ' 0',
              style: TextStyle(
                color: COLOR.black,
                fontSize: 15.w,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildBottom() {
    return ValueListenableBuilder(
      valueListenable: controller.showComm,
      builder: (context, value, child) {
        return Container(
          padding: EdgeInsets.all(15.w),
          color: COLOR.white,
          child: Row(
            children: <Widget>[
              Visibility(
                visible: !value,
                maintainState: true,
                child: Container(
                  width: 345.w,
                  height: 35.w,
                  alignment: Alignment.centerLeft,
                  decoration: BoxDecoration(
                      color: COLOR.color_f5f5f5,
                      borderRadius: BorderRadius.circular(5)),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '请输入…',
                        style: TextStyle(
                          color: COLOR.color_9b9b9b,
                          fontSize: 13.w,
                        ),
                      ).marginOnly(left: 15.w),
                      Image.asset(
                        AppImagePath.comment_send,
                        width: 20.w,
                        height: 20.w,
                        fit: BoxFit.fill,
                      ).marginOnly(right: 15.w),
                    ],
                  ),
                ).onOpaqueTap(() {
                  controller.showComm.value = true;
                  controller.focusNode.requestFocus();
                }),
              ),
              Visibility(
                visible: value,
                maintainState: true,
                child: Container(
                  width: 310.w,
                  height: 35.w,
                  clipBehavior: Clip.hardEdge,
                  decoration: BoxDecoration(
                      color: COLOR.color_f5f5f5,
                      borderRadius: BorderRadius.circular(5)),
                  child: ValueListenableBuilder(
                      valueListenable: controller.defaultText,
                      builder: (context, value, child) {
                        return TextField(
                          focusNode: controller.focusNode,
                          maxLines: 1,
                          style: TextStyle(color: Colors.black, fontSize: 13.w),
                          controller: controller.commTextController,
                          onSubmitted: (value) {
                            controller.params.value.content = value;
                          },
                          decoration: InputDecoration(
                              contentPadding:
                                  EdgeInsets.only(bottom: 11.w, left: 15.w),
                              hintText: value,
                              hintStyle: TextStyle(
                                color: COLOR.color_9b9b9b,
                                fontSize: 13.w,
                              ),
                              enabledBorder: const UnderlineInputBorder(
                                  borderSide: BorderSide(
                                      color: Color.fromRGBO(0, 0, 0, 0))),
                              focusedBorder: const UnderlineInputBorder(
                                  borderSide: BorderSide(
                                      color: Color.fromRGBO(0, 0, 0, 0)))),
                        );
                      }),
                ),
              ),
              if (value)
                Expanded(
                    child: Row(
                  children: [
                    Image.asset(
                      AppImagePath.comment_send,
                      width: 20.w,
                      height: 20.w,
                      fit: BoxFit.fill,
                    ).onOpaqueTap(() {
                      controller.handleComment();
                    }).marginOnly(left: 12.w),
                  ],
                )),
            ],
          ),
        );
      },
    );
  }

  Future vipDialog(BuildContext context) {
    return showDialog(
      context: context,
      barrierDismissible: false,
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
                  '成为VIP观看该帖子',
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
                        await Get.toVip();
                        if (controller.us.vipType! > 0) {
                          Navigator.pop(Get.context!);
                        }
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

  Future goldDialog(BuildContext context, double gold) {
    return showDialog(
      context: context,
      barrierDismissible: false,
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
                  '$gold金币立即解锁',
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
                        final result = await controller.buyCommunity(
                            controller.community.value.dynamicId ?? 0);
                        if (result) {
                          Navigator.pop(Get.context!);
                        }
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
      backgroundColor: COLOR.white,
      appBar: _buildAppBar(),
      body: Stack(
        children: <Widget>[
          Column(
            children: <Widget>[
              Expanded(
                child: CustomScrollView(
                  slivers: <Widget>[
                    _buildTitle().sliver,
                    _buildContent(),
                    Obx(() {
                      return CommunityBottomCell(
                        data: controller.community.value,
                      ).marginOnly(bottom: 15.w).sliver;
                    }),
                    _buildComment().sliver,
                    CommentList(
                      reply: (CommentSendModel v, String nick) {
                        controller.defaultText.value = '回复@$nick';
                        controller.params.value = v;
                        controller.focusNode.requestFocus();
                      },
                      gossipId: controller.dynamicId.value,
                      type: CommentTypeEnumValue.topic,
                    ),
                  ],
                ).marginOnly(left: 16.w, right: 16.w),
              ),
              _buildBottom(),
              Obx(() {
                if (controller.shouldShowDialog.value == 1) {
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    vipDialog(context);
                  });
                } else if (controller.shouldShowDialog.value == 2) {
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    goldDialog(
                        context, controller.community.value.price ?? 0.0);
                  });
                }
                return const SizedBox.shrink();
              }),
            ],
          ).onOpaqueTap(() {
            controller.focusNode.unfocus();
          }),
          Obx(() {
            return controller.community.value.dynamicId == 0
                ? Container(
                    color: COLOR.white,
                    child: const BaseLoadingWidget(),
                  )
                : const SizedBox.shrink();
          }),
        ],
      ),
    );
  }
}
