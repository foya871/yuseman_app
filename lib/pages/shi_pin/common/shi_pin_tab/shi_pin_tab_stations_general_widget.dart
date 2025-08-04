import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:yuseman_app/assets/styles.dart';
import 'package:yuseman_app/components/base_refresh/base_refresh_simple_widget.dart';
import 'package:yuseman_app/components/no_more/no_data_sliver_list.dart';
import 'package:yuseman_app/components/short_widget/station/station_base_cell.dart';
import 'package:yuseman_app/utils/extension.dart';
import 'package:yuseman_app/theme/color.dart';
import 'shi_pin_tab_base_widget.dart';
import 'shi_pin_tab_stations_general_controller.dart';

class ShiPinTabStationsGeneralWidget extends ShiPinTabBaseWidget {
  const ShiPinTabStationsGeneralWidget(
      {super.key, required super.controllerTag});

  Widget _buildSliverStations(ShiPinTabStationsGeneralController _) {
    return Obx(() {
      return NoDataSliverList.separated(
        itemCount: _.data.length,
        itemBuilder: (ctx, i) => StationBaseCell(
          _.data[i],
          padding: EdgeInsets.symmetric(horizontal: 15.w),
        ),
        separatorBuilder: (ctx, i) => SizedBox(height: 15.w),
        noData: _.dataInited,
      );
    });
  }

  Widget _buildWhiteArea(
      ShiPinTabStationsGeneralController _, ScrollPhysics physics) {
    return Container(
      decoration: BoxDecoration(
        color: COLOR.white,
        borderRadius: Styles.borderRadius.top(14.5.w),
      ),
      padding: EdgeInsets.only(top: 14.5.w),
      child: CustomScrollView(
        physics: physics,
        slivers: [
          _buildSliverStations(_),
          Container(color: COLOR.white, height: 45.w).sliver,
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final _ = Get.find<ShiPinTabStationsGeneralController>(tag: controllerTag);
    return Scaffold(
        body: BaseRefreshSimpleWidget.builder(
      _,
      childBuilder: (context, physics) => _buildWhiteArea(_, physics),
    ));
  }
}
