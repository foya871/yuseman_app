import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:yuseman_app/model/community/community_model.dart';
import 'package:yuseman_app/pages/community/views/community_cell.dart';
// ignore: unused_import
import 'package:yuseman_app/pages/home/wish/wish_item_view.dart';
import 'package:yuseman_app/components/base_refresh/base_refresh_widget.dart';
import 'package:yuseman_app/components/no_more/no_data.dart';
import 'package:yuseman_app/components/no_more/no_more.dart';

import 'my_favorites_posts_page_controller.dart';

class MyFavoritesPostsPage extends GetView<MyFavoritesPostsPageController> {
  const MyFavoritesPostsPage({
    super.key,
  });
  @override
  Widget build(BuildContext context) {
    return BaseRefreshWidget(
      controller,
      child: PagedListView<int, CommunityModel>(
          pagingController: controller.pagingController,
          padding: EdgeInsets.only(top: 15.w, bottom: 15.w),
          builderDelegate: PagedChildBuilderDelegate<CommunityModel>(
              firstPageProgressIndicatorBuilder: (context) =>
                  const SizedBox.shrink(),
              newPageProgressIndicatorBuilder: (context) =>
                  const SizedBox.shrink(),
              noMoreItemsIndicatorBuilder: (context) => const NoMore(),
              noItemsFoundIndicatorBuilder: (context) => const NoData(),
              itemBuilder: (context, value, index) {
                return CommunityCell(data: value);
              })),
    );
  }
}
