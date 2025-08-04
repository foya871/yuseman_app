import 'package:yuseman_app/model/comment/comment_send_model.dart';
import 'package:yuseman_app/pages/forbidden/controllers/forbidden_community_detail_page_controller.dart';
import 'package:yuseman_app/routes/routes.dart';
import 'package:yuseman_app/assets/styles.dart';
import 'package:yuseman_app/components/base_page/base_loading_widget.dart';
import 'package:yuseman_app/components/easy_toast.dart';
import 'package:yuseman_app/components/image_view.dart';
import 'package:yuseman_app/utils/utils.dart';
import 'package:yuseman_app/generate/app_image_path.dart';
import 'package:yuseman_app/components/circle_image.dart';
import 'package:yuseman_app/pages/community/views/community_info_cell.dart';
import 'package:yuseman_app/pages/home/comment_list.dart';
import 'package:yuseman_app/theme/color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/utils/extension.dart';

class ForbiddenCommunityDetailPage
    extends GetView<ForbiddenCommunityDetailPageController> {
  const ForbiddenCommunityDetailPage({super.key});

  AppBar _buildAppBar() {
    return AppBar(
      shadowColor: const Color.fromRGBO(0, 0, 0, 0),
      iconTheme: const IconThemeData(color: COLOR.white),
      title: Obx(() {
        return Row(
          children: <Widget>[
            CircleImage.network(
              controller.community.value.logo ?? '',
              size: 40.w,
            ),
            Expanded(
              child: Text(
                controller.community.value.nickName ?? '',
                style: TextStyle(
                  fontSize: 15.w,
                  color: COLOR.white,
                  fontWeight: FontWeight.w600,
                ),
              ).marginOnly(left: 5.w),
            ),
          ],
        );
      }),
      titleSpacing: 0,
      actions: [
        Obx(() {
          return Image.asset(
            controller.community.value.isAttention == true
                ? AppImagePath.community_attention_selected
                : AppImagePath.community_attention_default,
            width: 50.w,
            height: 23.w,
          ).marginOnly(left: 15.w, right: 15.w).onOpaqueTap(() {
            controller.communityAttention(
                controller.community.value.dynamicId ?? 0,
                controller.community.value.isAttention ?? false);
          });
        }),
      ],
    );
  }

  Widget _buildTitle() {
    return Obx(() {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            controller.community.value.title ?? '',
            style: TextStyle(
              color: COLOR.white,
              fontSize: 15.w,
              fontWeight: FontWeight.w600,
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Text(
                '${Utils.numFmtCh(controller.community.value.fakeWatchTimes ?? 0)}浏览',
                style: TextStyle(
                  fontSize: 12.w,
                  color: COLOR.color_7b808e,
                ),
              ),
              Text(
                '发布时间：${Utils.dateAgo(controller.community.value.checkAt ?? '')}',
                style: TextStyle(
                  fontSize: 12.w,
                  color: COLOR.color_7b808e,
                ),
              ),
            ],
          ).marginOnly(top: 5.w),
          Text(
            controller.community.value.contentText ?? '',
            style: TextStyle(
              color: COLOR.white,
              fontSize: 13.w,
            ),
          ).marginOnly(top: 15.w),
        ],
      ).marginOnly(bottom: 10.w);
    });
  }

  Widget _buildContent() {
    return SliverPadding(
      padding: EdgeInsets.only(bottom: 30.w),
      sliver: SliverList.builder(
          itemCount: controller.communityInfoList.length,
          itemBuilder: (context, index) {
            return CommunityInfoCell(
              data: controller.communityInfoList[index],
              pictures: controller.pictures,
              community: controller.community.value,
              isBlack: true,
            );
          }),
    );
  }

  Widget _buildCover(BuildContext context) {
    return Stack(
      children: <Widget>[
        Column(
          children: <Widget>[
            controller.image01.value.isNotEmpty
                ? Stack(
                    alignment: Alignment.center,
                    children: <Widget>[
                      ImageView(
                        controller.image01.value ?? '',
                        width: 345.w,
                        height: 194.w,
                        borderRadius: Styles.borderRadius.s,
                      ),
                      controller.hasVideo.value == true
                          ? Image.asset(
                              AppImagePath.community_video_play,
                              width: 40.w,
                              height: 40.w,
                            )
                          : const SizedBox.shrink(),
                    ],
                  ).marginOnly(bottom: 10.w)
                : const SizedBox.shrink(),
            controller.image02.value.isNotEmpty
                ? Stack(
                    alignment: Alignment.center,
                    children: <Widget>[
                      ImageView(
                        controller.image02.value ?? '',
                        width: 345.w,
                        height: 194.w,
                        borderRadius: Styles.borderRadius.s,
                      ),
                      controller.hasVideo.value == true
                          ? Image.asset(
                              AppImagePath.community_video_play,
                              width: 40.w,
                              height: 40.w,
                            )
                          : const SizedBox.shrink(),
                    ],
                  )
                : const SizedBox.shrink(),
          ],
        ),
        controller.image01.value.isNotEmpty ||
                controller.image02.value.isNotEmpty
            ? Positioned(
                bottom: 0,
                child: Stack(
                  alignment: Alignment.bottomCenter,
                  children: <Widget>[
                    Image.asset(
                      AppImagePath.community_cover_shadow,
                      width: 345.w,
                      height: 194.w,
                      fit: BoxFit.fill,
                    ),
                    Container(
                      width: 167.w,
                      height: 37.w,
                      decoration: BoxDecoration(
                        color: COLOR.color_ff813e,
                        borderRadius: BorderRadius.circular(5),
                      ),
                      child: Center(
                        child: Text(
                          controller.reasonText.value,
                          style: TextStyle(
                            color: COLOR.black,
                            fontSize: 15.w,
                          ),
                        ),
                      ),
                    ).marginOnly(bottom: 10.w).onOpaqueTap(() {
                      if (controller.shouldShowDialog.value == 1) {
                        vipDialog(context);
                      } else if (controller.shouldShowDialog.value == 2) {
                        goldDialog(
                            context, controller.community.value.price ?? 0.0);
                      }
                    }),
                  ],
                ),
              )
            : const SizedBox.shrink(),
      ],
    ).marginOnly(bottom: 10.w);
  }

  Widget _buildContentBottom() {
    return Obx(() {
      return Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: <Widget>[
          Wrap(
            spacing: 5.w,
            children: controller.topics.asMap().entries.map((e) {
              return Text(
                '#${e.value}',
                style: TextStyle(
                  color: COLOR.color_36a5e9,
                  fontSize: 13.w,
                ),
              ).onOpaqueTap(() {
                Get.toTopicDetail(
                  name: e.value,
                );
              });
            }).toList(),
          ),
          Row(
            children: <Widget>[
              Row(
                children: <Widget>[
                  Image.asset(
                    controller.community.value.isLike == true
                        ? AppImagePath.community_praise_selected
                        : AppImagePath.community_praise_unselected,
                    width: 16.w,
                    height: 16.w,
                  ),
                  Text(
                    '${controller.community.value.fakeLikes ?? 0}',
                    style: TextStyle(
                      color: COLOR.color_8e8e93,
                      fontSize: 13.sp,
                    ),
                  ).marginOnly(left: 5.w),
                ],
              ).onOpaqueTap(() {
                controller.communityPraise(
                    controller.community.value.dynamicId ?? 0,
                    controller.community.value.isLike ?? false);
              }),
              Row(
                children: <Widget>[
                  Image.asset(
                    controller.community.value.isFavorite == true
                        ? AppImagePath.community_collection_selected
                        : AppImagePath.community_collection_black_default,
                    width: 16.w,
                    height: 16.w,
                  ),
                  Text(
                    '${controller.community.value.fakeFavorites ?? 0}',
                    style: TextStyle(
                      color: COLOR.color_8e8e93,
                      fontSize: 13.sp,
                    ),
                  ).marginOnly(left: 5.w),
                ],
              ).marginOnly(left: 30.w).onOpaqueTap(() {
                controller.communityFavorite(
                    controller.community.value.dynamicId ?? 0,
                    controller.community.value.isFavorite ?? false);
              }),
              Row(
                children: <Widget>[
                  Image.asset(
                    AppImagePath.community_share_black,
                    width: 16.w,
                    height: 16.w,
                  ),
                  Text(
                    '分享',
                    style: TextStyle(
                      color: COLOR.color_8e8e93,
                      fontSize: 13.w,
                    ),
                  ).marginOnly(left: 5.w),
                ],
              ).marginOnly(left: 30.w).onOpaqueTap(() {
                Get.toShare();
              }),
            ],
          ),
        ],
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
                color: COLOR.white,
                fontSize: 15.w,
                fontWeight: FontWeight.w600,
              ),
            ),
            Text(
              ' 0',
              style: TextStyle(
                color: COLOR.white,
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
                  width: 345.w,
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
                            controller.handleComment();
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
                        Navigator.pop(context);
                        await Get.toVip();
                        controller.buyVip();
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
                        Navigator.pop(context);
                        final result = await controller.buyCommunity(
                            controller.community.value.dynamicId ?? 0);
                        if (!result) {
                          EasyToast.show('购买成功');
                          controller.buyGold();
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
      appBar: _buildAppBar(),
      body: Stack(
        children: <Widget>[
          Column(
            children: <Widget>[
              Expanded(
                child: CustomScrollView(
                  slivers: <Widget>[
                    _buildTitle().sliver,
                    Obx(() {
                      return controller.community.value.canWatch == true
                          ? _buildContent()
                          : _buildCover(context).sliver;
                    }),
                    _buildContentBottom().marginOnly(bottom: 15.w).sliver,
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
            ],
          ).onOpaqueTap(() {
            controller.focusNode.unfocus();
          }),
          Obx(() {
            return controller.community.value.dynamicId == 0
                ? Container(
                    color: COLOR.themColor,
                    child: const BaseLoadingWidget(),
                  )
                : const SizedBox.shrink();
          }),
        ],
      ),
    );
  }
}
