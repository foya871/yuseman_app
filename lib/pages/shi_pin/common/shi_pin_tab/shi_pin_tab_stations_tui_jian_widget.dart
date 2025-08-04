import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:yuseman_app/assets/styles.dart';
import 'package:yuseman_app/components/ad_banner/ad_banner.dart';
import 'package:yuseman_app/components/base_refresh/base_refresh_simple_widget.dart';
import 'package:yuseman_app/components/no_more/no_data_sliver_list.dart';
import 'package:yuseman_app/components/short_widget/station/station_base_cell.dart';
import 'package:yuseman_app/utils/enum.dart';
import 'package:yuseman_app/utils/extension.dart';
import 'package:yuseman_app/theme/color.dart';
import 'package:yuseman_app/pages/home/anime/common/base/anime_entry_cell.dart';
import '../base/shi_pin_entry_cell.dart';
import 'shi_pin_tab_base_widget.dart';
import 'shi_pin_tab_stations_tui_jian_controller.dart';

class ShiPinTabStationsTuiJianWidget extends ShiPinTabBaseWidget {
  const ShiPinTabStationsTuiJianWidget(
      {super.key, required super.controllerTag});

  Widget _buildEntry(ShiPinTabStationsTuiJianController _) {
    return Container(
      padding: EdgeInsets.only(
        top: 20.w,
        left: 31.5.w,
        right: 31.5.w,
        bottom: 15.w,
      ),
      child:
          _.classify.isAnime ? const AnimeEntryCell() : const ShiPinEntryCell(),
    );
  }

  Widget _buildSliverStations(ShiPinTabStationsTuiJianController _) {
    return Obx(
      () => NoDataSliverList.separated(
        itemCount: _.data.length,
        itemBuilder: (ctx, i) => StationBaseCell(
          _.data[i],
          padding: EdgeInsets.symmetric(horizontal: 15.w),
        ),
        separatorBuilder: (ctx, i) => SizedBox(height: 15.w),
        noData: _.dataInited,
      ),
    );
  }

  Widget _buildBody(
      ShiPinTabStationsTuiJianController _, ScrollPhysics physics) {
    return CustomScrollView(
      physics: physics,
      slivers: [
        const AdBanner(adress: AdPlaceNameEnum.INDEXBANNER)
            .baseMarginHorizontal
            .sliver,
        SizedBox(height: 10.w).sliver,
        DecoratedSliver(
          decoration: BoxDecoration(
            borderRadius: Styles.borderRadius.top(14.5.w),
            color: COLOR.white,
          ),
          sliver: _buildEntry(_).sliver,
        ),
        DecoratedSliver(
          decoration: const BoxDecoration(color: COLOR.white),
          sliver: _buildSliverStations(_),
        ),
        Container(color: COLOR.white, height: 45.w).sliver,
        SliverFillRemaining(
          hasScrollBody: false,
          child: Container(color: COLOR.white),
        )
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final _ = Get.find<ShiPinTabStationsTuiJianController>(tag: controllerTag);
    return Scaffold(
      body: Stack(
        children: [
          // 顶部为透明，底部为白色...
          Column(
            children: [
              Expanded(child: Container()),
              Container(color: COLOR.white, height: 300.w)
            ],
          ),
          Positioned.fill(
            child: BaseRefreshSimpleWidget.builder(
              _,
              headerColor: Colors.white,
              childBuilder: (context, physics) => _buildBody(_, physics),
            ),
          )
        ],
      ),
    );
  }
}
