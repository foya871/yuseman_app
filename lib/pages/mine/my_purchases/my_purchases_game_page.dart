import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:yuseman_app/model/game/adult_game_model.dart';
import 'package:yuseman_app/components/adult_game_cell/view.dart';
import 'package:yuseman_app/components/base_refresh/base_refresh_widget.dart';
import 'package:yuseman_app/components/no_more/no_data.dart';
import 'package:yuseman_app/components/no_more/no_more.dart';

import 'my_purchases_game_page_controller.dart';

class MyPurchasesGamePage extends GetView<MyPurchasesGamePageController> {
  const MyPurchasesGamePage({
    super.key,
  });
  @override
  Widget build(BuildContext context) {
    return BaseRefreshWidget(
      controller,
      child: PagedListView<int, AdultGameModel>(
          pagingController: controller.pagingController,
          padding: EdgeInsets.all(15.w),
          builderDelegate: PagedChildBuilderDelegate<AdultGameModel>(
              firstPageProgressIndicatorBuilder: (context) =>
                  const SizedBox.shrink(),
              newPageProgressIndicatorBuilder: (context) =>
                  const SizedBox.shrink(),
              noMoreItemsIndicatorBuilder: (context) => const NoMore(),
              noItemsFoundIndicatorBuilder: (context) =>
                  const NoData().paddingZero,
              itemBuilder: (context, value, index) {
                return AdultGameCell(model: value);
              })),
    );
  }
}
