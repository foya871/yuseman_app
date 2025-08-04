import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:yuseman_app/theme/color.dart';
import 'package:yuseman_app/components/base_refresh/base_refresh_widget.dart';
import 'package:yuseman_app/components/text_view.dart';

import 'package:yuseman_app/components/no_more/no_data.dart';
import 'package:yuseman_app/components/no_more/no_more.dart';
import 'package:yuseman_app/model/novel/novel_model.dart';
import '../controller/novel_tag_page_controller.dart';
import 'novel_item_view.dart';

class NovelTagPage extends GetView<NovelTagPageController> {
  const NovelTagPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR.white,
      appBar: AppBar(
        backgroundColor: COLOR.white,
        title: Obx(() => TextView(controller.tagName.value)),
      ),
      body: _buildBodyView(),
    );
  }

  _buildBodyView() {
    return BaseRefreshWidget(
      controller,
      child: PagedGridView<int, NovelModel>(
        padding:
            EdgeInsets.only(left: 15.w, right: 15.w, top: 10.w, bottom: 70.w),
        showNewPageProgressIndicatorAsGridChild: false,
        showNewPageErrorIndicatorAsGridChild: false,
        showNoMoreItemsIndicatorAsGridChild: false,
        pagingController: controller.pagingController,
        builderDelegate: PagedChildBuilderDelegate<NovelModel>(
          firstPageProgressIndicatorBuilder: (context) =>
              const SizedBox.shrink(),
          newPageProgressIndicatorBuilder: (context) => const SizedBox.shrink(),
          noMoreItemsIndicatorBuilder: (context) => const NoMore(),
          noItemsFoundIndicatorBuilder: (context) => const NoData(),
          itemBuilder: (context, value, index) {
            return NovelItemView(
              model: value,
              chapterNumber: controller.pagingController.itemList?.length ?? 0,
            );
          },
        ),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          mainAxisSpacing: 9.w,
          crossAxisSpacing: 14.w,
          childAspectRatio: 109.w / 179.w,
        ),
      ),
    );
  }
}
