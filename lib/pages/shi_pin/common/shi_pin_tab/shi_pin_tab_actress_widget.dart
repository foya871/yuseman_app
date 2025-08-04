import 'package:collection/collection.dart';
import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:yuseman_app/assets/styles.dart';
import 'package:yuseman_app/components/short_widget/actress/actress_video_cell.dart';
import 'package:yuseman_app/utils/extension.dart';
import 'package:yuseman_app/theme/color.dart';
import '../base/shi_pin_actress_portrait_row.dart';
import 'shi_pin_tab_actress_controller.dart';
import 'shi_pin_tab_base_widget.dart';

class ShiPinTabActressWidget extends ShiPinTabBaseWidget {
  const ShiPinTabActressWidget({super.key, required super.controllerTag});

  Widget _buildSliverActressVideos(ShiPinTabActressController _) {
    return Obx(() {
      final data = _.actressVideos.data;
      return SliverList.separated(
        itemCount: data.length,
        itemBuilder: (ctx, i) => ActressVideoCell(
          data[i],
          profileAndHeadPadding: EdgeInsets.only(right: 15.w),
        ),
        separatorBuilder: (ctx, i) => SizedBox(height: 15.w),
      );
    });
  }

  Widget _buildActressTitle(ShiPinTabActressController _) {
    return Obx(
      () => _.actressList.dataInited
          ? Text(
              '全部女优',
              style: TextStyle(
                color: COLOR.black,
                fontSize: 15.w,
                fontWeight: FontWeight.bold,
              ),
            )
          : const SizedBox.shrink(),
    );
  }

  Widget _buildSliverActressList(ShiPinTabActressController _) {
    return Obx(() {
      final data = _.actressList.data.slices(4).toList();
      return SliverList.separated(
        itemCount: data.length,
        itemBuilder: (ctx, i) => ShiPinActressPortraitRow(data[i]),
        separatorBuilder: (ctx, i) => SizedBox(height: 10.w),
      );
    });
  }

  Widget _buildBody(ShiPinTabActressController _, ScrollPhysics physics) {
    return CustomScrollView(
      physics: physics,
      slivers: [
        _buildSliverActressVideos(_),
        SizedBox(height: 15.w).sliver,
        _buildActressTitle(_).sliver,
        SizedBox(height: 5.w).sliver,
        _buildSliverActressList(_),
        Container(color: COLOR.white, height: 45.w).sliver,
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final _ = Get.find<ShiPinTabActressController>(tag: controllerTag);
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          borderRadius: Styles.borderRadius.top(14.5.w),
          color: COLOR.white,
        ),
        padding: EdgeInsets.only(top: 14.5.w, left: 15.w),
        child: EasyRefresh.builder(
          onRefresh: _.onRefresh,
          onLoad: _.onLoad,
          refreshOnStart: true,
          childBuilder: (context, physics) => _buildBody(_, physics),
        ),
      ),
    );
  }
}
