import 'package:yuseman_app/pages/main/views/tabs/bottom_tab5.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:lazy_load_indexed_stack/lazy_load_indexed_stack.dart';
import 'package:yuseman_app/pages/main/views/tabs/bottom_tab6.dart';

import 'package:yuseman_app/components/navigation_bar/easy_bottom_navigation_bar.dart';
import 'package:yuseman_app/pages/main/controllers/main_controller.dart';
import 'package:yuseman_app/pages/main/views/tabs/bottom_tab4.dart';
import 'package:yuseman_app/pages/main/views/tabs/bottom_tab1.dart';
import 'package:yuseman_app/pages/main/views/tabs/bottom_tab2.dart';

class MainPage extends StatelessWidget {
  const MainPage({super.key});

  BottomNavigationBarItem _buildBarItem(
      {required String label,
      required String icon,
      required String activeIcon}) {
    final isDiscover = label.startsWith('萝莉岛');
    final size = isDiscover ? Size(69.w, 45.w) : Size(22.w, 22.w);
    return BottomNavigationBarItem(
      label: isDiscover ? "" : label,
      icon: Image.asset(
        icon,
        height: size.height,
        fit: BoxFit.contain,
      ).paddingOnly(top: isDiscover ? 8.w : 0, bottom: isDiscover ? 0 : 4.w),
      activeIcon: Image.asset(
        activeIcon,
        height: size.height,
        fit: BoxFit.contain,
      ).paddingOnly(top: isDiscover ? 10.w : 0, bottom: isDiscover ? 0 : 0.w),
    );
  }

  Widget initTabbar() {
    final homeContoller = Get.find<MainController>();

    return Container(
      width: double.infinity,
      height: 80.w,
      alignment: Alignment.center,
      padding: EdgeInsets.symmetric(
        horizontal: 15.w,
      ),
      decoration: const BoxDecoration(
          image: DecorationImage(
              image: AssetImage('assets/tabbar/tab_bg.png'),
              // repeat: ImageRepeat.noRepeat,
              fit: BoxFit.cover),
          gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Color.fromRGBO(255, 255, 255, 0),
                Color.fromRGBO(255, 255, 255, 0.6)
              ])),
      child: EasyBottomNavigationBar.common(
        currentIndex: homeContoller.currentIndex.value,
        onTap: homeContoller.changeMainTabIndex,
        items: [
          _buildBarItem(
            label: '二次元',
            icon: "assets/tabbar/tab_1n.png",
            activeIcon: "assets/tabbar/tab_1y.png",
          ),
          _buildBarItem(
            label: '视频',
            icon: "assets/tabbar/tab_2n.png",
            activeIcon: "assets/tabbar/tab_2y.png",
          ),
          _buildBarItem(
            label: '萝莉岛',
            icon: "assets/tabbar/tab_3n.png",
            activeIcon: "assets/tabbar/tab_3y.png",
          ),
          _buildBarItem(
            label: '广场',
            icon: "assets/tabbar/tab_4n.png",
            activeIcon: "assets/tabbar/tab_4y.png",
          ),
          _buildBarItem(
            label: '我的',
            icon: "assets/tabbar/tab_5n.png",
            activeIcon: "assets/tabbar/tab_5y.png",
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final homeContoller = Get.find<MainController>();
    return SafeArea(
      top: false,
      bottom: kIsWeb ? true : false,
      child: Scaffold(
        body: Obx(
          () => LazyLoadIndexedStack(
            index: homeContoller.currentIndex.value,
            preloadIndexes: const [0],
            children: [
              const BottomTab1(),
              const BottomTab2(),
              const BottomTab6(),
              BottomTab4(),
              const BottomTab5()
            ],
          ),
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
        floatingActionButton: Obx(() => initTabbar()),
      ),
    );
  }
}
