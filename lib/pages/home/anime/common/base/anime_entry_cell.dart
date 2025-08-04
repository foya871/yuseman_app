import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/pages/home/classify/home_classify.dart';

import 'package:yuseman_app/assets/styles.dart';
import 'package:yuseman_app/utils/extension.dart';
import 'package:yuseman_app/generate/app_image_path.dart';
import 'package:yuseman_app/routes/routes.dart';

class AnimeEntryCell extends StatelessWidget {
  const AnimeEntryCell({super.key});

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
          '抖涩',
          () => Get.toNamed(Routes.douyinmain, parameters: {"type": "2"}),
        ),
        _buildOne(
          AppImagePath.shi_pin_entry_zhuan_ti,
          '专题',
          () => Get.toNamed(Routes.animeChoice),
        ),
        _buildOne(
          AppImagePath.shi_pin_entry_rank,
          '排行',
          () => Get.toRankAnime(),
        ),
        _buildOne(
          AppImagePath.shi_pin_entry_he_ji,
          '合集',
          () => Get.toNamed(Routes.animeBloggerCollection),
        ),
        _buildOne(AppImagePath.shi_pin_entry_fen_lei, '分类', () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const HomeClassify(type: 1),
            ),
          );
        })
      ],
    );
  }
}
