import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:yuseman_app/model/novel/novel_model.dart';
import 'package:yuseman_app/pages/home/novel/controller/novel_recommend_page_controller.dart';
import 'package:yuseman_app/theme/color.dart';
import 'package:yuseman_app/components/no_more/no_data.dart';
import 'package:yuseman_app/components/no_more/no_more.dart';

import 'novel_item_view.dart';

class NovelRecommendPage extends StatefulWidget {
  final int fictionId;
  final Function(int)? onTapItem;

  const NovelRecommendPage({
    super.key,
    required this.fictionId,
    this.onTapItem,
  });

  @override
  State<NovelRecommendPage> createState() => _NovelRecommendPageState();
}

class _NovelRecommendPageState extends State<NovelRecommendPage> {
  final controller = Get.find<NovelRecommendPageController>();

  @override
  void initState() {
    controller.initData(widget.fictionId);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR.white,
      body: _buildBodyView(),
    );
  }

  _buildBodyView() {
    return PagedGridView<int, NovelModel>(
      padding:
          EdgeInsets.only(left: 15.w, right: 15.w, top: 10.w, bottom: 70.w),
      showNewPageProgressIndicatorAsGridChild: false,
      showNewPageErrorIndicatorAsGridChild: false,
      showNoMoreItemsIndicatorAsGridChild: false,
      pagingController: controller.pagingController,
      builderDelegate: PagedChildBuilderDelegate<NovelModel>(
        firstPageProgressIndicatorBuilder: (context) => const SizedBox.shrink(),
        newPageProgressIndicatorBuilder: (context) => const SizedBox.shrink(),
        noMoreItemsIndicatorBuilder: (context) => const NoMore(),
        noItemsFoundIndicatorBuilder: (context) => const NoData(),
        itemBuilder: (context, value, index) {
          return NovelItemView(
            model: value,
            chapterNumber: controller.pagingController.itemList?.length ?? 0,
            onTap: widget.onTapItem,
          );
        },
      ),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        mainAxisSpacing: 9.w,
        crossAxisSpacing: 14.w,
        childAspectRatio: 109.w / 179.w,
      ),
    );
  }
}
