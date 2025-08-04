/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-08-27 21:37:41
 * @LastEditors: wangdazhuang
 * @LastEditTime: 2025-03-13 20:19:30
 * @FilePath: /yuseman_app/lib/app/pages/main/views/tabs/bottom_tab3.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */

import 'package:flutter/foundation.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:yuseman_app/model/search/video_station_model.dart';

import 'package:yuseman_app/model/video_base_model.dart';
import 'package:yuseman_app/pages/soundcartoon/sound_top_more.dart';
import 'package:yuseman_app/routes/routes.dart';
import 'package:yuseman_app/theme/color.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:yuseman_app/components/image_view.dart';
import 'package:yuseman_app/components/no_more/no_data.dart';
import 'package:yuseman_app/components/no_more/no_more.dart';
import 'package:yuseman_app/components/short_widget/cartoon_cell.dart';
import 'package:yuseman_app/http/api_service.dart';
import 'package:yuseman_app/utils/extension.dart';
import 'package:yuseman_app/generate/app_image_path.dart';

class BottomTab3 extends StatefulWidget {
  const BottomTab3({super.key, this.tabIndex = 0});

  final int tabIndex;

  @override
  State<BottomTab3> createState() => _BottomTab3State();
}

class _BottomTab3State extends State<BottomTab3> {
  final _pageSize = 50;
  final PagingController<int, videoStationModel> _pagingController =
      PagingController(firstPageKey: 1);
  ValueNotifier<int> activeIdx = ValueNotifier(0);
  List<VideoBaseModel> datas = [];
  Future _initListData() async {
    final resp = await httpInstance.get<VideoBaseModel>(
        url: 'video/getByComic',
        queryMap: {
          'type': 2,
        },
        complete: VideoBaseModel.fromJson);
    if (resp != null) {
      setState(() {
        datas = resp;
      });
    }
  }

  Future _initStationListData(int pageKey) async {
    final resp = await httpInstance.get<videoStationModel>(
        url: 'video/station/list',
        queryMap: {
          'pageSize': _pageSize,
          'type': 3,
          'page': pageKey,
        },
        complete: videoStationModel.fromJson);
    final isLastPage = resp.length < _pageSize;
    if (isLastPage) {
      _pagingController.appendLastPage(resp);
    } else {
      final nextPageKey = pageKey + 1;
      _pagingController.appendPage(resp, nextPageKey as int?);
    }
  }

  @override
  void initState() {
    _initListData();
    _pagingController.addPageRequestListener((pageKey) {
      _initStationListData(pageKey);
    });
    super.initState();
  }

