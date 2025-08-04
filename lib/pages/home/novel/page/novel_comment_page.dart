import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:yuseman_app/pages/home/novel/controller/novel_comment_page_controller.dart';
import 'package:yuseman_app/theme/color.dart';
import 'package:yuseman_app/components/image_view.dart';
import 'package:yuseman_app/components/no_more/no_data.dart';
import 'package:yuseman_app/components/no_more/no_more.dart';
import 'package:yuseman_app/components/text_view.dart';
import 'package:yuseman_app/utils/extension.dart';
import 'package:yuseman_app/utils/utils.dart';
import 'package:yuseman_app/generate/app_image_path.dart';

import 'package:yuseman_app/utils/ad_jump.dart';
import 'package:yuseman_app/model/comment/comment_model.dart';

class NovelCommentPage extends StatefulWidget {
  final int fictionId;

  const NovelCommentPage({
    super.key,
    required this.fictionId,
  });

  @override
  State<NovelCommentPage> createState() => _NovelCommentPageState();
}

class _NovelCommentPageState extends State<NovelCommentPage> {
  final controller = Get.find<NovelCommentPageController>();

  @override
  void initState() {
    controller.initData(widget.fictionId);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR.white,
      body: _buildBodyView(),
    );
  }

  _buildBodyView() {
    return Column(
      children: [
        Expanded(
            child: PagedListView<int, CommentModel>(
          padding:
              EdgeInsets.only(left: 15.w, right: 15.w, top: 10.w, bottom: 60.w),
          pagingController: controller.pagingController,
          builderDelegate: PagedChildBuilderDelegate<CommentModel>(
              firstPageProgressIndicatorBuilder: (context) =>
                  const SizedBox.shrink(),
              newPageProgressIndicatorBuilder: (context) =>
                  const SizedBox.shrink(),
              noMoreItemsIndicatorBuilder: (context) => const NoMore(),
              noItemsFoundIndicatorBuilder: (context) => const NoData(),
              itemBuilder: (context, value, index) {
                return buildItemCommentView(value);
              }),
        )),
        _buildFloatingBottonView(),
      ],
    ).onTap(() {
      controller.resetCommentInfo();
    });
  }

  buildItemCommentView(CommentModel model) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildUserInfoView(model),
        Padding(
          padding: EdgeInsets.only(left: 40.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 8.w),
              SizedBox(
                width: double.infinity,
                child: TextView(
                  model.content,
                  textColor: COLOR.black,
                  textSize: 12.w,
                  textAlign: TextAlign.start,
                ),
              ).onTap(() {
                if (model.jump == true) {
                  kAdjump(model.jumpUrl, 0);
                } else {
                  controller.updateCommentInfo(
                      model.nickName, model.commentId, model.commentId);
                }
              }),
              model.replyNum > 0
                  ? FutureBuilder<List<CommentModel>>(
                      future: controller.getNovelCommentParent(model.commentId),
                      builder: (context, snapshot) {
                        if (snapshot.hasData &&
                            (snapshot.data?.length ?? 0) > 0) {
                          //是否显示全部评论
                          var isShowAllComment = true.obs;
                          if (snapshot.data!.length > 2) {
                            isShowAllComment.value = false;
                          }
                          return Container(
                            margin: EdgeInsets.only(top: 5.w),
                            decoration: BoxDecoration(
                              color: COLOR.color_F5F5F5,
                              borderRadius: BorderRadius.circular(5.w),
                            ),
                            child: Obx(() => isShowAllComment.value
                                ? ListView.builder(
                                    shrinkWrap: true,
                                    padding: EdgeInsets.all(10.w),
                                    physics:
                                        const NeverScrollableScrollPhysics(),
                                    itemCount: snapshot.data?.length,
                                    itemBuilder:
                                        (BuildContext context, int index) {
                                      if (model.commentId ==
                                          snapshot.data![index].parentId) {
                                        return _buildItemReplyCommentView(
                                            snapshot.data![index]);
                                      } else {
                                        return _buildItemReplyCommentReplyView(
                                            snapshot.data![index],
                                            model.commentId);
                                      }
                                    },
                                  )
                                : ListView.builder(
                                    shrinkWrap: true,
                                    padding: EdgeInsets.all(10.w),
                                    physics:
                                        const NeverScrollableScrollPhysics(),
                                    itemCount: snapshot.data?.length,
                                    itemBuilder:
                                        (BuildContext context, int index) {
                                      return _buildItemReplyCommentListView(
                                        model: snapshot.data![index],
                                        index: index,
                                        isShowAllComment:
                                            isShowAllComment.value,
                                        replyCount: snapshot.data!.length,
                                        onTap: () {
                                          isShowAllComment.value = true;
                                        },
                                      );
                                    },
                                  )),
                          );
                        }
                        return const SizedBox.shrink();
                      })
                  : const SizedBox.shrink(),
              SizedBox(height: 20.w),
            ],
          ),
        ),
      ],
    );
  }

  _buildUserInfoView(CommentModel model) {
    return SizedBox(
      height: 35.w,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          ImageView(
            model.logo,
            width: 35.w,
            height: 35.w,
            fit: BoxFit.cover,
            borderRadius: BorderRadius.circular(18.w),
          ),
          SizedBox(width: 5.w),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextView(
                model.nickName,
                textColor: COLOR.color_8e8e93,
                textSize: 12.w,
                fontWeight: FontWeight.w600,
              ),
              TextView(
                Utils.dateAgo(model.createdAt),
                textColor: COLOR.color_B7B7B7,
                textSize: 11.w,
              ),
            ],
          ),
        ],
      ),
    );
  }

  _buildItemReplyCommentListView({
    required CommentModel model,
    required int index,
    required bool isShowAllComment,
    required int replyCount,
    Function()? onTap,
  }) {
    if (replyCount < 2) {
      return _buildItemReplyCommentView(model);
    } else {
      if (index < 1) {
        return _buildItemReplyCommentView(model);
      } else {
        if (index == 1) {
          return GestureDetector(
            onTap: onTap,
            child: _buildItemLookReplyView(replyCount - 1),
          );
        } else {
          return const SizedBox.shrink();
        }
      }
    }
  }

  _buildItemReplyCommentView(CommentModel model) {
    return Row(
      children: [
        TextView(
          model.nickName,
          textSize: 12.w,
          textColor: COLOR.color_36a5e9,
        ),
        SizedBox(width: 8.w),
        TextView(
          model.content,
          textSize: 12.w,
          textColor: COLOR.color_9f9f9f,
          textAlign: TextAlign.start,
        ).onTap(() {
          controller.updateCommentInfo(
              model.nickName, model.commentId, model.parentId);
        }),
      ],
    );
  }

  _buildItemReplyCommentReplyView(CommentModel model, int topId) {
    return Row(
      children: [
        TextView(
          model.nickName,
          textSize: 12.w,
          textColor: COLOR.color_36a5e9,
        ),
        SizedBox(width: 3.w),
        TextView(
          "回复",
          textSize: 12.w,
          textColor: COLOR.color_9f9f9f,
        ),
        SizedBox(width: 3.w),
        Row(
          children: [
            TextView(
              model.beUserName,
              textSize: 12.w,
              textColor: COLOR.color_36a5e9,
            ),
            SizedBox(width: 8.w),
            TextView(
              model.content,
              textSize: 12.w,
              textColor: COLOR.color_9f9f9f,
              textAlign: TextAlign.start,
            ).onTap(() {
              controller.updateCommentInfo(
                  model.nickName, model.commentId, topId);
            }),
          ],
        ),
      ],
    );
  }

  _buildItemLookReplyView(int reply) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        TextView(
          "查看 $reply 条回复",
          textSize: 11.w,
          textColor: COLOR.color_8e8e93,
        ),
        Icon(
          Icons.chevron_right,
          size: 14.w,
          color: COLOR.color_8e8e93,
        )
      ],
    );
  }

  _buildFloatingBottonView() {
    return Container(
      height: 60.w,
      padding: EdgeInsets.symmetric(horizontal: 15.w),
      decoration: BoxDecoration(
        color: COLOR.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            offset: Offset(0.0, 0.1.w),
            blurRadius: 16.0,
          ),
        ],
      ),
      alignment: Alignment.center,
      child: Container(
        height: 35.w,
        padding: EdgeInsets.symmetric(horizontal: 15.w),
        decoration: BoxDecoration(
          color: COLOR.color_f5f5f5,
          borderRadius: BorderRadius.circular(5.w),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: Obx(() => TextField(
                    controller: controller.commentEditingController,
                    style: TextStyle(
                      color: COLOR.black,
                      fontSize: 13.w,
                    ),
                    decoration: InputDecoration(
                        hintText: controller.commentHint.value,
                        hintStyle: TextStyle(
                          color: COLOR.color_9b9b9b,
                          fontSize: 13.w,
                        ),
                        border: InputBorder.none,
                        isCollapsed: true),
                  )),
            ),
            SizedBox(width: 5.w),
            Obx(() => ImageView(
                  controller.isHaveValue.value
                      ? AppImagePath.comment_send_have_value
                      : AppImagePath.comment_send_default,
                  width: 20.w,
                  height: 20.w,
                ).onTap(() {
                  controller.startComment();
                })),
          ],
        ),
      ),
    );
  }
}
