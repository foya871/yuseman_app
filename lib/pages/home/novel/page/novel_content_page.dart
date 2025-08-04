import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/theme/color.dart';
import 'package:yuseman_app/components/app_bar/app_bar_view.dart';
import 'package:yuseman_app/components/text_view.dart';

import '../controller/novel_content_page_controller.dart';
import 'novel_catalog_dialog_view.dart';

class NovelContentPage extends GetView<NovelContentPageController> {
  const NovelContentPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR.white,
      appBar: AppBarView(
        backgroundColor: COLOR.white,
        titleWidget: Obx(() => TextView(
            controller.novelChaptersDetailsModel.value.chapterTitle ?? "")),
        iconTheme: const IconThemeData(color: COLOR.black),
      ),
      body: _buildBodyView(),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: _buildBottomView(),
    );
  }

  _buildBodyView() {
    return Column(
      children: [
        Expanded(
            child: Obx(
          () => ListView.builder(
              padding: EdgeInsets.symmetric(horizontal: 15.w),
              controller: controller.novelContentScrollController,
              itemCount: controller.novelContents.length,
              itemBuilder: (context, index) {
                return TextView(
                  controller.novelContents[index],
                  textColor: COLOR.color_333333,
                  textSize: 15.w,
                  textAlign: TextAlign.start,
                );
              }),
        )),
        _buildBottomView(),
      ],
    );
  }

  _buildBottomView() {
    return Container(
      height: kIsWeb ? 60.w + 15.w : 60.w,
      color: COLOR.white,
      padding: EdgeInsets.only(
        left: 15.w,
        right: 15.w,
        bottom: kIsWeb ? 15.w : 0,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            flex: 1,
            child: _buildItemButtonView(
                title: "上一章",
                onTap: () {
                  if (controller.currentChapter.value > 0) {
                    controller.currentChapter.value--;
                    controller.getNovelChapterDetails();
                  }
                }),
          ),
          SizedBox(width: 22.w),
          Expanded(
            flex: 1,
            child: _buildItemButtonView(
                title: "目录",
                onTap: () {
                  Get.bottomSheet(
                    isScrollControlled: true,
                    NovelCatalogDialogView(
                      chapters: controller.chapters,
                      currentChapterIndex: controller.currentChapter.value,
                      onTapItem: (index) {
                        controller.currentChapter.value = index;
                        Get.back();
                        controller.getNovelChapterDetails();
                      },
                    ),
                  );
                }),
          ),
          SizedBox(width: 22.w),
          Expanded(
            flex: 1,
            child: _buildItemButtonView(
                title: "下一章",
                onTap: () {
                  if (controller.chapters.length >
                      controller.currentChapter.value + 1) {
                    controller.currentChapter.value++;
                    controller.getNovelChapterDetails();
                  }
                }),
          ),
        ],
      ),
    );
  }

  _buildItemButtonView({
    required String title,
    Function()? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 100.w,
        height: 40.w,
        decoration: BoxDecoration(
          color: COLOR.white,
          borderRadius: BorderRadius.circular(20.w),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 10.w,
            ),
          ],
        ),
        alignment: Alignment.center,
        child: TextView(
          title,
          textSize: 15.w,
          textColor: COLOR.black,
        ),
      ),
    );
  }
}
