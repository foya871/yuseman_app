/*
 * @Author: wangdazhuang
 * @Date: 2024-08-28 19:50:08
 * @LastEditTime: 2024-11-26 21:01:58
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /yuseman_app/lib/app/pages/player/views/av_comment_list.dart
 */

import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/pages/player/views/comment_cell.dart';
import 'package:yuseman_app/routes/routes.dart';
import 'package:yuseman_app/components/common_permission_alert.dart';
import 'package:yuseman_app/components/easy_toast.dart';
import 'package:yuseman_app/utils/extension.dart';
import 'package:yuseman_app/generate/app_image_path.dart';
import 'package:yuseman_app/assets/styles.dart';
// import 'package:yuseman_app/components/circle_image.dart';
import 'package:yuseman_app/components/no_more/no_data.dart';
import 'package:yuseman_app/http/api_service.dart';
import 'package:yuseman_app/model/comment/comment_model.dart';
import 'package:yuseman_app/services/user_service.dart';
import 'package:yuseman_app/theme/color.dart';

typedef CommentsType = int;

abstract class CommentTypeEnumValue {
  //播放器
  static const CommentsType player = 1;

  //短视频
  static const CommentsType short = 2;
}

class AvCommentList extends StatefulWidget {
  final int? videoId;
  final int? episodeId;
  final int? dynamicId;
  final int? infoId;
  final CommentsType type;

// 针对短视频
  final int? commentCount;

  const AvCommentList({
    super.key,
    this.videoId,
    this.commentCount,
    required this.type,
    this.episodeId,
    this.dynamicId,
    this.infoId,
  });

  @override
  State<StatefulWidget> createState() {
    return PlayerCommentsState();
  }
}

class PlayerCommentsState extends State<AvCommentList> {
  int _page = 1;
  final _pageSize = 30;
  List<CommentModel> commentItems = [];
  bool requesting = false;
  final refreshController = EasyRefreshController();
  CommentModel? selectedItem;
  CommentModel? topModel;
  final controller = TextEditingController();
  final node = FocusNode();

  /// 刷新
  Future<IndicatorResult> onRefreshComments() async {
    _page = 1;

    final params = {"videoId": widget.videoId ?? 0};
    try {
      final s = await httpInstance.get(
        url: "video/commentList",
        queryMap: {
          "page": _page,
          "pageSize": _pageSize,
          ...params,
        },
        complete: CommentModel.fromJson,
      );
      if (s is List<CommentModel> == false) {
        return IndicatorResult.fail;
      }
      commentItems = s;
      if (mounted) {
        setState(() {});
      }
      if (s.isEmpty) {
        return IndicatorResult.none;
      }
      return IndicatorResult.success;
    } catch (_) {
      return IndicatorResult.fail;
    }
  }

  // 上拉加载更多
  Future<IndicatorResult> onLoadComments() async {
    try {
      _page = _page + 1;
      final params = {"videoId": widget.videoId ?? 0};
      final s = await httpInstance.get(
        url: "video/commentList",
        queryMap: {
          ...params,
          "page": _page,
          "pageSize": _pageSize,
        },
        complete: CommentModel.fromJson,
      );
      if (s is List<CommentModel> == false) {
        return IndicatorResult.fail;
      }
      commentItems.addAll(s);
      if (mounted) {
        setState(() {});
      }
      if (s.isEmpty) {
        return IndicatorResult.noMore;
      }
      return IndicatorResult.success;
    } catch (_) {
      return IndicatorResult.fail;
    }
  }

  addURL(CommentsType type) {
    return 'video/saveComment';
  }

  // 添加评论
  Future addComments(String content) async {
    if (requesting) {
      return;
    }
    requesting = true;
    try {
      final params = {"videoId": widget.videoId};

      final s = await httpInstance.post(
          url: addURL(widget.type),
          body: {
            ...params,
            "content": content,
            "topId": topModel?.commentId ?? 0,
            "parentId": selectedItem?.commentId ?? 0,
          },
          complete: CommentModel.fromJson);
      requesting = false;
      EasyToast.show("评论成功,请等待审核!");
      if (s is CommentModel == false) {
        reset();
        return;
      }
      if (topModel != null && selectedItem != null) {
        CommentModel some =
            commentItems.firstWhere((e) => e.commentId == topModel!.commentId);
        some.replyNum += 1;
        some.replyItems?.add(s);
      } else {
        if (commentItems.isEmpty) {
          commentItems.add(s);
        } else {
          commentItems.insert(0, s);
        }
      }
      reset();
    } catch (_) {
      requesting = false;
      reset();
    }
  }

  void reset() {
    selectedItem = null;
    topModel = null;
    controller.text = "";
    node.unfocus();
    if (mounted) {
      setState(() {});
    }
  }

