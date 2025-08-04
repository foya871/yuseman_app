/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-10-15 17:33:23
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2024-11-06 20:49:51
 * @FilePath: /51yuseman_app/lib/common/components/ad_banner/insert_ad.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yuseman_app/theme/color.dart';

import '../../utils/ad_jump.dart';
import '../../utils/ad_utils.dart';
import '../../utils/extension.dart';
import '../../utils/initAdvertisementInfo.dart';
import '../image_view.dart';

class InsertAd extends StatelessWidget {
  final String adress;
  final double? height;
  final double? width;

  final bool? hasTitle;
  InsertAd({
    super.key,
    required this.adress,
    double? width,
    double? height,
    this.hasTitle = false,
  })  : height = height ?? 128.w,
        width = width ?? 400.w;

  InsertAd.fromPlaceholder(
    InsertAdPlaceHolderModel placeholder, {
    super.key,
    this.width = double.infinity,
    required this.height,
    this.hasTitle = false,
  }) : adress = placeholder.place;

  @override
  Widget build(BuildContext context) {
    final ad = initWeightAdvertisementInfo(adress);
    if (ad == null) return const SizedBox.shrink();
    return Stack(
      children: [
        Container(
            color: Colors.white,
            width: width,
            child: Column(
              children: [
                SizedBox(
                  width: width,
                  height: height,
                  child: ImageView(
                    ad.adImage ?? '',
                    fit: BoxFit.fill,
                    clipWidth: 1,
                  ),
                ),
                Padding(
                    padding: EdgeInsets.only(top: hasTitle == true ? 9.w : 0)),
                hasTitle == true
                    ? Container(
                        width: width!.w,
                        padding: EdgeInsets.only(bottom: 9.w),
                        margin: EdgeInsets.symmetric(horizontal: 16.w),
                        child: Text(
                          maxLines: 2,
                          '${ad.adName}',
                          style: TextStyle(
                              color: COLOR.hexColor('#333333'), fontSize: 15.w),
                        ),
                      )
                    : const SizedBox.shrink(),
              ],
            )),
      ],
    ).onOpaqueTap(() {
      kAdjump(ad, ad.adId);
    });
  }
}
