import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:yuseman_app/model/engagement/engagement_model.dart';
import 'package:yuseman_app/pages/engagement/views/engagement_cell.dart';
import 'package:yuseman_app/pages/mine/my_favorites/my_favorites_yuepao_page_controller.dart';
import 'package:yuseman_app/components/base_refresh/base_refresh_widget.dart';
import 'package:yuseman_app/components/no_more/no_data.dart';
import 'package:yuseman_app/components/no_more/no_more.dart';

class MyFavoritesYuePaoPage extends GetView<MyFavoritesYuePaoPageController> {
  final int tabIndex;
  final int filterIndex;

  const MyFavoritesYuePaoPage(
      {super.key, required this.tabIndex, required this.filterIndex});
  @override
  Widget build(BuildContext context) {
    return BaseRefreshWidget(
      controller,
      child: PagedListView<int, EngagementModel>(
          pagingController: controller.pagingController,
          padding: EdgeInsets.all(15.w),
          builderDelegate: PagedChildBuilderDelegate<EngagementModel>(
              firstPageProgressIndicatorBuilder: (context) =>
                  const SizedBox.shrink(),
              newPageProgressIndicatorBuilder: (context) =>
                  const SizedBox.shrink(),
              noMoreItemsIndicatorBuilder: (context) => const NoMore(),
              noItemsFoundIndicatorBuilder: (context) => const NoData(),
              itemBuilder: (context, value, index) {
                return EngagementCell(
                  data: value,
                );
              })),
    );
  }
}