  Widget _buildTopContent() {
    if (datas.isEmpty) return const SizedBox.shrink();
    return Container(
      width: 375.w,
      decoration: const BoxDecoration(
          image: DecorationImage(
              fit: BoxFit.fill,
              image: AssetImage('assets/audio/audio_top_bg.jpg'))),
      child: Container(
        width: double.infinity,
        margin: EdgeInsets.only(top: 85.w),
        height: 334.w,
        child: Stack(
          children: [
            Container(
              width: double.infinity,
              height: 310.w,
              padding: EdgeInsets.only(top: 24.w),
              child: CarouselSlider.builder(
                itemCount: datas.length,
                itemBuilder: (context, index, pageViewIndex) {
                  return Stack(
                    children: [
                      ValueListenableBuilder(
                          valueListenable: activeIdx,
                          builder: (context, value, child) {
                            return Container(
                              alignment: Alignment.center,
                              margin: EdgeInsets.only(
                                  top: value != index ? 45.w : 0),
                              decoration: const BoxDecoration(
                                  image: DecorationImage(
                                      image: AssetImage(
                                          'assets/audio/audio_item_bg.png'))),
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                    horizontal: 18.w, vertical: 14.w),
                                child: ImageView(
                                  datas[index].coverImg![0],
                                  fit: BoxFit.fill,
                                  clipWidth: 1,
                                  width: 168.w,
                                  height: 256.w,
                                ).padding(EdgeInsets.symmetric(
                                    vertical: value != index ? 10.w : 16.w,
                                    horizontal: value != index ? 20.w : 12.w)),
                              ),
                            ).onOpaqueTap(() {
                              Get.toPlayVideo(videoId: datas[index].videoId!);
                            });
                          }),
                      Align(
                          alignment: Alignment.bottomCenter,
                          child: Image.asset(
                            'assets/audio/audio_item_vo.png',
                            width: 30.w,
                          )).paddingBottom(14.w)
                    ],
                  );
                },
                options: CarouselOptions(
                    autoPlay: true,
                    enlargeCenterPage: true,
                    viewportFraction: 0.56,
                    aspectRatio: 47 / 62,
                    onPageChanged: (idx, res) {
                      activeIdx.value = idx;
                    }),
              ),
            ),
            Positioned(
                left: 10.w,
                top: 10.w,
                child: Image.asset(
                  'assets/audio/audio_search.png',
                  width: 42.w,
                ).onTap(() {
                  Get.toNamed(Routes.search);
                })),
            Positioned(
                right: 10.w,
                top: 10.w,
                child: Image.asset(
                  'assets/audio/audio_read.png',
                  width: 42.w,
                ).onTap(() {
                  //更多
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const SoundTopMore(
                                title: '布咔H漫独家首发有声漫',
                              )));
                }))
          ],
        ),
      ),
    );
  }

  Widget _buildStation(videoStationModel station) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              '${station.stationName}',
              style: TextStyle(
                  fontSize: 15.w,
                  fontWeight: FontWeight.w600,
                  color: COLOR.hexColor('#fad082')),
            ).paddingRight(5.w),
            Expanded(
                child: Text(
              '${station.subTitle}',
              style:
                  TextStyle(color: COLOR.hexColor('#d5c4b7'), fontSize: 11.w),
            )),
            Row(
              children: [
                Text(
                  '更多',
                  style: TextStyle(
                      color: COLOR.hexColor('#d5c4b7'), fontSize: 11.w),
                ),
                Image.asset(
                  AppImagePath.icons_ic_arrow_right,
                  width: 6.w,
                ).paddingLeft(2.w),
              ],
            ).onOpaqueTap(() {
              Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => SoundTopMore(
                          title: '${station.stationName}',
                          stationId: station.stationId)));
            })
          ],
        ).padding(EdgeInsets.only(left: 15.w, right: 15.w, bottom: 10.w)),
        Wrap(
          spacing: 10.5.w,
          runSpacing: 15.w,
          children: station.videoList!.map((v) {
            return SizedBox(
              width: 108.w,
              child: CartoonCell(video: v),
            );
          }).toList(),
        ).padding(EdgeInsets.symmetric(horizontal: 15.w))
      ],
    ).marginBottom(20.w);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR.hexColor('#2a1c19'),
      body: Flex(
        direction: Axis.vertical,
        children: [
          Expanded(
            child: RefreshIndicator(
                onRefresh: () => Future.sync(
                      () => _pagingController.refresh(),
                    ),
                child: CustomScrollView(
                  slivers: [
                    _buildTopContent().sliver,
                    PagedSliverList(
                      pagingController: _pagingController,
                      builderDelegate:
                          PagedChildBuilderDelegate<videoStationModel>(
                              noMoreItemsIndicatorBuilder: (_) {
                        return const NoMore();
                      }, noItemsFoundIndicatorBuilder: (_) {
                        return const NoData();
                      }, itemBuilder: (context, value, index) {
                        return _buildStation(value);
                      }),
                    ),
                  ],
                )),
          ),
          Container(
            width: double.infinity,
            height: 72.w,
            margin: const EdgeInsets.only(bottom: kIsWeb ? 34 : 0),
            decoration: const BoxDecoration(
                image: DecorationImage(
                    image: AssetImage('assets/audio/audio_bottom_bg.png'))),
          )
        ],
      ),
    );
  }
}
