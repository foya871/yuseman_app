import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:yuseman_app/model/community/community_model.dart';
import 'package:yuseman_app/pages/mine/my_posts/my_dynamic_page_controller.dart';
import 'package:yuseman_app/components/base_refresh/base_refresh_widget.dart';
import 'package:yuseman_app/components/no_more/no_data.dart';
import 'package:yuseman_app/components/no_more/no_more.dart';

import '../../community/views/community_cell.dart';

class MyDynamicListPage extends GetView<MyDynamicPageController> {
  final int tabIndex;
  final int filterIndex;

  const MyDynamicListPage(
      {super.key, required this.tabIndex, required this.filterIndex});

  @override
  Widget build(BuildContext context) {
    controller.initializePagingControllers(tabIndex, filterIndex);
    final pagingController =
        controller.pagingControllers[tabIndex]?[filterIndex];

    if (pagingController == null) {
      // 如果 pagingController 为空，返回一个加载中的视图或错误提示
      return const Center(child: CircularProgressIndicator());
    }

    return BaseRefreshWidget(
      controller,
      child: PagedListView<int, CommunityModel>(
        padding: EdgeInsets.symmetric(vertical: 15.w),
        pagingController: pagingController,
        builderDelegate: PagedChildBuilderDelegate<CommunityModel>(
          firstPageProgressIndicatorBuilder: (context) =>
              const SizedBox.shrink(),
          newPageProgressIndicatorBuilder: (context) => const SizedBox.shrink(),
          noMoreItemsIndicatorBuilder: (context) => const NoMore(),
          noItemsFoundIndicatorBuilder: (context) => const NoData(),
          itemBuilder: (context, value, index) {
            return CommunityCell(data: value);
          },
        ),
      ),
    );
  }
}
