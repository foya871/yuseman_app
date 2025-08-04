/*
 * @Author: wdz
 * @Date: 2025-06-19 09:27:56
 * @LastEditTime: 2025-06-19 15:04:20
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /yuseman_app/lib/common/components/announcement/version_update_box.dart
 */
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../model/advertisements/app_update.dart';
import '../../../theme/color.dart';
import '../../../generate/app_image_path.dart';
import '../../assets/styles.dart';
import '../../utils/ad_jump.dart';
import '../../utils/context_link.dart';
import '../easy_button.dart';

class VersionUpdateBox extends StatelessWidget {
  final AppUpdateModel model;
  final VoidCallback? dismiss;
  final String? androidApkURL;
  const VersionUpdateBox({
    super.key,
    required this.model,
    this.dismiss,
    this.androidApkURL,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 300.w,
      height: 470.w,
      decoration: const BoxDecoration(
          image: DecorationImage(
              image: AssetImage(AppImagePath.up_bg), fit: BoxFit.fill)),
      padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 20.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          200.verticalSpace,
          Expanded(
            child: SingleChildScrollView(
              child: Text.rich(
                  TextSpan(
                    children: contextLink(
                      " ${model.info}",
                      TextStyle(color: COLOR.playerThemColor, fontSize: 14.w),
                    ),
                  ),
                  style: TextStyle(color: Colors.black, fontSize: 13.w)),
            ),
          ),
          10.w.verticalSpaceFromWidth,
          SizedBox(
            width: 252.w,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                if (model.isForceUpdate == false)
                  EasyButton(
                    '取消',
                    backgroundColor: COLOR.transparent,
                    width: 120.w,
                    height: 37.w,
                    borderColor: COLOR.playerThemColor,
                    borderWidth: 1.0,
                    borderRadius: BorderRadius.circular(18.5.w),
                    textStyle: kTextStyle(COLOR.playerThemColor,
                        fontsize: 15.w, weight: FontWeight.bold),
                    onTap: () => dismiss?.call(),
                  ),
                EasyButton(
                  '立即体验',
                  backgroundColor: COLOR.playerThemColor,
                  width: model.isForceUpdate == false ? 120.w : 252.w,
                  height: 37.w,
                  borderRadius: BorderRadius.circular(18.5.w),
                  textStyle: kTextStyle(Colors.white,
                      fontsize: 15.w, weight: FontWeight.bold),
                  onTap: () {
                    if (androidApkURL != null) {
                      ///
                      jumpExternalAddress(androidApkURL!, null);
                    } else {
                      ///
                      jumpExternalAddress(model.link ?? '', null);
                    }
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
