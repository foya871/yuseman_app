/*
 * @Author: wangdazhuang
 * @Date: 2024-11-22 10:27:18
 * @LastEditTime: 2025-03-12 15:55:42
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /yuseman_app/lib/app/pages/player/views/av_guess_like_list.dart
 */
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/pages/player/controllers/video_play_controller.dart';
import 'package:yuseman_app/components/short_widget/cartoon_cell.dart';
import 'package:yuseman_app/components/short_widget/video_base_cell.dart';
import 'package:yuseman_app/utils/extension.dart';

import 'package:yuseman_app/components/grid_view/heighted_grid_view.dart';

class AvGuessLikeList extends StatelessWidget {
  final VideoPlayController vc;
  const AvGuessLikeList({super.key, required this.vc});

  @override
  Widget build(BuildContext context) {
    if (vc.isSoundVideo) {
      return HeightedGridView.sliver(
        crossAxisCount: 3,
        columnSpacing: 10.w,
        itemCount: vc.guessLikeItems.length,
        itemBuilder: (_, index) {
          final item = vc.guessLikeItems[index];
          final itemw = (Get.width - 30.w - 20.w) / 3.0;
          return CartoonCell(
            video: item,
            width: itemw,
            tap: () => vc.fetchVideoDetailById(item.videoId ?? 0),
          );
        },
        rowSepratorBuilder: (context, index) => SizedBox(height: 15.w),
      ).sliverPaddingHorizontal(15.w);
    }
    return HeightedGridView.sliver(
      crossAxisCount: 2,
      columnSpacing: 9.w,
      itemCount: vc.guessLikeItems.length,
      itemBuilder: (_, index) {
        final item = vc.guessLikeItems[index];
        return VideoBaseCell.small(
          item,
          onTap: (id) => vc.fetchVideoDetailById(id),
          videoListGetter: () => vc.guessLikeItems,
        );
      },
      rowSepratorBuilder: (context, index) => SizedBox(height: 15.w),
    ).sliverPaddingHorizontal(15.w);
  }
}