  _buildCommentList() {
    return SliverPadding(
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.w),
      sliver: commentItems.isEmpty
          ? SizedBox(
              width: Get.width,
              height: 250.w,
              child: const Center(child: NoData()),
            ).sliver
          : SliverList.builder(
              itemCount: commentItems.length,
              itemBuilder: (context, index) {
                return CommentCell(
                  type: widget.type,
                  videoId: widget.videoId,
                  esplodId: widget.episodeId,
                  dynamicId: widget.dynamicId,
                  infoId: widget.infoId,
                  model: commentItems[index],
                  tap: (v) {
                    /// 回复
                    selectedItem = v;
                    topModel = v;
                    node.requestFocus();
                    if (mounted) {
                      setState(() {});
                    }
                  },
                  tapList: (m, m1) {
                    //m是顶层 m1是parent
                    selectedItem = m1;
                    topModel = m;
                    if (mounted) {
                      setState(() {});
                    }
                  },
                  likeLelvel1: (m) {},
                  likeLevel2: (m, m1) {},
                );
              },
            ),
    );
  }

  @override
  void initState() {
    super.initState();
    onRefreshComments();
    node.addListener(
      () {
        if (node.hasFocus && Get.find<UserService>().isVIP == false) {
          node.unfocus();
          permissionToast(
            Get.context!,
            desc: "会员才能评论哟!",
            okAction: () {
              Get.toVip();
            },
          );
          return;
        }
      },
    );
  }

  ///添加评论
  void sendAction() {
    if (controller.text.isEmpty) {
      node.unfocus();
      selectedItem = null;
      topModel = null;
      controller.text = "";
      setState(() {});
      return;
    }
    addComments(controller.text);
  }

  // _buildTxtReply() {
  //   return SizedBox(
  //     height: 34.w,
  //     child: Row(
  //       crossAxisAlignment: CrossAxisAlignment.center,
  //       mainAxisAlignment: MainAxisAlignment.start,
  //       children: [
  //         CircleImage.network(Get.find<UserService>().user.logo!, size: 34.w),
  //         Container(width: 1.w, height: 18.w, color: COLOR.color_999999)
  //             .marginOnly(left: 12.w, right: 4.w),
  //         Expanded(
  //           child: SizedBox(
  //             height: 34.w,
  //             width: double.infinity,
  //             child: TextField(
  //               cursorHeight: 20.w,
  //               focusNode: node,
  //               controller: controller,
  //               textAlignVertical: TextAlignVertical.center,
  //               textInputAction: TextInputAction.done,
  //               onEditingComplete: () {
  //                 node.unfocus();
  //                 sendAction();
  //               },
  //               cursorColor: COLOR.color_999999,
  //               decoration: InputDecoration(
  //                   hintText: selectedItem == null
  //                       ? "快来说说你的感想吧"
  //                       : '回复@${selectedItem!.nickName}',
  //                   hintStyle: kTextStyle(COLOR.color_999999, fontsize: 14.w),
  //                   focusedBorder: InputBorder.none,
  //                   contentPadding: EdgeInsets.only(bottom: 14.w),
  //                   border: InputBorder.none,
  //                   labelStyle: kTextStyle(Colors.black, fontsize: 15.w)),
  //             ),
  //           ),
  //         ),
  //       ],
  //     ),
  //   ).paddingHorizontal(14.w).paddingTop(12.w);
  // }

  // _buildLine() {
  //   return Container(
  //     height: 1.w,
  //     width: double.infinity,
  //     color: COLOR.hexColor("#e5e5e5"),
  //   ).paddingTop(5.w);
  // }

  _buildShortHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        SizedBox(width: 25.w),
        Text("全部${widget.commentCount ?? 0}条评论",
            style: kTextStyle(COLOR.color_333333,
                fontsize: 16.w, weight: FontWeight.w500)),
        Icon(
          Icons.cancel_rounded,
          size: 25.w,
          color: COLOR.color_666666,
        ).onTap(() {
          Get.back();
        }),
      ],
    ).paddingOnly(left: 14.w, top: 18.w, right: 14.w, bottom: 8.w);
  }

  _buildShortReplyTxt() {
    return Container(
      height: 44.w,
      width: 372.w,
      decoration: BoxDecoration(
          color: COLOR.hexColor("#F5F5F5"),
          borderRadius: BorderRadius.circular(22.w)),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: SizedBox(
              height: 44.w,
              width: double.infinity,
              child: TextField(
                cursorHeight: 20.w,
                focusNode: node,
                controller: controller,
                textAlignVertical: TextAlignVertical.center,
                textInputAction: TextInputAction.done,
                onEditingComplete: () {
                  node.unfocus();
                  sendAction();
                },
                cursorColor: COLOR.color_999999,
                decoration: InputDecoration(
                    hintText: selectedItem == null
                        ? "发条有爱的评论吧"
                        : '回复@${selectedItem!.nickName}',
                    hintStyle: kTextStyle(COLOR.color_999999, fontsize: 14.w),
                    focusedBorder: InputBorder.none,
                    contentPadding: EdgeInsets.only(bottom: 14.w),
                    border: InputBorder.none,
                    labelStyle: kTextStyle(Colors.black, fontsize: 15.w)),
              ),
            ).marginHorizontal(4.w),
          ),
          Image.asset(
            AppImagePath.player_comment_send,
            width: 24.w,
            height: 24.w,
          ).onTap(() {
            node.unfocus();
            sendAction();
          }),
        ],
      ).marginHorizontal(12.w),
    ).marginHorizontal(14.w).marginBottom(30.w);
  }

  @override
  Widget build(BuildContext context) {
    final isShort = widget.type == CommentTypeEnumValue.short;
    return Column(
      children: [
        isShort ? _buildShortHeader() : const SizedBox.shrink(),
        Expanded(
          child: EasyRefresh.builder(
            onRefresh: onRefreshComments,
            onLoad: onLoadComments,
            controller: refreshController,
            childBuilder: (context, physics) => CustomScrollView(
              physics: physics,
              slivers: <Widget>[
                _buildCommentList(),
              ],
            ),
          ),
        ),
        // isBottom ? _buildShortReplyTxt() : const SizedBox.shrink()
        _buildShortReplyTxt(),
      ],
    );
  }
}
