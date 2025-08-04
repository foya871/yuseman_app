import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:yuseman_app/model/mine/activity_center_model.dart';
import 'package:yuseman_app/pages/mine/official_events/official_events_page_controller.dart';
import 'package:yuseman_app/components/base_refresh/base_refresh_widget.dart';
import 'package:yuseman_app/components/image_view.dart';
import 'package:yuseman_app/components/keep_alive_wrapper.dart';
import 'package:yuseman_app/components/no_more/no_data.dart';
import 'package:yuseman_app/components/no_more/no_more.dart';
import 'package:yuseman_app/utils/extension.dart';
import 'package:yuseman_app/generate/app_image_path.dart';

import 'package:yuseman_app/components/text_view.dart';
import 'package:yuseman_app/utils/ad_jump.dart';
import 'package:yuseman_app/utils/utils.dart';

class OfficialEventsListPage extends GetView<OfficialEventsPageController> {
  final int tabIndex;

  const OfficialEventsListPage({super.key, required this.tabIndex});

  @override
  Widget build(BuildContext context) {
    controller.initTabIndex(tabIndex);
    return KeepAliveWrapper(
      child: BaseRefreshWidget(
        controller,
        child: PagedListView<int, ActivityCenterModel>(
          addAutomaticKeepAlives: true,
          pagingController: controller.pagingControllers[tabIndex]!,
          builderDelegate: PagedChildBuilderDelegate<ActivityCenterModel>(
            firstPageProgressIndicatorBuilder: (context) =>
                const SizedBox.shrink(),
            newPageProgressIndicatorBuilder: (context) =>
                const SizedBox.shrink(),
            noMoreItemsIndicatorBuilder: (context) => const NoMore(),
            noItemsFoundIndicatorBuilder: (context) => const NoData(),
            itemBuilder: (context, item, index) => _activityItemView(item),
          ),
        ),
      ),
    );
  }

  _activityItemView(ActivityCenterModel data) {
    return Container(
      margin: EdgeInsets.only(top: 15.w, left: 15.w, right: 15.w),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              ImageView(
                data.coverPicture ?? "",
                width: double.infinity,
                height: 200.w,
                borderRadius: BorderRadius.circular(10.w),
              ),
              Positioned(
                  right: 0.w,
                  child: Image.asset(
                      data.activityStatus == 1
                          ? AppImagePath.img_activitying_start
                          : data.activityStatus == 2
                              ? AppImagePath.img_activitying_progress
                              : AppImagePath.img_activitying_close,
                      width: 46.w,
                      height: 20.w)),
            ],
          ),
          SizedBox(height: 5.w),
          TextView(
            data.actTitle ?? "",
            textColor: Colors.black,
            textSize: 15.w,
            fontWeight: FontWeight.w600,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          SizedBox(height: 5.w),
          TextView(
            "活动时间：${Utils.dateFmt(data.actStartAt ?? '', const [
                  'yyyy',
                  '年',
                  'mm',
                  '月',
                  'dd',
                  '日'
                ])}—${Utils.dateFmt(data.actEndAt ?? '', const [
                  'yyyy',
                  '年',
                  'mm',
                  '月',
                  'dd',
                  '日'
                ])}",
            textColor: Colors.black,
            textSize: 15.w,
            fontWeight: FontWeight.w500,
          ),
        ],
      ),
    ).onTap(() {
      if (data.actUrl == null || data.actUrl!.isEmpty) return;
      if (data.jumpType == 1) {
        jumpInternalAddress(data.actUrl!);
      } else {
        jumpExternalAddress(data.actUrl!, null);
      }
    });
  }
}
