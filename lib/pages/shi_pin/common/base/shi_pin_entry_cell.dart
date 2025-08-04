/*
 * @Author: wangdazhuang
 * @Date: 2024-11-28 09:01:02
 * @LastEditTime: 2025-03-12 20:20:59
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /yuseman_app/lib/app/pages/shi_pin/common/base/shi_pin_entry_cell.dart
 */
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:yuseman_app/assets/styles.dart';
import 'package:yuseman_app/utils/extension.dart';
import 'package:yuseman_app/generate/app_image_path.dart';
import 'package:yuseman_app/routes/routes.dart';

class ShiPinEntryCell extends StatelessWidget {
  const ShiPinEntryCell({super.key});

  Widget _buildOne(String asset, String text, VoidCallback onTap) {
    return Column(
      children: [
        Image.asset(asset, width: 25.w, height: 25.w),
        SizedBox(height: 5.w),
        Text(text, style: TextStyle(fontSize: Styles.fontSize.sm))
      ],
    ).onTap(onTap);
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildOne(
          AppImagePath.shi_pin_entry_short_video,
          '短视频',
          () => Get.toNamed(Routes.douyinmain, parameters: {"type": "1"}),
        ),
        _buildOne(
          AppImagePath.shi_pin_entry_zhuan_ti,
          '专题',
          () => Get.toNamed(Routes.videoChoice),
        ),
        _buildOne(
          AppImagePath.shi_pin_entry_rank,
          '排行',
          () => Get.toRankVideo(),
        ),
        _buildOne(
          AppImagePath.shi_pin_entry_yuepao,
          '约炮',
          () => Get.toNamed(Routes.yuepao),
        ),
        _buildOne(
          AppImagePath.shi_pin_entry_fen_lei,
          '分类',
          () => Get.toNamed(Routes.videoTagList),
        )
      ],
    );
  }
}
