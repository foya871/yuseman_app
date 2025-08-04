/*
 * @Author: wangdazhuang
 * @Date: 2024-10-11 09:21:13
 * @LastEditTime: 2024-11-27 09:20:09
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /yuseman_app/lib/app/pages/player/views/av_change_line_pop.dart
 */

import 'package:yuseman_app/components/easy_toast.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/assets/styles.dart';
import 'package:yuseman_app/components/grid_view/heighted_grid_view.dart';
import 'package:yuseman_app/theme/color.dart';
import 'package:yuseman_app/utils/enum.dart';
import 'package:yuseman_app/utils/extension.dart';
import '../../../model/play/cdn_model.dart';

class AvChangeLinePop extends StatelessWidget {
  final List<CdnRsp> items;
  final ValueCallback<CdnRsp>? tap;
  final CdnRsp? current;
  const AvChangeLinePop(
      {super.key, required this.items, this.tap, this.current});

  _buildTitle() {
    return Text(
      '选择播放线路',
      textAlign: TextAlign.center,
      style: kTextStyle(COLOR.hexColor("#333"),
          fontsize: 16.w, weight: FontWeight.w600),
    ).paddingOnly(top: 18.w).sliverBox;
  }

  _buildLine() {
    return Container(
      height: 1.w,
      width: double.infinity,
      color: COLOR.hexColor("#F0F0F0"),
    ).marginOnly(top: 18.w).sliverBox;
  }

  _buildLineList() {
    final itemW = (Get.width - 40.w - 24.w) / 3.0;
    return SliverPadding(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 18.w),
      sliver: HeightedGridView.sliver(
        rowMainAxisAlignment: MainAxisAlignment.start,
        crossAxisCount: 3,
        columnSpacing: 12.w,
        rowSepratorBuilder: (context, index) {
          return SizedBox(height: 12.w);
        },
        itemCount: items.length,
        itemBuilder: (context, index) {
          final item = items[index];
          final isSelected = item.id != null &&
              current != null &&
              current!.id!.isNotEmpty &&
              item.id! == current!.id!;
          return Container(
            width: itemW,
            height: 43.w,
            alignment: Alignment.center,
            decoration: BoxDecoration(
                color: isSelected
                    ? COLOR.hexColor("#D8201D")
                    : COLOR.hexColor("#E5E5E5"),
                borderRadius: BorderRadius.circular(6.w)),
            child: Text(
              item.line!,
              overflow: TextOverflow.ellipsis,
              style: kTextStyle(
                isSelected ? Colors.white : COLOR.hexColor("#333"),
                fontsize: 13.w,
              ),
            ),
          ).onOpaqueTap(() {
            if (isSelected) {
              return;
            }
            if (tap != null) {
              tap!(item);
              EasyToast.show('切换成功!');
              Get.back();
            }
          });
        },
      ),
    );
  }

  _buildx() {
    return Positioned(
      right: 15.w,
      top: 12.w,
      child: Icon(
        Icons.close_outlined,
        size: 24.w,
        color: COLOR.hexColor("#666"),
      ).onTap(() {
        Get.back();
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: Get.width,
      constraints: BoxConstraints(minHeight: 200.w, maxHeight: 300.w),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15.w), color: Colors.white),
      child: Stack(
        children: [
          Positioned.fill(
            child: CustomScrollView(
              slivers: [
                _buildTitle(),
                _buildLine(),
                _buildLineList(),
              ],
            ),
          ),
          _buildx(),
        ],
      ),
    );
  }
}
