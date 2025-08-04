import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/pages/forbidden/controllers/forbidden_video_page_controller.dart';
import 'package:yuseman_app/components/ad_banner/ad_banner.dart';
import 'package:yuseman_app/components/base_page/base_loading_widget.dart';
import 'package:yuseman_app/components/no_more/no_data.dart';
import 'package:yuseman_app/components/short_widget/station/station_base_cell.dart';
import 'package:yuseman_app/utils/enum.dart';
import 'package:yuseman_app/utils/extension.dart';

class ForbiddenVideoPage extends StatelessWidget {
  ForbiddenVideoPage({super.key});

  final controller = Get.put(ForbiddenVideoPageController());

  Widget _buildBody() {
    return EasyRefresh(
      onRefresh: () async {
        return controller.onRefresh();
      },
      onLoad: () async {
        return controller.onLoad();
      },
      child: Obx(
        () {
          return controller.shouldShowDialog.value != true
              ? ListView.builder(
                  padding: EdgeInsets.zero,
                  itemCount: controller.videos.isNotEmpty
                      ? controller.videos.length
                      : 1,
                  itemBuilder: (_, index) {
                    if (controller.videos.isNotEmpty) {
                      return StationBaseCell(
                        controller.videos[index],
                        padding: EdgeInsets.symmetric(horizontal: 15.w),
                        isBlack: true,
                      );
                    } else {
                      return const NoData().marginOnly(top: 150.w);
                    }
                  }).marginOnly(top: 15.w)
              : const BaseLoadingWidget();
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return NestedScrollView(
      headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
        return <Widget>[
          const AdBanner(adress: AdPlaceNameEnum.INDEXBANNER)
              .marginOnly(left: 15.w, top: 15.w, right: 15.w)
              .sliver,
        ];
      },
      body: _buildBody(),
    );
  }
}
