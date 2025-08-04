import 'package:flutter/services.dart';
import 'package:yuseman_app/pages/community/views/community_attention_page.dart';
import 'package:yuseman_app/pages/community/views/community_classify_page.dart';
import 'package:yuseman_app/pages/community/views/community_recommend_page2.dart';
import 'package:yuseman_app/pages/engagement/views/engagement_classify_page.dart';
import 'package:yuseman_app/components/tab_bar_indicator/easy_bezier_indicator.dart';
import 'package:yuseman_app/pages/community/controllers/community_main_page_controller.dart';
import 'package:yuseman_app/theme/color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class BottomTab4 extends StatelessWidget {
  BottomTab4({super.key});

  final controller = Get.put(CommunityMainPageController());

  Widget _buildAppBar() {
    return AppBar(
      shadowColor: const Color.fromRGBO(0, 0, 0, 0),
      systemOverlayStyle: const SystemUiOverlayStyle(
        statusBarColor: COLOR.transparent,
        statusBarIconBrightness: Brightness.light,
      ),
      title: _buildTabBar(),
      titleSpacing: 0,
    );
  }

  Widget _buildTabBar() {
    final tabs = controller.tabs
        .map((e) => Tab(
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(e.classifyName ?? ''),
              ),
            ))
        .toList();
    const indicatorColor = COLOR.color_ffe585;
    const selectedColor = COLOR.color_ffe585;
    const unselectedColor = COLOR.color_d3d3d3;
    final selectedStyle = TextStyle(
      color: selectedColor,
      fontSize: 16.w,
      fontWeight: FontWeight.w600,
    );
    final unselectedStyle = TextStyle(
      color: unselectedColor,
      fontSize: 15.w,
    );
    return Container(
      alignment: Alignment.centerLeft,
      child: TabBar(
        tabAlignment: TabAlignment.start,
        tabs: tabs,
        labelStyle: selectedStyle,
        unselectedLabelStyle: unselectedStyle,
        isScrollable: true,
        dividerHeight: 0,
        indicator: EasyBezierIndicator(
          color: indicatorColor,
        ),
        indicatorPadding: EdgeInsets.only(bottom: 10.w),
        labelPadding: EdgeInsets.only(right: 20.w),
        overlayColor: WidgetStateProperty.all(Colors.transparent),
      ),
    ).marginOnly(left: 16.w, right: 16.w);
  }

  Widget _buildTabBarView() {
    return TabBarView(
      children: controller.tabs.map((v) {
        return initTemplate(
          v.type ?? 0,
          v.classifyId ?? 0,
        );
      }).toList(),
    );
  }

  //类型：0-话题 1-关注 2-推荐 3-探花
  Widget initTemplate(int type, int classifyId) {
    if (type == 2) {
      return CommunityRecommendPage2(
        classifyId: classifyId,
      );
    } else if (type == 1) {
      return CommunityAttentionPage(
        classifyId: classifyId,
      );
    } else if (type == 3) {
      return const EngagementClassifyPage();
    }
    return CommunityClassifyPage(
      classifyId: classifyId,
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: DefaultTabController(
        length: controller.tabs.length,
        initialIndex: 1,
        child: Column(
          children: <Widget>[
            Obx(() {
              return _buildAppBar();
            }),
            Obx(() {
              return Expanded(child: _buildTabBarView());
            }),
          ],
        ),
      ),
    );
  }
}
