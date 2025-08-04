import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/model/community/community_classify_model.dart';
import 'package:yuseman_app/model/user/user_info_model.dart';
import 'package:yuseman_app/pages/forbidden/views/forbidden_community_page.dart';
import 'package:yuseman_app/pages/forbidden/views/forbidden_manga_page.dart';
import 'package:yuseman_app/pages/forbidden/views/forbidden_search_page.dart';
import 'package:yuseman_app/pages/forbidden/views/forbidden_video_page.dart';
import 'package:yuseman_app/pages/main/controllers/main_controller.dart';
import 'package:yuseman_app/routes/routes.dart';
import 'package:yuseman_app/services/user_service.dart';
import 'package:yuseman_app/theme/color.dart';
import 'package:yuseman_app/components/tab_bar_indicator/easy_bezier_indicator.dart';
import 'package:yuseman_app/utils/extension.dart';
import 'package:yuseman_app/generate/app_image_path.dart';

class BottomTab6 extends StatefulWidget {
  const BottomTab6({super.key});

  @override
  State createState() => _BottomTab6State();
}

class _BottomTab6State extends State<BottomTab6>
    with SingleTickerProviderStateMixin {
  final _tabs = <CommunityClassifyModel>[];
  final userService = Get.find<UserService>();
  final controller = Get.find<MainController>();

  UserInfo get user => userService.user;
  var vipType = 0;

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
    final tabs = _tabs
        .map((e) => Tab(
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(e.name ?? ''),
              ),
            ))
        .toList();
    const indicatorColor = COLOR.color_ffe585;
    const selectedColor = COLOR.color_ffe585;
    const unselectedColor = COLOR.color_d3d3d3;
    final selectedStyle = TextStyle(
      color: selectedColor,
      fontSize: 15.w,
      fontWeight: FontWeight.w500,
    );
    final unselectedStyle = TextStyle(
      color: unselectedColor,
      fontSize: 15.w,
      fontWeight: FontWeight.w400,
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
    ).marginOnly(left: 15.w);
  }

  Widget _buildSearch() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: <Widget>[
        Container(
          width: 225.w,
          height: 27.w,
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage(AppImagePath.forbidden_search_bg),
              fit: BoxFit.cover,
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: <Widget>[
              Image.asset(
                AppImagePath.forbidden_search_icon,
                width: 11.w,
                height: 11.w,
              ).marginOnly(left: 10.w),
              Text(
                '请输入关键词',
                style: TextStyle(
                  color: COLOR.color_d3d3d3,
                  fontSize: 12.w,
                ),
              ).marginOnly(left: 5.w, right: 10.w),
            ],
          ),
        ).onOpaqueTap(() {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const ForbiddenSearchPage(),
            ),
          );
        }),
        Row(
          children: <Widget>[
            Image.asset(
              AppImagePath.forbidden_vip,
              width: 50.w,
              height: 27.w,
            ).onOpaqueTap(() {
              Get.toVip();
            }),
            Image.asset(
              AppImagePath.forbidden_collection,
              width: 50.w,
              height: 27.w,
            ).marginOnly(left: 10.w).onOpaqueTap(() {
              Get.toNamed(Routes.mine_my_favorites, preventDuplicates: false);
            }),
          ],
        ),
      ],
    ).marginOnly(left: 15.w, top: 5.w, right: 15.w);
  }

  Widget _buildTabBarView() {
    return TabBarView(
      children: _tabs.map((v) {
        return initTemplate(
          v.type ?? 1,
        );
      }).toList(),
    );
  }

  Widget initTemplate(int type) {
    if (type == 1) {
      return ForbiddenVideoPage();
    } else if (type == 2) {
      return ForbiddenMangaPage();
    }
    return ForbiddenCommunityPage();
  }

  Future getTabs() async {
    _tabs.add(CommunityClassifyModel.addTab('禁片', 1, true));
    _tabs.add(CommunityClassifyModel.addTab('禁漫', 2, false));
    _tabs.add(CommunityClassifyModel.addTab('暗圈', 3, false));
  }

  @override
  void initState() {
    getTabs();
    setState(() {
      vipType = user.vipType ?? 0;
    });
    super.initState();
    ever(controller.currentIndex, (e) {
      if (e == 2) {
        setState(() {
          vipType = user.vipType ?? 0;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: <Widget>[
        DefaultTabController(
            length: _tabs.length,
            child: Column(
              children: <Widget>[
                _buildAppBar(),
                _buildSearch(),
                Expanded(child: _buildTabBarView()),
              ],
            )),
        vipType > 0
            ? const SizedBox.shrink()
            : BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
                child: Container(color: const Color.fromRGBO(28, 28, 28, 0.8)),
              ),
        vipType > 0
            ? const SizedBox.shrink()
            : Column(
                children: <Widget>[
                  Container(
                    width: 340.w,
                    height: 360.w,
                    decoration: const BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage(AppImagePath.forbidden_dialog_bg),
                        fit: BoxFit.cover,
                      ),
                    ),
                    child: RichText(
                      text: TextSpan(
                        children: <InlineSpan>[
                          TextSpan(
                            text:
                                '『『暗网』含有全球禁止流出及其稀缺资源：独家黑料、暴虐强奸、变态种口、血腥战场、同性人妖、泄物人兽、禁漫呦呦、少女破处、N号房！等等稀缺资源！仅对少量用户开放！内容过于真实，可能会引起极度不适，请谨慎进入！禁止分享传播！马上开通：禁区至尊卡/禁区年卡，即可解锁无限暗网视频资格！',
                            style: TextStyle(
                              fontSize: 14.w,
                              color: COLOR.white,
                              height: 1.5,
                            ),
                          ),
                          TextSpan(
                            text: '萝莉岛全网通卡/萝莉岛年卡',
                            style: TextStyle(
                              fontSize: 14.w,
                              color: COLOR.color_ffe585,
                              height: 1.5,
                            ),
                          ),
                          TextSpan(
                            text: '，即可',
                            style: TextStyle(
                              fontSize: 14.w,
                              color: COLOR.white,
                              height: 1.5,
                            ),
                          ),
                          TextSpan(
                            text: '解锁无限暗网视频',
                            style: TextStyle(
                              fontSize: 14.w,
                              color: COLOR.color_ffe585,
                              height: 1.5,
                            ),
                          ),
                          TextSpan(
                            text: '资格！',
                            style: TextStyle(
                              fontSize: 14.w,
                              color: COLOR.white,
                              height: 1.5,
                            ),
                          ),
                        ],
                      ),
                    ).marginOnly(left: 50.w, top: 110.w, right: 50.w),
                  ),
                  Image.asset(
                    AppImagePath.forbidden_dialog_btn,
                    width: 130.w,
                    height: 40.w,
                  ).marginOnly(top: 20.w),
                ],
              ).marginOnly(top: 150.w).onOpaqueTap(() async {
                await Get.toVip();
                setState(() {
                  vipType = user.vipType ?? 0;
                });
              }),
      ],
    );
  }
}
