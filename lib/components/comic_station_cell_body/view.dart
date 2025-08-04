import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/model/comic_station_cell/model.dart';
import 'package:yuseman_app/routes/routes_parameters_jump.dart';
import 'package:yuseman_app/components/comic_cell/comic_cell.dart';
// import 'package:yuseman_app/components/comic_station_list_item/view.dart';
import 'package:yuseman_app/components/image_view.dart';

class ComicStationCellBody extends StatelessWidget {
  const ComicStationCellBody({super.key, required this.station});

  final ComicStationCellModel station;

  Widget _buildGestureDetector(Widget child, int index) {
    return GestureDetector(
      onTap: () {
        if (station.comicsBaseList?[index].comicsId != null) {
          Get.toComicDetail(
              comicId: station.comicsBaseList?[index].comicsId ?? 0);
        }
      },
      child: child,
    );
  }

  Widget _buildType123(int type) {
    return Padding(
      padding: EdgeInsets.only(
        left: 15.w,
        right: 15.w,
      ),
      child: MasonryGridView.builder(
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: SliverSimpleGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: type == 1 ? 3 : 2,
        ),
        padding: const EdgeInsets.all(0),
        mainAxisSpacing: 15.w,
        crossAxisSpacing: 9.w,
        itemCount: station.comicsBaseList?.length ?? 0,
        shrinkWrap: true,
        // physics: const NeverScrollableScrollPhysics(),
        itemBuilder: (BuildContext context, int index) {
          return ComicCell(model: station.comicsBaseList![index]);
        },
      ),
    );
  }

  Widget _type4Cell(int index) {
    return SizedBox(
      width: double.infinity,
      height: double.infinity,
      child: ClipRRect(
        borderRadius: BorderRadius.all(Radius.circular(5.w)),
        child: Stack(
          children: [
            ImageView(
              station.comicsBaseList?[index].coverImg ?? '',
              width: double.infinity,
              height: double.infinity,
            ),
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: Container(
                padding: EdgeInsets.only(
                    left: 5.w, right: 5.w, top: 7.w, bottom: 5.w),
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter, // 渐变开始位置
                    end: Alignment.bottomCenter, // 渐变结束位置
                    colors: [
                      Color.fromRGBO(22, 15, 40, 0), // rgba(22, 15, 40, 0)
                      Color(0xFF111316), // #111316
                    ],
                    stops: [0.0, 1.15], // 渐变的停止位置
                  ),
                ),
                child: Text(
                  station.comicsBaseList?[index].comicsTitle ?? '',
                  style: TextStyle(
                    fontSize: 12.w,
                    color: Colors.white,
                  ),
                  maxLines: 2,
                  textAlign: TextAlign.left,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildType4() {
    return Stack(
      children: [
        AspectRatio(
          aspectRatio: 375 / 221,
          child: ImageView(
            station.coverImg ?? '',
            width: double.infinity,
            height: double.infinity,
          ),
        ),
        Positioned.fill(
            child: Container(
          decoration:
              BoxDecoration(color: const Color(0xff000000).withOpacity(0.6)),
        )),
        Positioned(
            left: 0,
            right: 0,
            top: 10.w,
            bottom: 10.w,
            child: CarouselSlider.builder(
              itemCount: station.comicsBaseList?.length ?? 0,
              itemBuilder: (context, index, realIndex) {
                return _buildGestureDetector(_type4Cell(index), index);
              },
              options: CarouselOptions(
                autoPlay: false,
                enlargeCenterPage: true,
                viewportFraction: 145 / 375,
              ),
            )),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    // debugPrint("station.type: ${station.type}");
    return switch (station.type) {
      4 => _buildType4(),
      _ => _buildType123(station.type ?? 1),
    };
  }
}
