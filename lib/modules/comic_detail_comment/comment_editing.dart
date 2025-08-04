import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'controller.dart';

class CommentEditingView extends StatefulWidget {
  const CommentEditingView({super.key});

  @override
  State<CommentEditingView> createState() => _CommentEditingViewState();
}

class _CommentEditingViewState extends State<CommentEditingView> {
  final controller = Get.find<ComicDetailCommentController>();

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          padding: EdgeInsets.only(left: 16.w, right: 10.w),
          decoration: BoxDecoration(
            color: const Color(0xfff5f5f5), // 输入框背景色
            borderRadius: BorderRadius.circular(5.w), // 圆角
          ),
          child: Row(
            children: [
              Expanded(
                child: Obx(() => TextField(
                      controller: controller.commentController,
                      maxLines: 1,
                      decoration: InputDecoration(
                        contentPadding: EdgeInsets.symmetric(
                            vertical: 0.w, horizontal: 0.w),
                        border: InputBorder.none, // 无边框
                        hintText: controller.reply.value != null
                            ? "回复@${controller.reply.value?.nickName}${controller.reply.value?.commentId}"
                            : '发表一下对漫画的评论吧~',
                        hintStyle: TextStyle(
                          fontSize: 11.w,
                          color: const Color(0xff9f9f9f),
                        ),
                      ),
                    )),
              ),
              SizedBox(
                width: 10.w,
              ),
              GestureDetector(
                onTap: () {
                  // controller.commentController.clear();
                  controller.sendComment();
                },
                child: Obx(() => Image.asset(
                      controller.content.value.isNotEmpty
                          ? "assets/icon/ic_send.png"
                          : "assets/icon/ic_send_disable.png",
                      width: 20.w,
                      height: 20.w,
                    )),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
