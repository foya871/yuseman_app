import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:yuseman_app/model/comic_cell_model/comic_cell_model.dart';
import 'package:yuseman_app/components/base_refresh/base_refresh_widget.dart';
import 'package:yuseman_app/components/comic_cell/comic_cell.dart';
import 'package:yuseman_app/components/no_more/no_data.dart';
import 'package:yuseman_app/components/no_more/no_more.dart';
import 'my_purchases_comic_page_controller.dart';

class MyPurchasesComicPage extends GetView<MyPurchasesComicPageController> {
  final int tabIndex;
  final int filterIndex;

  const MyPurchasesComicPage(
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

    pagingController.addPageRequestListener(((listener) {}));
    pagingController.addStatusListener((listener) {});
    return BaseRefreshWidget(
      controller,
      child: PagedGridView<int, ComicCellModel>(
        padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 10.w),
        shrinkWrap: true,
        showNewPageProgressIndicatorAsGridChild: false,
        showNewPageErrorIndicatorAsGridChild: false,
        showNoMoreItemsIndicatorAsGridChild: false,
        pagingController: pagingController,
        builderDelegate: PagedChildBuilderDelegate<ComicCellModel>(
          firstPageProgressIndicatorBuilder: (context) =>
              const SizedBox.shrink(),
          newPageProgressIndicatorBuilder: (context) => const SizedBox.shrink(),
          noMoreItemsIndicatorBuilder: (context) => const NoMore(),
          noItemsFoundIndicatorBuilder: (context) =>
              const NoData().paddingOnly(top: 88),
          itemBuilder: (context, value, index) {
            return ComicCell(
              model: value,
            );
          },
        ),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            mainAxisSpacing: 15.w,
            crossAxisSpacing: 9.w,
            childAspectRatio: 109.w / 186.w),
      ),
    );
  }
}
