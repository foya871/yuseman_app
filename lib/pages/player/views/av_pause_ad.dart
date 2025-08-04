/*
 * @Author: wangdazhuang
 * @Date: 2024-11-07 09:06:25
 * @LastEditTime: 2024-12-04 14:38:44
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /yuseman_app/lib/app/pages/player/views/av_pause_ad.dart
 */
import 'package:yuseman_app/components/image_view.dart';
import 'package:yuseman_app/utils/ad_jump.dart';
import 'package:yuseman_app/utils/extension.dart';
import 'package:flutter/material.dart';
import '../../../generate/app_image_path.dart';
import '../controllers/video_play_controller.dart';

class AvPauseAd extends StatelessWidget {
  final VideoPlayController vc;
  const AvPauseAd({super.key, required this.vc});

  _tapAd() {
    final ad = vc.pauseAd;
    if (ad == null) return;
    kAdjump(ad, ad.adId ?? 0);
  }

  @override
  Widget build(BuildContext context) {
    Size adSize = const Size(250, 143);
    Size xSize = const Size(25, 25);
    Size size = Size(adSize.width + xSize.width + 5, adSize.height);

    return Positioned.fill(
      child: Visibility(
        visible: vc.showPauseAd,
        child: Container(
          width: double.infinity,
          height: double.infinity,
          color: Colors.black.withOpacity(0.2),
          alignment: Alignment.center,
          child: SizedBox(
            width: size.width,
            height: size.height,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: adSize.width,
                  height: adSize.height,
                  child: ImageView(vc.pauseAd?.adImage ?? ''),
                ).onTap(_tapAd),
                Image.asset(
                  AppImagePath.player_cancel_btn,
                  width: xSize.width,
                  height: xSize.height,
                ).onOpaqueTap(() => vc.hidePausedAd())
              ],
            ),
          ),
        ),
      ),
    );
  }
}
