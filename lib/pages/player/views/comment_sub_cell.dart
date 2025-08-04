/*
 * @Author: wangdazhuang
 * @Date: 2024-08-29 09:05:46
 * @LastEditTime: 2024-12-06 14:26:02
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /yuseman_app/lib/app/pages/player/views/comment_sub_cell.dart
 */
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter/material.dart';
import 'package:yuseman_app/utils/extension.dart';
import 'package:yuseman_app/assets/styles.dart';
import 'package:yuseman_app/model/comment/comment_model.dart';
import 'package:yuseman_app/theme/color.dart';

class CommentSubCell extends StatefulWidget {
  final CommentModel model;
  final void Function(CommentModel) tap;
  final void Function(CommentModel) likeTap;

  const CommentSubCell(
      {super.key,
      required this.model,
      required this.tap,
      required this.likeTap});

  @override
  State<StatefulWidget> createState() {
    return CommentSubCellState();
  }
}

class CommentSubCellState extends State<CommentSubCell> {
  @override
  Widget build(BuildContext context) {
    final name = widget.model.nickName;
    final content = widget.model.content;
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('$name:',
            style: kTextStyle(COLOR.hexColor("#36a5e9"), fontsize: 12.w)),
        SizedBox(width: 2.w),
        Expanded(
          child: Text(
            content,
            style: kTextStyle(COLOR.hexColor("#9f9f9f"), fontsize: 12.w),
          ),
        )
      ],
    ).onTap(() {
      widget.tap(widget.model);
    }).marginBottom(10.w);
  }
}
