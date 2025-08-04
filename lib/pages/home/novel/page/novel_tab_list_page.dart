import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:yuseman_app/model/novel/novel_model.dart';
import 'package:yuseman_app/pages/home/novel/page/novel_item_view.dart';
import 'package:yuseman_app/theme/color.dart';
import 'package:yuseman_app/components/base_refresh/base_refresh_widget.dart';
import 'package:yuseman_app/components/no_more/no_data.dart';
import 'package:yuseman_app/components/no_more/no_more.dart';

import '../controller/novel_tab_list_page_controller.dart';

class NovelTabListPage extends GetView<NovelTabListPageController> {
  final int categoriesIndex;
  final int filterIndex;

  const NovelTabListPage(
      {super.key, required this.categoriesIndex, required this.filterIndex});

  @override
  Widget build(BuildContext context) {
    controller.initializePagingControllers(categoriesIndex, filterIndex);
    final pagingController =
        controller.pagingControllers[controller.currentCategoriesIndex]
            ?[controller.currentFilterIndex];

    if (pagingController == null) {
      // 如果 pagingController 为空，返回一个加载中的视图或错误提示
      return const Center(child: CircularProgressIndicator());
    }

    return BaseRefreshWidget(
      controller,
      child: Container(
        decoration: BoxDecoration(
          color: COLOR.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(15.w),
            topRight: Radius.circular(15.w),
          ),
        ),
        padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 15.w),
        child: PagedGridView<int, NovelModel>(
          showNewPageProgressIndicatorAsGridChild: false,
          showNewPageErrorIndicatorAsGridChild: false,
          showNoMoreItemsIndicatorAsGridChild: false,
          pagingController: pagingController,
          builderDelegate: PagedChildBuilderDelegate<NovelModel>(
            firstPageProgressIndicatorBuilder: (context) =>
                const SizedBox.shrink(),
            newPageProgressIndicatorBuilder: (context) =>
                const SizedBox.shrink(),
            noMoreItemsIndicatorBuilder: (context) => const NoMore(),
            noItemsFoundIndicatorBuilder: (context) => const NoData(),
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
      ),
    );
  }
}
