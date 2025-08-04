import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:yuseman_app/pages/engagement/views/engagement_cell.dart';
import 'package:yuseman_app/components/base_refresh/base_refresh_widget.dart';
import 'package:yuseman_app/components/no_more/no_data.dart';
import 'package:yuseman_app/components/no_more/no_more.dart';

import '../../../model/engagement/engagement_model.dart';
import 'my_purchases_yuepao_page_controller.dart';

class MyPurchasesYuePaoPage extends GetView<MyPurchasesYuePaoPageController> {
  final int tabIndex;
  final int filterIndex;

  const MyPurchasesYuePaoPage(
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
