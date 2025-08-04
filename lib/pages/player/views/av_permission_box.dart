/*
 * @Author: wangdazhuang
 * @Date: 2024-11-07 09:47:30
 * @LastEditTime: 2025-03-12 15:22:35
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /yuseman_app/lib/app/pages/player/views/av_permission_box.dart
 */
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:media_kit_video/media_kit_video.dart';
import 'package:yuseman_app/pages/player/controllers/video_play_controller.dart';
import 'package:flutter/material.dart';
import 'package:yuseman_app/routes/routes.dart';
import 'package:yuseman_app/services/user_service.dart';
import 'package:yuseman_app/theme/color.dart';
import 'package:yuseman_app/assets/styles.dart';
import 'package:yuseman_app/components/easy_button.dart';
import 'package:yuseman_app/utils/extension.dart';
import 'package:yuseman_app/utils/enum.dart';

class AvPermissionBox extends StatelessWidget {
  final VideoPlayController vc;
  const AvPermissionBox({super.key, required this.vc});

  /// 返回或者退出全屏
  _back() {
    exitFullscreen(Get.context!);
    Get.back();
  }

  ///跳转VIP
  _jump2VIP() {
    Get.toVip();
  }

//分享
  _jump2Share() {
    Get.toShare();
  }

  //观影劵观看
  _buyVideoWithGold() {
    vc.buyVideoWithCoupon();
  }

  ///买或者是去VIP
  _buyAction() {
    final type = vc.currentVideo.reasonType ?? VideoReasonTypeValueEnum.VIP;
    final isVip = type == VideoReasonTypeValueEnum.VIP;
    if (isVip) {
      _jump2VIP();
      return;
    }
    vc.buyAction();
  }

  ///顶部
  _buildTop({required bool remainGold}) {
    final type = vc.currentVideo.reasonType ?? VideoReasonTypeValueEnum.VIP;
    final isVip = type == VideoReasonTypeValueEnum.VIP;
    double topGap = 25;
    List<Widget> children = List<Widget>.of([]);

    final back = Icon(
      Icons.arrow_back_ios,
      color: COLOR.white,
      size: 22.w,
    ).onTap(_back);
    children.add(back);
    if (isVip && !remainGold) {
      final vipTip = Text("升级VIP观看完整版",
              style: kTextStyle(COLOR.hexColor("#ffe585"), fontsize: 15.w))
          .onTap(_jump2VIP);
      children.add(vipTip);
    }
    return SizedBox(
      height: 44.w,
      child: Row(
        mainAxisSize: MainAxisSize.max,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: children,
      ),
    ).marginTop(topGap);
  }

  _buildBtns({required bool remainGold}) {
    final type = vc.currentVideo.reasonType ?? VideoReasonTypeValueEnum.VIP;
    final isPay = type == VideoReasonTypeValueEnum.NeedPay;
    const leftTxt = '邀请好友';
    final righgTxt = isPay ? '金币购买' : '开通会员';
    final goldTxt = remainGold ? '观影券观看' : '';
    List<Widget> children = List<Widget>.of([]);
    if (remainGold) {
      ///观影劵观看
      final goldBtn = EasyButton(
        goldTxt,
        textStyle:
            kTextStyle(COLOR.black, fontsize: 15.w, weight: FontWeight.w600),
        backgroundColor: COLOR.playerThemColor,
        height: 30.w,
        width: 125.w,
        borderRadius: BorderRadius.circular(15.w),
        onTap: _buyVideoWithGold,
      );
      children.add(goldBtn);
    } else {
      final leftBtn = EasyButton(
        leftTxt,
        textStyle:
            kTextStyle(COLOR.black, fontsize: 15.w, weight: FontWeight.w600),
        backgroundColor: COLOR.playerThemColor,
        height: 30.w,
        width: 125.w,
        borderRadius: BorderRadius.circular(15.w),
        onTap: _jump2Share,
      );
      children.add(leftBtn);
      final gap = SizedBox(width: 15.w);
      children.add(gap);
      final rightBtn = EasyButton(
        righgTxt,
        textStyle:
            kTextStyle(COLOR.black, fontsize: 15.w, weight: FontWeight.w600),
        backgroundColor: COLOR.playerThemColor,
        height: 30.w,
        width: 125.w,
        borderRadius: BorderRadius.circular(15.w),
        onTap: _buyAction,
      );
      children.add(rightBtn);
    }
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: children,
    );
  }

  @override
  Widget build(Object context) {
    final _ = vc;
    final type = _.currentVideo.reasonType ?? VideoReasonTypeValueEnum.VIP;
    final isPay = type == VideoReasonTypeValueEnum.NeedPay;
    const title = '试看内容结束';
    final goldWatchNum = Get.find<UserService>().user.goldWatchNum ?? 0;
    final remainGold = goldWatchNum > 0;
    final txt = remainGold
        ? '奴家衣服脱下一半啦，您有 $goldWatchNum张观影券未使用'
        : isPay
            ? '奴家衣服脱下一半啦，${_.currentVideo.price}金币观看完整版'
            : '奴家衣服脱下一半啦，开通会员无限畅看';
    final bottomTxt = remainGold
        ? ''
        : isPay
            ? '分享好友有机会赚取现金红包哦'
            : '分享成功可以免费获得1天会员哦';
    return Visibility(
      visible: _.currentVideo.canWatch == false && _.showPermissionUI,
      child: Positioned.fill(
        child: Container(
          width: double.infinity,
          height: double.infinity,
          color: COLOR.black.withOpacity(0.7),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              _buildTop(remainGold: remainGold),
              SizedBox(height: 5.w),
              Text(title, style: kTextStyle(COLOR.white, fontsize: 18.w)),
              SizedBox(height: 5.w),
              Text(txt, style: kTextStyle(COLOR.white, fontsize: 14.w)),
              SizedBox(height: 10.w),
              _buildBtns(remainGold: remainGold),
              SizedBox(height: 10.w),
              Text(bottomTxt,
                  style: kTextStyle(COLOR.hexColor("#ff813e"), fontsize: 14.w))
            ],
          ).marginHorizontal(15.w),
        ),
      ),
    );
  }
}
