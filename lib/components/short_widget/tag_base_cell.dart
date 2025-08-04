import 'package:flutter/material.dart';
import 'package:yuseman_app/assets/styles.dart';
import 'package:yuseman_app/model/tag/tags_model.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TagBaseCell extends StatelessWidget {
  final TagsModel tag;

  const TagBaseCell({super.key, required this.tag});

  Widget _buildText() =>
      Text(tag.tagsTitle ?? '', maxLines: 1, overflow: TextOverflow.ellipsis);

  @override
  Widget build(BuildContext context) => Container(
        width: 84.w,
        height: 32.w,
        padding: EdgeInsets.symmetric(horizontal: 9.w),
        decoration: BoxDecoration(
          color: Styles.color.lightBgColor,
          borderRadius: Styles.borderRadius.xs,
        ),
        child: Center(child: _buildText()),
      );
}
