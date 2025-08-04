import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:yuseman_app/pages/comics/home/view.dart';
import 'package:yuseman_app/pages/home/anime/views/anime_home_page.dart';
import 'package:yuseman_app/pages/home/classify/home_classify.dart';
import 'package:yuseman_app/pages/home/novel/page/novel_page.dart';
import 'package:yuseman_app/pages/home/sound_anime/sound_anime_page.dart';
import 'package:yuseman_app/routes/routes.dart';
import 'package:yuseman_app/theme/color.dart';
import 'package:yuseman_app/utils/ad_jump.dart';
import 'package:yuseman_app/utils/enum.dart';
import 'package:yuseman_app/utils/initAdvertisementInfo.dart';
import 'package:yuseman_app/generate/app_image_path.dart';
import 'package:yuseman_app/components/image_view.dart';
import 'package:yuseman_app/components/tab_bar_indicator/easy_fixed_indicator.dart';
import 'package:yuseman_app/utils/extension.dart';

class BottomTab1 extends StatefulWidget {
  const BottomTab1({super.key});

  @override
  State createState() => _BottomTab1();
}

class _BottomTab1 extends State<BottomTab1>
    with SingleTickerProviderStateMixin {
  late TabController tabController;
  var tabIndex = 0.obs;

  // 定义每个 Tab 选中和未选中的图片路径
  final List<String> _selectedImages = [
    AppImagePath.home_tab_comic_selected,
    AppImagePath.home_tab_anime_selected,
    AppImagePath.home_tab_sound_selected,
    AppImagePath.home_tab_novel_selected,
    // AppImagePath.home_tab_area_selected,
  ];

  final List<String> _unselectedImages = [
    AppImagePath.home_tab_comic_unselected,
    AppImagePath.home_tab_anime_unselected,
    AppImagePath.home_tab_sound_unselected,
    AppImagePath.home_tab_novel_unselected,
    // AppImagePath.home_tab_area_unselected,
  ];

  @override
  void initState() {
    super.initState();
    tabController = TabController(
        length: _selectedImages.length,
        vsync: this,
        initialIndex: tabIndex.value);
  }

  @override
  void dispose() {
    tabController.dispose();
    super.dispose();
  }

  void jump() {
    /// 0123 漫画 动漫 有声漫 小说
    Navigator.push(
        context,
        MaterialPageRoute(
            builder: (context) => HomeClassify(type: tabIndex.value)));
  }

  ValueNotifier<bool> aishow = ValueNotifier(true);
  ValueNotifier<bool> adshow = ValueNotifier(true);

  Widget buildAd() {
    final ad = initWeightAdvertisementInfo(AdPlaceNameEnum.CORNER_LEVITATE);
    return Positioned(
        bottom: 40.w,
        right: 10.w,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ad != null
                ? ValueListenableBuilder(
                    valueListenable: adshow,
                    builder: (context, value, child) {
                      return value
                          ? Stack(
                              children: [
                                ValueListenableBuilder(
                                    valueListenable: aishow,
                                    builder: (context, vv, child) {
                                      return Container(
                                        width: 90.w,
                                        padding: EdgeInsets.only(
                                            bottom: vv ? 15.w : 70.w,
                                            top: 12.w,
                                            right: 10.w),
                                        child: ImageView(ad.adImage ?? ''),
                                      ).onOpaqueTap(() {
                                        kAdjump(ad.adJump, ad.adId ?? 0);
                                      });
                                    }),
                                Positioned(
                                    right: 0,
                                    top: 0,
                                    child: Icon(
                                      Icons.highlight_off,
                                      color: const Color.fromARGB(
                                          255, 244, 232, 232),
                                      size: 25.w,
                                    ).onOpaqueTap(() {
                                      adshow.value = false;
                                    }))
                              ],
                            )
                          : const SizedBox.shrink();
                    })
                : const SizedBox.shrink(),
            ValueListenableBuilder(
                valueListenable: aishow,
                builder: (context, value, child) {
                  return value
                      ? Stack(
                          children: [
                            Container(
                              padding: EdgeInsets.only(bottom: 70.w, top: 10.w),
                              child: Image.asset(
                                AppImagePath.ai_entry,
                                width: 90.w,
                              ),
                            ).onOpaqueTap(() {
                              jump2Ai();
                            }),
                            Positioned(
                                right: 0,
                                top: 0,
                                child: Icon(
                                  Icons.highlight_off,
                                  color:
                                      const Color.fromARGB(255, 244, 232, 232),
                                  size: 25.w,
                                ).onOpaqueTap(() {
                                  aishow.value = false;
                                }))
                          ],
                        )
                      : const SizedBox.shrink();
                }),
          ],
        ));
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Scaffold(
          appBar: _buildAppBar(),
          body: TabBarView(
            controller: tabController,
            physics: const NeverScrollableScrollPhysics(),
            children: const [
              ComicsHomePage(),
              AnimeHomePage(),
              SoundAnimePage(),
              NovelPage(),
              // ForbiddenClassifyPage(),
            ],
          ),
        ),
        buildAd()
      ],
    );
  }

  _buildAppBar() {
    return AppBar(
      automaticallyImplyLeading: false,
      elevation: 0,
      titleSpacing: 0,
      toolbarHeight: 0,
      bottom: PreferredSize(
        preferredSize: Size.fromHeight(44.w),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisSize: MainAxisSize.max,
          children: [
            SizedBox(width: 15.w),
            // ImageView(
            //   AppImagePath.home_tab_left,
            //   width: 10.w,
            //   height: 15.w,
            // ),
            SizedBox(width: 10.w),
            Expanded(
              child: Obx(
                () => TabBar(
                  controller: tabController,
                  isScrollable: true,
                  dividerHeight: 0,
                  automaticIndicatorColorAdjustment: false,
                  physics: const NeverScrollableScrollPhysics(),
                  indicatorPadding: EdgeInsets.symmetric(horizontal: 0.w),
                  labelPadding: EdgeInsets.symmetric(horizontal: 0.w),
                  indicator: EasyFixedIndicator(width: 0.w, height: 0.w),
                  onTap: (index) {
                    tabIndex.value = index;
                  },
                  tabAlignment: TabAlignment.start,
                  tabs: List.generate(_selectedImages.length, (index) {
                    final isme = tabIndex.value == index;
                    final w = 52.5.w;
                    final h = 38.w;
                    return Container(
                      width: w,
                      height: h,
                      alignment: Alignment.center,
                      child: Image.asset(
                        isme
                            ? _selectedImages[index]
                            : _unselectedImages[index],
                        width: double.infinity,
                        height: double.infinity,
                        fit: BoxFit.contain,
                      ),
                    ).paddingOnly(right: 10.w);
                  }),
                ),
              ),
            ),
            Obx(
              () => tabIndex.value < 4
                  ? Container(
                      width: 62.w,
                      height: 30.w,
                      decoration: BoxDecoration(
                        color: COLOR.color_5c1bc2,
                        borderRadius: BorderRadius.circular(15.w),
                      ),
                      padding:
                          EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.w),
                      margin: EdgeInsets.symmetric(horizontal: 15.w),
                      alignment: Alignment.center,
                      child: Row(
                        mainAxisSize: MainAxisSize.max,
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          ImageView(
                            AppImagePath.home_icon_classification,
                            width: 12.w,
                            height: 12.w,
                          ),
                          SizedBox(width: 4.w),
                          Text(
                            "分类",
                            style: TextStyle(
                              fontSize: 13.w,
                              color: COLOR.white,
                            ),
                          ),
                        ],
                      ),
                    ).onTap(() {
                      //分类
                      jump();
                    })
                  : Container(
                      width: 62.w,
                      height: 30.w,
                      padding:
                          EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.w),
                      margin: EdgeInsets.symmetric(horizontal: 15.w),
                    ),
            )
          ],
        ),
      ),
    );
  }
}
