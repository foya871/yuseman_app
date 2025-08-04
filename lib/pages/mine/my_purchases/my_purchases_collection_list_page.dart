import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:yuseman_app/model/video_base_model.dart';
import 'package:yuseman_app/routes/routes.dart';
import 'package:yuseman_app/theme/color.dart';
import 'package:yuseman_app/components/aspect_video_view.dart';
import 'package:yuseman_app/components/image_view.dart';
import 'package:yuseman_app/components/no_more/no_data.dart';
import 'package:yuseman_app/components/no_more/no_data_masonry_grid_view.dart';
import 'package:yuseman_app/components/no_more/no_more.dart';
import 'package:yuseman_app/utils/extension.dart';
import 'package:yuseman_app/generate/app_image_path.dart';

import 'package:yuseman_app/components/base_refresh/base_refresh_widget.dart';
import 'my_purchases_collection_list_page_controller.dart';

class MyPurchasesCollectionListPage
    extends GetView<MyPurchasesCollectionPageController> {
  final int tabIndex;
  final int filterIndex;

  const MyPurchasesCollectionListPage(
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
    return tabIndex == 0
        ? _buildShortVideo(pagingController)
        : tabIndex == 1
            ? _buildLongVideo(pagingController)
            : _buildAnimeView(pagingController);
  }

  _buildShortVideo(PagingController<int, VideoBaseModel> pagingController) {
    return BaseRefreshWidget(
      controller,
      child: PagedGridView<int, VideoBaseModel>(
        padding: EdgeInsets.symmetric(horizontal: 15.w),
        shrinkWrap: true,
        showNewPageProgressIndicatorAsGridChild: false,
        showNewPageErrorIndicatorAsGridChild: false,
        showNoMoreItemsIndicatorAsGridChild: false,
        pagingController: pagingController,
        builderDelegate: PagedChildBuilderDelegate<VideoBaseModel>(
          firstPageProgressIndicatorBuilder: (context) =>
              const SizedBox.shrink(),
          newPageProgressIndicatorBuilder: (context) => const SizedBox.shrink(),
          noMoreItemsIndicatorBuilder: (context) => const NoMore(),
          noItemsFoundIndicatorBuilder: (context) =>
              const NoData().paddingTop(88),
          itemBuilder: (context, value, index) {
            return GestureDetector(
              onTap: () {
                if (value.videoId != null && value.videoId != 0) {
                  Get.toPlayVideo(videoId: value.videoId!);
                }
              },
              behavior: HitTestBehavior.opaque,
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    width: 167.w,
                    height: 233.w,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10.w)),
                    child: ImageView(
                      value.vCover,
                      width: 167.w,
                      height: 233.w,
                      borderRadius: BorderRadius.circular(5.w),
                    ),
                  ),
                  Positioned(
                      top: -10.w,
                      left: 8.5.w,
                      child: ImageView(
                        AppImagePath.mine_records_top_150,
                        width: 150.w,
                        height: 10.w,
                      )),
                  Positioned(
                      bottom: 0,
                      child: Container(
                        width: 167.w,
                        padding: EdgeInsets.only(
                            top: 5.w, right: 5.w, left: 5.w, bottom: 8.w),
                        decoration: BoxDecoration(
                            color: COLOR.black.withOpacity(0.7),
                            borderRadius: BorderRadius.only(
                                bottomLeft: Radius.circular(10.w),
                                bottomRight: Radius.circular(10.w))),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "${value.title}",
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style:
                                  TextStyle(fontSize: 13.w, color: COLOR.white),
                            ),
                            Row(
                              children: [
                                ImageView(
                                  AppImagePath.mine_purchases_collection_bofang,
                                  width: 13.w,
                                  height: 13.w,
                                ),
                                Text(
                                  "${value.fakeWatchNum}",
                                  style: TextStyle(
                                      fontSize: 12.w, color: COLOR.white),
                                ).marginOnly(left: 5.w)
                              ],
                            ).marginOnly(top: 8.w)
                          ],
                        ),
                      ))
                ],
              ),
            ).marginOnly(top: 10.w);
          },
        ),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 12.w,
            crossAxisSpacing: 12.w,
            childAspectRatio: 167.w / 233.w),
      ),
    );
  }

  _buildLongVideo(PagingController<int, VideoBaseModel> pagingController) {
    return BaseRefreshWidget(
      controller,
      refreshOnStart: true,
      child: PagedListView<int, VideoBaseModel>(
        padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 10.w),
        shrinkWrap: true,
        pagingController: pagingController,
        builderDelegate: PagedChildBuilderDelegate<VideoBaseModel>(
          firstPageProgressIndicatorBuilder: (context) =>
              const SizedBox.shrink(),
          newPageProgressIndicatorBuilder: (context) => const SizedBox.shrink(),
          noMoreItemsIndicatorBuilder: (context) => const NoMore(),
          noItemsFoundIndicatorBuilder: (context) =>
              const NoData().paddingTop(88),
          itemBuilder: (context, value, index) {
            return GestureDetector(
              onTap: () {
                if (value.videoId != null && value.videoId != 0) {
                  Get.toPlayVideo(videoId: value.videoId!);
                }
              },
              behavior: HitTestBehavior.opaque,
              child: Row(
                children: [
                  Stack(
                    clipBehavior: Clip.none,
                    children: [
                      ImageView(
                        value.vCover,
                        width: 168.w,
                        height: 95.w,
                        borderRadius: BorderRadius.circular(5.w),
                      ),
                      Positioned(
                          top: -10.w,
                          left: 9.w,
                          child: ImageView(
                            AppImagePath.mine_records_top_150,
                            width: 150.w,
                            height: 10.w,
                          )),
                      Positioned(
                          bottom: 0,
                          child: Container(
                            width: 168.w,
                            padding: EdgeInsets.only(
                                top: 5.w, right: 5.w, left: 5.w, bottom: 5.w),
                            decoration: BoxDecoration(
                                color: COLOR.black.withOpacity(0.7),
                                borderRadius: BorderRadius.only(
                                    bottomLeft: Radius.circular(10.w),
                                    bottomRight: Radius.circular(10.w))),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    ImageView(
                                      AppImagePath
                                          .mine_purchases_collection_bofang,
                                      width: 13.w,
                                      height: 13.w,
                                    ),
                                    Text(
                                      "${value.fakeWatchNum}",
                                      style: TextStyle(
                                          fontSize: 12.w, color: COLOR.white),
                                    ).marginOnly(left: 5.w)
                                  ],
                                )
                              ],
                            ),
                          ))
                    ],
                  ),
                  Expanded(
                    child: Text(
                      "${value.title}",
                      softWrap: true,
                      maxLines: 2,
                      style: TextStyle(fontSize: 13.w, color: COLOR.black),
                    ).marginOnly(left: 10.w),
                  )
                ],
              ).marginOnly(top: 25.w),
            );
          },
        ),
      ),
    );
  }

  _buildAnimeView(PagingController<int, VideoBaseModel> pagingController) {
    return BaseRefreshWidget(controller, enableLoad: true,
        child: GetBuilder<MyPurchasesCollectionPageController>(
      builder: (_) {
        return Container(
          width: double.infinity,
          height: double.infinity,
          clipBehavior: Clip.hardEdge,
          margin: EdgeInsets.only(top: 15.w),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(15.w),
              topRight: Radius.circular(15.w),
            ),
          ),
          child: NoDataMasonryGridView.builder(
            mainAxisSpacing: 15.w,
            crossAxisSpacing: 10.w,
            gridDelegate: const SliverSimpleGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
            ),
            paddingTop: 88,
            itemBuilder: (context, index) {
              final item = pagingController.itemList![index];
              return AspectVideoView(
                aspectRatio: item.height == 0 || item.width == 0
                    ? 168 / 95
                    : item.width! / item.height!,
                item: item,
              ).onOpaqueTap(() {
                if (item.videoId != null && item.videoId != 0) {
                  Get.toPlayVideo(videoId: item.videoId!);
                }
              });
            },
            itemCount: pagingController.itemList == null
                ? 0
                : pagingController.itemList!.length,
          ).marginHorizontal(15.w),
        );
      },
    ));
  }
}
