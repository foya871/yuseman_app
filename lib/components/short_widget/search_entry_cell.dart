import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../routes/routes.dart';
import '../../../theme/color.dart';
import '../../../generate/app_image_path.dart';
import '../../assets/styles.dart';
import '../../utils/extension.dart';

class SearchEntryCell extends StatelessWidget {
  const SearchEntryCell({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          width: 332.w,
          height: 36.w,
          decoration: BoxDecoration(
            color: Styles.color.inputBg,
            borderRadius: Styles.borderRadius.xxl,
          ),
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Image.asset(
                  AppImagePath.icons_search,
                  width: 20.w,
                  height: 20.w,
                ),
                Text(
                  '请输入您要搜索的内容',
                  style: TextStyle(
                    color: Styles.color.dustGrayText,
                    fontSize: Styles.fontSize.s,
                  ),
                ).padding(EdgeInsets.only(left: 9.w)),
              ],
            ),
          ),
        ).onTap(() => Get.toNamed(Routes.search)),
        Column(
          children: [
            Image.asset(
              'assets/search/ic_vip.png',
              width: 23.w,
              height: 19.w,
            ),
            Text(
              'VIP',
              style: TextStyle(fontSize: 11.w, color: COLOR.hexColor('#333')),
            )
          ],
        ).onTap(() {
          // Get.toMembershipCenter(tabIndex: 0);
        })
      ],
    );
  }
}
