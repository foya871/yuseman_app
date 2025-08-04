import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yuseman_app/components/image_view.dart';

final BoxDecoration _decoration = BoxDecoration(
  color: const Color(0xff5c1bc2).withOpacity(0.1),
  borderRadius: BorderRadius.only(
      topLeft: Radius.circular(10.w), topRight: Radius.circular(10.w)),
);

class ComicStationListItem extends StatelessWidget {
  const ComicStationListItem({
    super.key,
    required this.comicsTitle,
    required this.coverImg,
    required this.watchCondition,
    required this.isEnd,
    required this.price,
    required this.chapterNewNum,
  });

  final String comicsTitle;
  final String coverImg;
  final int watchCondition;
  final bool isEnd;
  final int price;
  final int chapterNewNum;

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
      child: watchCondition == 2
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
                    "$price",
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
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter, // 渐变开始位置
            end: Alignment.bottomCenter, // 渐变结束位置
            colors: [
              Color.fromRGBO(22, 15, 40, 0), // rgba(22, 15, 40, 0)
              Color(0xFF111316), // #111316
            ],
            stops: [0.0, 1.15], // 渐变的停止位置
          ),
        ),
        child: Text(
          comicsTitle,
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
            color: isEnd ? const Color(0xffd6edfb) : const Color(0xffffe6d8),
            borderRadius: BorderRadius.circular(2.w),
          ),
          child: Text(
            isEnd ? "已完结·共$chapterNewNum话" : "连载中·更新$chapterNewNum话",
            style: TextStyle(
                fontSize: 10.w,
                color:
                    isEnd ? const Color(0xff36a5e9) : const Color(0xffff813e)),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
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
                    coverImg,
                  ),
                ),
                if (watchCondition != 0) _buildCornerLabel(),
                _buildTitle(),
              ],
            ),
          ),
        ),
        SizedBox(height: 5.w),
        _buildSerial(),
      ],
    );
  }
}
