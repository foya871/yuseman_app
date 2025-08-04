/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-08-16 19:18:58
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2024-11-26 17:42:31
 * @FilePath: /yuseman_app/lib/src/components/ad_banner.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:carousel_slider/carousel_slider.dart';
import 'package:yuseman_app/components/image_view.dart';
import 'package:yuseman_app/utils/ad_jump.dart';
import 'package:yuseman_app/utils/enum.dart';
import 'package:yuseman_app/utils/initAdvertisementInfo.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AdBanner extends StatelessWidget {
  final String adress;
  final double? height;
  final double? width;
  const AdBanner(
      {super.key, required this.adress, this.height = 200, this.width = 345});

  const AdBanner.index({super.key, this.height = 200, this.width = 345})
      : adress = AdPlaceNameEnum.INDEXBANNER;

  @override
  Widget build(BuildContext context) {
    final ads = initSequenceAdvertisementInfo(adress);
    ValueNotifier<int> idx = ValueNotifier(0);
    return ads.isNotEmpty
        ? Stack(
            alignment: AlignmentDirectional.center,
            children: [
              CarouselSlider.builder(
                itemCount: ads.length,
                itemBuilder: (context, index, pageViewIndex) {
                  return Container(
                    width: double.infinity,
                    height: double.infinity,
                    clipBehavior: Clip.hardEdge,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10.w)),
                    child: GestureDetector(
                      onTap: () {
                        kAdjump(ads[index], ads[index].adId, 2);
                      },
                      child: ImageView(
                        ads[index].adImage ?? '',
                        fit: BoxFit.fill,
                        clipWidth: 1,
                      ),
                    ),
                  );
                },
                options: CarouselOptions(
                  autoPlay: true,
                  enlargeCenterPage: true,
                  viewportFraction: 1,
                  aspectRatio: ((width ?? 345) / (height ?? 200)),
                  onPageChanged: (index, reason) {
                    idx.value = index;
                  },
                ),
              ),
              Positioned(
                bottom: 10.w,
                child: ValueListenableBuilder<int>(
                    valueListenable: idx,
                    builder: (context, value, child) {
                      return Container(
                          alignment: Alignment.center,
                          child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: List.generate(
                                  ads.length,
                                  (index) => Container(
                                        clipBehavior: Clip.hardEdge,
                                        margin: EdgeInsets.only(right: 5.w),
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(3.w),
                                          color: idx.value == index
                                              ? Colors.white
                                              : const Color.fromRGBO(
                                                  255, 255, 255, 0.5),
                                        ),
                                        width: 6.w,
                                        height: 6.w,
                                      ))));
                    }),
              )
            ],
          )
        : const SizedBox.shrink();
  }
}
