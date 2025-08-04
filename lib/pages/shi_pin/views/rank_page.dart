import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/pages/shi_pin/controllers/rank_page_controller.dart';
import 'package:yuseman_app/pages/shi_pin/views/rank_list_page.dart';
import 'package:yuseman_app/theme/color.dart';
import 'package:yuseman_app/components/keep_alive_wrapper.dart';
import 'package:yuseman_app/generate/app_image_path.dart';

class RankPage extends GetView<RankPageController> {
  const RankPage({super.key});
  AppBar _buildAppBar() {
    return AppBar(
      backgroundColor: Colors.transparent,
      elevation: 0,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back_ios_new, color: COLOR.white),
        onPressed: () => Get.back(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: Colors.white,
      appBar: _buildAppBar(),
      body: NestedScrollView(
        headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
          return <Widget>[
            _buildTopBgImg(),
            _buildRankTypeBar(innerBoxIsScrolled),
          ];
        },
        body: TabBarView(
            controller: controller.tabController,
            children: List.generate(controller.tabs.length, (index) {
              return KeepAliveWrapper(
                  child: RankListPage(
                type: controller.tabs[index].classifyId ?? 1,
              ));
            })),
      ),
    );
  }

  Widget _buildTopBgImg() {
    return SliverToBoxAdapter(
      child: Container(
        padding: EdgeInsets.only(bottom: 15.w),
        width: 375.w,
        height: 265.w,
        color: COLOR.white,
        child: Image.asset(AppImagePath.shi_pin_rank_bg,
            width: 375.w, height: 250.w),
      ),
    );
  }

  Widget _buildRankTypeBar(bool innerBoxIsScrolled) {
    return SliverAppBar(
      pinned: true,
      titleSpacing: 0,
      title: Container(
        width: 375.w,
        color: COLOR.white,
        padding: EdgeInsets.only(top: 15.w),
        child: Center(
          child: Container(
            width: 345.w,
            height: 30.w,
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15.w),
                border: Border.all(
                  color: COLOR.color_ffe585,
                )),
            child: Obx(
              () => Row(
                children: List.generate(controller.tabs.length, (index) {
                  return Expanded(
                      child: GestureDetector(
                    onTap: () {
                      controller.rankIndex.value = index;
                      controller.tabController.index = index;
                      controller.update();
                    },
                    child: Container(
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                          color: controller.rankIndex.value == index
                              ? COLOR.color_ffe585
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(15.w)),
                      child: Text(
                        controller.tabs[index].classifyName ?? '',
                        style: TextStyle(
                            color: controller.rankIndex.value == index
                                ? COLOR.black
                                : COLOR.color_9f9f9f,
                            fontWeight: controller.rankIndex.value == index
                                ? FontWeight.w500
                                : FontWeight.w400,
                            fontSize: 15.w),
                      ),
                    ),
                  ));
                }),
              ),
            ),
          ),
        ),
      ),
      elevation: 0,
      leadingWidth: 0,
      toolbarHeight: 45.w,
      primary: false,
      backgroundColor: COLOR.white,
      shadowColor: Colors.transparent,
      // leading: const SizedBox.shrink(),
    );
  }
}
