import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/model/novel/novel_chapter.dart';
import 'package:yuseman_app/theme/color.dart';
import 'package:yuseman_app/components/image_view.dart';
import 'package:yuseman_app/components/text_view.dart';
import 'package:yuseman_app/utils/extension.dart';
import 'package:yuseman_app/generate/app_image_path.dart';

class NovelCatalogDialogView extends StatelessWidget {
  final List<NovelChapter> chapters;
  final int currentChapterIndex;

  final double? height;
  final Function(int)? onTapItem;

  NovelCatalogDialogView({
    super.key,
    required this.chapters,
    required this.currentChapterIndex,
    this.height,
    this.onTapItem,
  });

  var catalogTypeIsList = true.obs;

  @override
  Widget build(BuildContext context) {
    final double height = MediaQuery.of(context).size.height * 3 / 5;
    return Container(
      width: double.infinity,
      height: height ?? height,
      color: COLOR.transparent,
      child: Scaffold(
        backgroundColor: COLOR.transparent,
        appBar: AppBar(
          automaticallyImplyLeading: false,
          backgroundColor: COLOR.transparent,
          shadowColor: COLOR.transparent,
          actions: [
            IconButton(
              onPressed: () {
                Get.back();
              },
              icon: ImageView(
                AppImagePath.home_wish_dialog_close,
                width: 25.w,
                height: 25.w,
              ),
            ),
          ],
        ),
        body: Container(
          padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 20.w),
          decoration: BoxDecoration(
            color: COLOR.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(15.w),
              topRight: Radius.circular(15.w),
            ),
          ),
          child: Column(
            children: [
              Row(
                children: [
                  TextView(
                    "全部章节(${chapters.length})",
                    textColor: COLOR.black,
                    textSize: 18.w,
                    fontWeight: FontWeight.w600,
                  ),
                  SizedBox(width: 5.w),
                  Expanded(
                    child: TextView(
                      "连载中·更新到${chapters.length}话",
                      textColor: COLOR.color_36a5e9,
                      textSize: 15.w,
                      textAlign: TextAlign.left,
                    ),
                  ),
                  Obx(
                    () => Row(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        TextView(
                          catalogTypeIsList.value ? "缩略" : "列表",
                          textColor: COLOR.color_999999,
                          textSize: 12.w,
                        ),
                        SizedBox(width: 5.w),
                        ImageView(
                          catalogTypeIsList.value
                              ? AppImagePath.catalog_type_grid
                              : AppImagePath.catalog_type_list,
                          width: 15.w,
                          height: 15.w,
                        ),
                      ],
                    ).onTap(() {
                      catalogTypeIsList.value = !catalogTypeIsList.value;
                    }),
                  ),
                ],
              ),
              Expanded(
                child: Obx(
                  () => catalogTypeIsList.value
                      ? ListView.builder(
                          itemCount: chapters.length,
                          padding: EdgeInsets.symmetric(vertical: 15.w),
                          itemBuilder: (BuildContext context, int index) {
                            return InkWell(
                              onTap: () => onTapItem?.call(index),
                              child: _buildItemCatalogListView(
                                  chapters[index], index),
                            );
                          },
                        )
                      : GridView.builder(
                          itemCount: chapters.length,
                          padding: EdgeInsets.symmetric(vertical: 15.w),
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 8,
                            mainAxisSpacing: 10.w,
                            crossAxisSpacing: 15.w,
                          ),
                          itemBuilder: (BuildContext context, int index) {
                            return GestureDetector(
                              onTap: () => onTapItem?.call(index),
                              child: _buildItemCatalogGridView(
                                  chapters[index], index),
                            );
                          },
                        ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  _buildItemCatalogListView(NovelChapter chapter, int index) {
    return SizedBox(
      width: double.infinity,
      height: 40.w,
      child: Row(
        children: [
          currentChapterIndex == index
              ? ImageView(
                  AppImagePath.current_chapter,
                  width: 15.w,
                  height: 15.w,
                ).marginOnly(right: 5.w)
              : const SizedBox.shrink(),
          ImageView(
            AppImagePath.chapter_watch_vip,
            width: 15.w,
            height: 15.w,
          ).marginOnly(right: 5.w),
          TextView(
            chapter.chapterTitle ?? "",
            textColor:
                currentChapterIndex == index ? COLOR.color_f57266 : COLOR.black,
            textSize: 15.w,
          ),
          SizedBox(width: 5.w),
          // ImageView(
          //   AppImagePath.chapter_new,
          //   height: 12.w,
          // ).marginOnly(right: 5.w),
        ],
      ),
    );
  }

  _buildItemCatalogGridView(NovelChapter chapter, int index) {
    return SizedBox(
      width: 36.w,
      height: 36.w,
      child: Stack(
        children: [
          Positioned(
            top: 4.w,
            left: 0,
            right: 4.w,
            bottom: 0,
            child: Container(
              width: 32.w,
              height: 32.w,
              decoration: BoxDecoration(
                color: currentChapterIndex == index
                    ? COLOR.white
                    : COLOR.color_ededed,
                borderRadius: BorderRadius.circular(2.w),
                shape: BoxShape.rectangle,
                border: Border.all(
                  color: currentChapterIndex == index
                      ? COLOR.color_f57266
                      : COLOR.color_ededed,
                  width: 1.w,
                ),
              ),
              alignment: Alignment.center,
              child: TextView(
                "${index + 1}",
              ),
            ),
          ),
          // Positioned(
          //   top: 6.w,
          //   left: 2.w,
          //   child: Container(
          //     width: 5.w,
          //     height: 5.w,
          //     decoration: const BoxDecoration(
          //       color: COLOR.color_f57266,
          //       shape: BoxShape.circle,
          //     ),
          //   ),
          // ),
          Positioned(
            top: 0.w,
            right: 2.w,
            child: ImageView(
              AppImagePath.chapter_watch_vip,
              width: 12.w,
              height: 12.w,
            ),
          ),
        ],
      ),
    );
  }
}
