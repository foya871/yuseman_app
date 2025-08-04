import 'package:yuseman_app/model/comics/comics_base.dart';
import 'package:yuseman_app/theme/color.dart';
import 'package:yuseman_app/components/image_view.dart';
import 'package:yuseman_app/components/text_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

///个人中心用上的漫画Itme
///我的喜欢、历史记录
class ComicsItemView extends StatelessWidget {
  final ComicsBaseModel? comics; // ComicsBaseModel 或 null
  final String? imagePath; // imagePath 或 null
  final String? comicsName; // comicsName 或 null
  final bool? isEnd; // 连载还是完结状态，
  final int? totalChapters; // 总章节数，null 或者传递

  const ComicsItemView({
    super.key,
    this.comics, // 通过 ComicsBaseModel 传递（优先）
    this.imagePath, // 通过 imagePath 等传递（如果 comics 为空）
    this.comicsName,
    this.isEnd,
    this.totalChapters,
  }) : assert(
            comics != null ||
                (imagePath != null &&
                    comicsName != null &&
                    isEnd != null &&
                    totalChapters != null),
            '必须传递 comics 或者完整的 imagePath, comicsName, seriesStatus, totalChapters'); // 确保至少传入一个有效的参数

  @override
  Widget build(BuildContext context) {
    ComicsBaseModel? model;
    if (comics == null) {
      model = ComicsBaseModel(
        coverImg: imagePath,
        comicsTitle: comicsName,
        isEnd: isEnd,
        chapterNewNum: totalChapters,
      );
    } else {
      model = comics;
    }
    return Container(
      color: COLOR.white,
      child: Column(
        children: [
          ImageView(
            model?.coverImg ?? "",
            width: double.infinity,
            height: 228.w,
            fit: BoxFit.cover,
          ),
          SizedBox(height: 4.w),
          Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(horizontal: 3.w),
            child: TextView(
              model?.comicsTitle ?? "",
              textSize: 14.w,
              textColor: COLOR.color_333333,
              fontWeight: FontWeight.w600,
              textAlign: TextAlign.start,
              maxLines: 2,
            ),
          ),
          SizedBox(height: 2.w),
          Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(horizontal: 3.w),
            child: TextView(
              model?.isEnd == true
                  ? "完结 共${model?.chapterNewNum}话"
                  : "连载 更新至${model?.chapterNewNum}话",
              textSize: 11.w,
              textColor: COLOR.color_343636,
              textAlign: TextAlign.start,
            ),
          ),
        ],
      ),
    );
  }

  getImagePath() {}
}
