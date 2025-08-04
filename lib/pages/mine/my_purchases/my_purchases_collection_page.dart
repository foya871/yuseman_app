import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yuseman_app/theme/color.dart';
import 'package:yuseman_app/components/image_view.dart';
import 'package:yuseman_app/components/keep_alive_wrapper.dart';
import 'package:yuseman_app/utils/extension.dart';
import 'package:yuseman_app/generate/app_image_path.dart';

import 'my_purchases_collection_list_page.dart';

class MyPurchasesCollectionPage extends StatefulWidget {
  const MyPurchasesCollectionPage({super.key});

  @override
  State<MyPurchasesCollectionPage> createState() =>
      _MyPuchasesCollectionPageState();
}

class _MyPuchasesCollectionPageState extends State<MyPurchasesCollectionPage>
    with SingleTickerProviderStateMixin {
  int page = 0;
  late TabController _tabController;

  @override
  void initState() {
    _tabController = TabController(length: 3, vsync: this);
    _tabController.addListener(() {
      if (_tabController.index == _tabController.animation?.value) {
        page = _tabController.index;
        setState(() {});
      }
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          color: COLOR.white,
          borderRadius: BorderRadius.only(
              topLeft: Radius.circular(15.w), topRight: Radius.circular(15.w))),
      child: Column(
        children: [
          Container(
            margin: EdgeInsets.only(top: 20.w),
            alignment: Alignment.center,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Column(
                  children: [
                    Text(
                      "短视频",
                      style: TextStyle(
                          fontSize: 15.w,
                          fontWeight:
                              page == 0 ? FontWeight.w500 : FontWeight.normal,
                          color: page == 0
                              ? COLOR.color_1a1d29
                              : COLOR.color_9f9f9f),
                    ),
                    page == 0
                        ? ImageView(
                            AppImagePath.mine_purchases_collection,
                            width: 9.3.w,
                            height: 3.3.w,
                          ).marginTop(2)
                        : const SizedBox.shrink().marginTop(2)
                  ],
                ).onTap(() {
                  if (page != 0) {
                    page = 0;
                    _tabController.animateTo(page);
                    setState(() {});
                  }
                }),
                Column(
                  children: [
                    Text(
                      "长视频",
                      style: TextStyle(
                          fontSize: 15.w,
                          fontWeight:
                              page == 1 ? FontWeight.w500 : FontWeight.normal,
                          color: page == 1
                              ? COLOR.color_1a1d29
                              : COLOR.color_9f9f9f),
                    ),
                    page == 1
                        ? ImageView(
                            AppImagePath.mine_purchases_collection,
                            width: 9.3.w,
                            height: 3.3.w,
                          ).marginTop(2)
                        : const SizedBox.shrink().marginTop(2)
                  ],
                ).marginHorizontal(30.w).onTap(() {
                  if (page != 1) {
                    page = 1;
                    _tabController.animateTo(page);
                    setState(() {});
                  }
                }),
                Column(
                  children: [
                    Text(
                      "动漫",
                      style: TextStyle(
                          fontSize: 15.w,
                          fontWeight:
                              page == 2 ? FontWeight.w500 : FontWeight.normal,
                          color: page == 2
                              ? COLOR.color_1a1d29
                              : COLOR.color_9f9f9f),
                    ),
                    page == 2
                        ? ImageView(
                            AppImagePath.mine_purchases_collection,
                            width: 9.3.w,
                            height: 3.3.w,
                          ).marginTop(2)
                        : const SizedBox.shrink().marginTop(2)
                  ],
                ).onTap(() {
                  if (page != 2) {
                    page = 2;
                    _tabController.animateTo(page);
                    setState(() {});
                  }
                })
              ],
            ),
          ),
          Expanded(
              child: Container(
            margin: EdgeInsets.only(top: 12.w),
            decoration: const BoxDecoration(
                color: COLOR.white,
                borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(14.5),
                    topRight: Radius.circular(14.5))),
            child: TabBarView(
              controller: _tabController,
              children: _buildTabViews(),
            ),
          ))
        ],
      ),
    );
  }

  _buildTabViews() {
    return const [
      KeepAliveWrapper(
        child: MyPurchasesCollectionListPage(
          tabIndex: 0,
          filterIndex: 0,
        ),
      ),
      KeepAliveWrapper(
        child: MyPurchasesCollectionListPage(
          tabIndex: 1,
          filterIndex: 0,
        ),
      ),
      KeepAliveWrapper(
        child: MyPurchasesCollectionListPage(
          tabIndex: 2,
          filterIndex: 0,
        ),
      ),
    ];
  }
}
