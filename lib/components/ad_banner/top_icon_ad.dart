/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-11-07 15:53:28
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2024-11-07 16:27:55
 * @FilePath: /51yuseman_app/lib/common/components/ad_banner/top_icon.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */

import 'package:yuseman_app/theme/color.dart';
import 'package:yuseman_app/components/circle_image.dart';

import 'package:yuseman_app/utils/ad_jump.dart';

import 'package:yuseman_app/utils/extension.dart';
import 'package:yuseman_app/utils/initAdvertisementInfo.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TopIconAd extends StatelessWidget {
  final String adress;

  const TopIconAd({
    super.key,
    required this.adress,
  });

  @override
  Widget build(BuildContext context) {
    final ads = initSequenceAdvertisementInfo(adress);

    return ads.isNotEmpty
        ? Wrap(
            spacing: 12.w,
            runSpacing: 12.w,
            children: ads.map((ad) {
              return SizedBox(
                width: 64.w,
                child: Column(
                  children: [
                    CircleImage(
                      url: ad.adImage,
                    ),
                    Text(
                      '${ad.adName}',
                      style: TextStyle(
                          color: COLOR.hexColor('#333'), fontSize: 14.w),
                    ).marginTop(8.w)
                  ],
                ).onOpaqueTap(() {
                  kAdjump(ad, ad.adId);
                }),
              );
            }).toList(),
          )
        : const SizedBox.shrink();
  }
}
