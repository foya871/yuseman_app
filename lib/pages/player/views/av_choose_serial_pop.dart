import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/model/video_base_model.dart';
import 'package:yuseman_app/pages/player/controllers/video_play_controller.dart';
import 'package:yuseman_app/assets/styles.dart';
import 'package:yuseman_app/utils/enum.dart';
import 'package:yuseman_app/utils/extension.dart';
import 'package:yuseman_app/generate/app_image_path.dart';

import '../../../theme/color.dart';

class AvChooseSerialPop extends StatelessWidget {
  final VideoPlayController vc;
  const AvChooseSerialPop({super.key, required this.vc});

  _buildClose() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Icon(
          Icons.cancel_outlined,
          color: COLOR.white,
          size: 25.w,
        ).onTap(Get.back)
      ],
    );
  }

  _buildNum() {
    final num = vc.currentVideo.serialVideos?.length ?? 0;
    return Text(
      "全部($num)",
      textAlign: TextAlign.left,
      style: kTextStyle(COLOR.white, fontsize: 18.w, weight: FontWeight.bold),
    );
  }

  _buildVIPOrBuyIcon(VideoBaseModel item) {
    final meisVip = item.videoType == VideoTypeValueEnum.VIP;
    final meisBuy = item.videoType == VideoTypeValueEnum.Pay;
    final meisFree = item.videoType == VideoTypeValueEnum.Commmon;
    if (meisFree) return const SizedBox.shrink();
    if (meisVip) {
      return Image.asset(AppImagePath.player_serial_vip_icon,
          width: 30.w, height: 19.w);
    }
    if (meisBuy) {
      return Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset(
            AppImagePath.player_gold_icon,
            width: 13.w,
            height: 13.w,
          ),
          SizedBox(width: 3.w),
          Text(
            item.priceText,
            style: kTextStyle(
              COLOR.hexColor("#fbe945"),
              fontsize: 13.w,
              weight: FontWeight.w600,
            ),
          )
        ],
      );
    }
  }

  ///切换
  void changeVideo(VideoBaseModel item) {
    vc.fetchVideoDetailById(item.videoId ?? 0);
    Get.back();
  }

  _buildList() {
    final items = vc.currentVideo.serialVideos ?? [];
    if (items.isEmpty) return const SizedBox.shrink();
    final itemW = (Get.width - 30.w - 10.w) / 2.0;
    final itemH = 38.w;
    final asp = itemW / itemH;
    return SliverGrid.builder(
      itemCount: items.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 10.w,
        crossAxisSpacing: 10.w,
        childAspectRatio: asp,
      ),
      itemBuilder: (context, index) {
        final item = items[index];
        final isme = item.videoId == vc.currentVideo.videoId!;
        final borderColor =
            isme ? COLOR.hexColor("#ffe585") : COLOR.hexColor("#48453b");
        final txtColor =
            isme ? COLOR.hexColor("#ffe585") : COLOR.hexColor("#7b808e");

        final style = kTextStyle(txtColor, fontsize: 12.w);
        final dec = BoxDecoration(
          color: isme ? COLOR.hexColor("#48453b") : COLOR.transparent,
          borderRadius: BorderRadius.circular(5.w),
          border: Border.all(
            color: borderColor,
            width: 1.w,
          ),
        );

        return Container(
          width: itemW,
          height: itemH,
          decoration: dec,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text('第${index + 1}集', style: style, textAlign: TextAlign.left),
              isme
                  ? Image.asset(AppImagePath.player_serials_ing,
                          width: 12.w, height: 12.w)
                      .marginLeft(5.w)
                  : const SizedBox.shrink(),
              const Spacer(),
              _buildVIPOrBuyIcon(item),
            ],
          ).marginHorizontal(15.w),
        ).onOpaqueTap(() => changeVideo(item));
      },
    ).sliverPaddingHorizontal(15.w);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: Get.height,
      decoration: BoxDecoration(
          color: COLOR.hexColor("#1a1d29"),
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(15.w),
            topRight: Radius.circular(15.w),
          )),
      child: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Column(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ///关闭按钮
                _buildClose(),
                SizedBox(height: 5.w),
                _buildNum(),
                SizedBox(height: 10.w),
              ],
            ).marginHorizontal(15.w).paddingTop(12.w),
          ),
          _buildList(),
        ],
      ),
    );
  }
}
