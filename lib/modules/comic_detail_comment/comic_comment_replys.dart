import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/api/api.dart';
import 'package:yuseman_app/model/comic_comment_cell_model/model.dart';

import 'controller.dart';

class ComicCommentReplys extends StatefulWidget {
  const ComicCommentReplys(
      {super.key,
      required this.comicId,
      required this.parentId,
      required this.replyNum});

  final int comicId;

  final int parentId;

  final int replyNum;

  @override
  State<ComicCommentReplys> createState() => _ComicCommentReplysState();
}

class _ComicCommentReplysState extends State<ComicCommentReplys> {
  List<ComicCommendCellModel> replyList = [];

  int get lastReplyNum => widget.replyNum - replyList.length;

  final int pageSize = 30;

  int page = 0;

  bool isLoading = false;

  void _loadReplyComments() async {
    if (isLoading) return;
    isLoading = true;
    final resp = await Api.getComicCommentList(
        widget.comicId, page + 1, pageSize, widget.parentId);

    replyList.addAll(resp);
    isLoading = false;
    page++;
    setState(() {});
  }

  Widget _buildReplyComment(int index) {
    final reply = replyList[index];

    return GetBuilder<ComicDetailCommentController>(
      builder: (controller) {
        return GestureDetector(
          onTap: () {
            debugPrint('reply.commentId: ${reply.commentId}');
            if (reply.commentId != null) {
              controller.setReply(reply);
            }
          },
          child: RichText(
            text: TextSpan(
              children: [
                TextSpan(
                    text: "${reply.nickName}: ",
                    style: TextStyle(
                      color: const Color(0xff36a5e9),
                      fontSize: 12.w,
                    )),
                TextSpan(
                    text: "${reply.content}",
                    style: TextStyle(
                      fontSize: 12.w,
                      color: const Color(0xff9f9f9f),
                    )),
              ],
            ),
          ),
        );
      },
    );

    // return Wrap(
    //   children: [
    //     _buildNickName(reply.nickName ?? ''),
    //     Text(
    //         "${reply.content}${reply.content}${reply.content}${reply.content}${reply.content}${reply.content}${reply.content}${reply.content}" ??
    //             '',
    //         style: TextStyle(fontSize: 12.w, color: const Color(0xff222222))),
    //   ],
    // );

    // return Row(
    //   mainAxisAlignment: MainAxisAlignment.start,
    //   crossAxisAlignment: CrossAxisAlignment.start,
    //   mainAxisSize: MainAxisSize.max,
    //   children: [
    //     _buildNickName(reply.nickName ?? ''),
    //     Expanded(
    //       child: Text(
    //         "${reply.content}${reply.content}${reply.content}${reply.content}${reply.content}${reply.content}${reply.content}${reply.content}" ??
    //             '',
    //         style: TextStyle(fontSize: 12.w, color: const Color(0xff222222)),
    //       ),
    //     ),
    //   ],
    // );
  }

  Widget _buildReplyNum() {
    return GestureDetector(
      onTap: () {
        _loadReplyComments();
      },
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            '查看${lastReplyNum == widget.replyNum ? '' : '剩余'} $lastReplyNum 条回复',
            style: TextStyle(fontSize: 11.w, color: const Color(0xff8e8e93)),
          ),
          SizedBox(
            width: 1.w,
          ),
          Icon(
            Icons.arrow_forward_ios,
            size: 11.w,
            color: const Color(0xff8e8e93),
            weight: 900,
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ...List.generate(
            replyList.length,
            (index) => index == 0
                ? _buildReplyComment(index)
                : Padding(
                    padding: EdgeInsets.only(top: 5.w),
                    child: _buildReplyComment(index),
                  )),
        if (lastReplyNum > 0) _buildReplyNum(),
      ],
    );
  }
}
