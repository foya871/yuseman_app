import 'package:get/get.dart';
import 'package:yuseman_app/model/comic_cell_model/comic_cell_model.dart';
import 'package:yuseman_app/routes/routes_parameters_jump.dart';
import 'package:yuseman_app/assets/styles.dart';
import 'package:yuseman_app/components/image_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

final BoxDecoration _decoration = BoxDecoration(
  color: const Color(0xff5c1bc2).withOpacity(0.1),
  borderRadius: BorderRadius.only(
      topLeft: Radius.circular(10.w), topRight: Radius.circular(10.w)),
);

class ComicCell extends StatelessWidget {
  const ComicCell({super.key, required this.model});

  final ComicCellModel model;

  Widget _buildShadow() {
    return Stack(
      children: [
        SizedBox(
          width: double.infinity,
          height: 10.w,
        ),
        Positioned(
          bottom: 0,
          left: 5.w,
          right: 5.w,
          height: 5.w,
          child: Container(
            decoration: _decoration,
          ),
        ),
        Positioned(
          bottom: 0,
          left: 10.w,
          right: 10.w,
          height: 10.w,
          child: Container(decoration: _decoration),
        ),
      ],
    );
  }

  Widget _buildCornerLabel() {
    return Positioned(
      top: 0,
      right: 0,
      child: model.price == null || model.price == 0
          ? Image.asset(
              "assets/icon/ic_vip_tag.png",
              width: 30.w,
              height: 20.w,
            )
          : Container(
              width: 41.w,
              height: 20.w,
              decoration: BoxDecoration(
                  color: const Color(0xff1a1d29).withOpacity(0.8),
                  borderRadius: BorderRadius.only(
                      topRight: Radius.circular(5.w),
                      bottomLeft: Radius.circular(5.w))),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    "assets/icon/ic_gold_coin.png",
                    width: 12.5.w,
                    height: 12.5.w,
                  ),
                  SizedBox(width: 2.w),
                  Text(
                    "${model.price}",
                    style: TextStyle(
                      color: const Color(0xfffbe945),
                      fontSize: 12.w,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
    );
  }

  Widget _buildTitle() {
    return Positioned(
      left: 0,
      right: 0,
      bottom: 0,
      child: Container(
        padding: EdgeInsets.only(left: 5.w, right: 5.w, top: 7.w, bottom: 5.w),
        decoration: BoxDecoration(
          image: Styles.gradient.gradientImage,
        ),
        child: Text(
          model.comicsTitle ?? '',
          style: TextStyle(
            fontSize: 12.w,
            color: Colors.white,
          ),
          maxLines: 2,
          textAlign: TextAlign.left,
          overflow: TextOverflow.ellipsis,
        ),
      ),
    );
  }

  Widget _buildSerial() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Container(
          padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 1.h),
          decoration: BoxDecoration(
            color: model.isEnd ?? false
                ? const Color(0xffd6edfb)
                : const Color(0xffffe6d8),
            borderRadius: BorderRadius.circular(2.w),
          ),
          child: Text(
            model.isEnd ?? false
                ? "已完结·共${model.chapterNewNum}话"
                : "连载中·更新${model.chapterNewNum}话",
            style: TextStyle(
                fontSize: 10.w,
                color: model.isEnd ?? false
                    ? const Color(0xff36a5e9)
                    : const Color(0xffff813e)),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (model.comicsId != null) {
          Get.toComicDetail(comicId: model.comicsId ?? 0);
        }
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _buildShadow(),
          AspectRatio(
            aspectRatio: 109.w / 151.w,
            child: ClipRRect(
              borderRadius: BorderRadius.all(Radius.circular(5.w)),
              child: Stack(
                children: [
                  Positioned.fill(
                    child: ImageView(
                      model.coverImg ?? '',
                    ),
                  ),
                  if (model.watchCondition != 0) _buildCornerLabel(),
                  _buildTitle(),
                ],
              ),
            ),
          ),
          SizedBox(height: 5.w),
          _buildSerial(),
        ],
      ),
    );
  }
}
