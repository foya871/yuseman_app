import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/utils/extension.dart';
import 'package:yuseman_app/assets/styles.dart';
import 'package:yuseman_app/components/circle_image.dart';
import 'package:yuseman_app/http/api_service.dart';
import 'package:yuseman_app/utils/utils.dart';
import 'package:yuseman_app/model/comment/comment_model.dart';
import 'package:yuseman_app/theme/color.dart';
import 'av_comment_list.dart';
import 'comment_sub_cell.dart';

class CommentCell extends StatefulWidget {
  final CommentModel model;
  final void Function(CommentModel) tap;
  final void Function(CommentModel, CommentModel) tapList;
  final void Function(CommentModel) likeLelvel1;
  final void Function(CommentModel, CommentModel) likeLevel2;
  final CommentsType type;
  final int? videoId;
  final int? esplodId;
  final int? dynamicId;
  final int? infoId;
  const CommentCell(
      {super.key,
      required this.model,
      this.videoId,
      this.dynamicId,
      this.infoId,
      this.esplodId,
      required this.type,
      required this.tap,
      required this.tapList,
      required this.likeLelvel1,
      required this.likeLevel2});

  @override
  State<StatefulWidget> createState() {
    return CommentCellState();
  }
}

class CommentCellState extends State<CommentCell> {
  //头像
  _buildLogo() {
    return CircleImage.network(
      widget.model.logo,
      size: 34.w,
    );
  }

  addURL(CommentsType type) {
    return "video/commentList";
  }

  /// 获取二级回复
  Future getSecondCommentList() async {
    try {
      final params = {"videoId": widget.videoId};
      final s = await httpInstance.get(
        url: addURL(widget.type),
        queryMap: {
          ...params,
          "page": 1,
          "pageSize": 100,
          "parentId": widget.model.commentId,
        },
        complete: CommentModel.fromJson,
      );
      if (s is List<CommentModel> == false) {
        return;
      }
      widget.model.replyItems = s;
      if (mounted) {
        setState(() {});
      }
    } catch (_) {}
  }

//名字
  _buildName() {
    final name = widget.model.nickName;
    return Text(
      name,
      style: kTextStyle(COLOR.hexColor("#8e8e93"),
          fontsize: 12.w, weight: FontWeight.bold),
    );
  }

  _buildTime() {
    return Text(Utils.dateAgoCh(widget.model.createdAt),
        style: kTextStyle(COLOR.hexColor("#b7b7b7"), fontsize: 11.w));
  }

  ///内容
  _buildContent() {
    return Text(
      widget.model.content,
      style: kTextStyle(COLOR.hexColor("#333"),
          fontsize: 12.w, weight: FontWeight.bold),
    );
  }

  // ///点赞和回复
  // _buildLikeAndReply() {
  //   return Row(
  //     mainAxisAlignment: MainAxisAlignment.start,
  //     crossAxisAlignment: CrossAxisAlignment.center,
  //     children: [
  //       Visibility(
  //         visible: false,
  //         child: Image.asset(
  //           widget.model.isLike
  //               ? AppImagePath.player_like_y
  //               : AppImagePath.player_like,
  //           width: 18.w,
  //           height: 18.w,
  //         ).onOpaqueTap(
  //           () {
  //             widget.likeLelvel1(widget.model);
  //           },
  //         ),
  //       ),
  //       SizedBox(width: 8.w),
  //       Text(Utils.numFmt(widget.model.fakeLikes),
  //           style: kTextStyle(COLOR.hexColor("#BEBEBE"), fontsize: 12.w)),
  //       Text('回复', style: kTextStyle(COLOR.hexColor("#999"), fontsize: 12.w))
  //           .marginOnly(left: 20.w)
  //           .onOpaqueTap(() {
  //         widget.tap(widget.model);
  //       }),
  //     ],
  //   );
  // }

  _buildExpand() {
    if (widget.model.replyNum == 0) return const SizedBox.shrink();
    final isEmpty = widget.model.replyItems?.isEmpty ?? false;
    if (isEmpty) {
      return Row(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text("查看${widget.model.replyNum}条回复",
                  style: kTextStyle(COLOR.hexColor("#F5008C"), fontsize: 12.w))
              .marginLeft(15.w),
        ],
      ).marginOnly(top: 14.w).onOpaqueTap(() {
        getSecondCommentList();
      });
    }
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: COLOR.hexColor("#f5f5f5"),
        borderRadius: BorderRadius.circular(5.w),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: widget.model.replyItems!
            .map(
              (e) => CommentSubCell(
                model: e,
                tap: (subItem) {
                  widget.tapList(widget.model, subItem);
                },
                likeTap: (e) {
                  widget.likeLevel2(widget.model, e);
                },
              ),
            )
            .toList(),
      ),
    ).paddingHorizontal(10.w).paddingVertical(10.w);
  }

  _buildRight() {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildName(),
          SizedBox(height: 4.w),
          _buildTime(),
          SizedBox(height: 8.w),
          _buildContent(),
          SizedBox(height: 6.w),
          _buildExpand(),
        ],
      ).paddingOnly(left: 8.w),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildLogo(),
        _buildRight(),
      ],
    ).onOpaqueTap(() {
      widget.tap(widget.model);
    }).paddingBottom(15.w);
  }
}
