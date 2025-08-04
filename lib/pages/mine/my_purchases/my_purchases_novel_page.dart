import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:yuseman_app/model/novel/novel_model.dart';
import 'package:yuseman_app/pages/home/novel/page/novel_item_view.dart';
import 'package:yuseman_app/components/base_refresh/base_refresh_widget.dart';
import 'package:yuseman_app/components/no_more/no_data.dart';
import 'package:yuseman_app/components/no_more/no_more.dart';

import 'my_purchases_novel_page_controller.dart';

class MyPurchasesNovelPage extends GetView<MyPurchasesNovelPageController> {
  final int tabIndex;
  final int filterIndex;

  const MyPurchasesNovelPage(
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
      child: PagedGridView<int, NovelModel>(
        padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 10.w),
        shrinkWrap: true,
        showNewPageProgressIndicatorAsGridChild: false,
        showNewPageErrorIndicatorAsGridChild: false,
        showNoMoreItemsIndicatorAsGridChild: false,
        pagingController: pagingController,
        builderDelegate: PagedChildBuilderDelegate<NovelModel>(
          firstPageProgressIndicatorBuilder: (context) =>
              const SizedBox.shrink(),
          newPageProgressIndicatorBuilder: (context) => const SizedBox.shrink(),
          noMoreItemsIndicatorBuilder: (context) => const NoMore(),
          noItemsFoundIndicatorBuilder: (context) =>
              const NoData().paddingOnly(top: 88),
          itemBuilder: (context, value, index) {
            return NovelItemView(
              model: value,
              chapterNumber: pagingController.itemList?.length ?? 0,
            );
          },
        ),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            mainAxisSpacing: 9.w,
            crossAxisSpacing: 14.w,
            childAspectRatio: 109.w / 179.w),
      ),
    );
  }
}
