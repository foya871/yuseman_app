/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-10-18 09:56:39
 * @LastEditors: wangdazhuang
 * @LastEditTime: 2024-11-07 16:17:20
 * @FilePath: /51yuseman_app/lib/common/components/short_widget/blogger_video_collection_cell.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/theme/color.dart';
import 'package:yuseman_app/components/image_view.dart';
import 'package:yuseman_app/generate/app_image_path.dart';
import '../../assets/styles.dart';
import '../../../model/blogger/blogger_video_collection.dart';
import '../../utils/extension.dart';
import 'package:yuseman_app/routes/routes.dart';

class BloggerVideoCollectionCell extends StatelessWidget {
  final BloggerVideoCollectionModel model;
  final VoidCallback? onTapBuy; //购买按钮

  const BloggerVideoCollectionCell(this.model, {super.key, this.onTapBuy});

  // 顶部重影
  Widget _buildMultiShadow() {
    return Image.asset(
      AppImagePath.blogger_collection_shadow_short,
      width: 140.w,
      height: 15.w,
    );
  }

  Widget _buildVideoNum() {
    return Row(
      children: [
        Image.asset(
          AppImagePath.blogger_collection_video_num,
          width: 13.w,
          height: 13.w,
        ),
        SizedBox(width: 3.w),
        Text(
          '${model.videoNum}',
          style: TextStyle(color: COLOR.white, fontSize: 13.w),
        )
      ],
    );
  }

  Widget _buildBuyButton({required Color priceBg}) {
    if (model.isUnlock) {
      return Container(
        width: 102.5.w,
        height: 22.5.w,
        decoration: BoxDecoration(
          border: Border.all(color: COLOR.color_1a1d29),
          borderRadius: Styles.borderRadius.all(5.w),
        ),
        alignment: Alignment.center,
        child: Text(
          '观看合集',
          style: TextStyle(color: COLOR.color_1a1d29, fontSize: 12.w),
        ),
      ).onOpaqueTap(() => Get.toPlayVideo(videoId: model.firstVideoId));
    }
    final isVip = model.price == 0.0;
    final unlockTxt =
        model.price == 0.0 ? 'VIP' : model.price.toStringAsShort();
    return Row(
      children: [
        Container(
          width: 37.5.w,
          height: 22.5.w,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            borderRadius: Styles.borderRadius.left(5.w),
            color: priceBg,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (!isVip)
                Image.asset(
                  AppImagePath.icon_gold,
                  width: 10.5.w,
                  height: 10.5.w,
                ),
              SizedBox(width: 3.w),
              Text(
                unlockTxt,
                style: TextStyle(
                  color: COLOR.color_fbe945,
                  fontSize: 12.w,
                  fontWeight: FontWeight.bold,
                ),
              )
            ],
          ),
        ),
        Container(
          width: 64.w,
          height: 22.5.w,
          decoration: BoxDecoration(
            borderRadius: Styles.borderRadius.right(5.w),
            color: COLOR.color_ff813e,
          ),
          alignment: Alignment.center,
          child: Text(
            '解锁合集',
            style: TextStyle(color: COLOR.black, fontSize: 12.w),
          ),
        )
      ],
    ).onTap(onTapBuy);
  }

  Widget _buildLongLeading() {
    return Column(
      children: [
        _buildMultiShadow(),
        Stack(
          children: [
            ImageView(
              model.coverImg,
              width: 155.w,
              height: 93.w,
              borderRadius: Styles.borderRadius.s,
            ),
            Positioned(
              bottom: 0,
              child: Container(
                width: 155.w,
                height: 27.w,
                decoration: BoxDecoration(
                  borderRadius: Styles.borderRadius.bottom(5.w),
                  color: COLOR.black.withOpacity(0.7),
                ),
                padding: EdgeInsets.only(left: 5.w),
                alignment: Alignment.center,
                child: _buildVideoNum(),
              ),
            )
          ],
        )
      ],
    );
  }

  Widget _buildLongTrailing() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          model.collectionName,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            color: COLOR.black,
            fontSize: 13.w,
          ),
        ),
        SizedBox(height: 5.w),
        _buildBuyButton(priceBg: COLOR.black),
      ],
    );
  }

  Widget _buildLong() {
    return Row(
      children: [
        _buildLongLeading(),
        SizedBox(width: 10.w),
        Expanded(child: _buildLongTrailing()),
      ],
    );
  }

  Widget _buildShort() {
    final width = 167.w;
    return Column(
      children: [
        _buildMultiShadow(),
        Stack(
          children: [
            ImageView(
              model.coverImg,
              width: width,
              height: 233.w,
              borderRadius: Styles.borderRadius.all(10.w),
            ),
            Positioned(
              bottom: 0,
              child: Container(
                width: width,
                padding: EdgeInsets.all(5.w),
                decoration: BoxDecoration(
                  borderRadius: Styles.borderRadius.bottom(10.w),
                  color: COLOR.black.withOpacity(0.7),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      model.collectionName,
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(color: COLOR.white, fontSize: 13.w),
                    ),
                    SizedBox(height: 5.w),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _buildVideoNum(),
                        _buildBuyButton(priceBg: COLOR.color_1a1d29),
                      ],
                    )
                  ],
                ),
              ),
            )
          ],
        )
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    if (model.isLong) {
      return _buildLong()
          .onTap(() => Get.toBloggerCollectionDetail(model.collectionId));
    } else {
      return _buildShort()
          .onTap(() => Get.toBloggerCollectionDetail(model.collectionId));
    }
  }
}
