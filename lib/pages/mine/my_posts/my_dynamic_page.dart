import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/pages/mine/my_posts/my_dynamic_page_controller.dart';
import 'package:yuseman_app/theme/color.dart';
import 'package:yuseman_app/assets/styles.dart';
import 'package:yuseman_app/components/keep_alive_wrapper.dart';
import 'package:yuseman_app/components/tab_bar/easy_tab_bar.dart';
import 'package:yuseman_app/utils/extension.dart';

import 'my_dynamic_list_page.dart';

class MyDynamicPage extends GetView<MyDynamicPageController> {
  const MyDynamicPage({
    super.key,
  });
  @override
  Widget build(BuildContext context) {
    buildTabViews() {
      return const [
        KeepAliveWrapper(
          child: MyDynamicListPage(
            tabIndex: 0,
            filterIndex: 0,
          ),
        ),
        KeepAliveWrapper(
          child: MyDynamicListPage(
            tabIndex: 1,
            filterIndex: 0,
          ),
        ),
        KeepAliveWrapper(
          child: MyDynamicListPage(
            tabIndex: 2,
            filterIndex: 0,
          ),
        )
      ];
    }

    return GetBuilder<MyDynamicPageController>(builder: (_) {
      return Scaffold(
        appBar: AppBar(
          title: Text(
            "我的帖子",
            style: TextStyle(fontSize: 18.w, color: COLOR.white),
          ),
          backgroundColor: Styles.color.bgColor,
          elevation: 0,
          scrolledUnderElevation: 0,
          iconTheme: const IconThemeData(color: COLOR.white),
          centerTitle: true,
          actions: [
            Obx(() {
              return controller.currentIndex.value == 2 &&
                      controller.itemTotal[2]! > 0
                  ? Container(
                      alignment: Alignment.center,
                      width: 48.w,
                      margin: EdgeInsets.only(right: 15.w),
                      child: Text(
                        "删除",
                        style: TextStyle(fontSize: 15.w, color: COLOR.white),
                      ).onTap(() async {
                        await controller.communityDel();
                      }))
                  : const SizedBox.shrink();
            })
          ],
        ),
        body: Column(
          children: [
            Center(
                child: EasyTabBar(
                    tabController: controller.tabController,
                    tabs: controller.tabs)),
            Expanded(
                child: Container(
              margin: EdgeInsets.only(top: 12.w),
              decoration: const BoxDecoration(
                  color: COLOR.white,
                  borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(14.5),
                      topRight: Radius.circular(14.5))),
              child: TabBarView(
                controller: controller.tabController,
                children: buildTabViews(),
              ),
            ))
          ],
        ),
      );
    });
  }
}
