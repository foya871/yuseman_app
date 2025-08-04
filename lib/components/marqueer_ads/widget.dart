import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:marqueer/marqueer.dart';
import 'package:yuseman_app/components/image_view.dart';
import 'package:yuseman_app/model/advertisements/ad_resp_model.dart';
// import 'package:xhs_app/model/sys_special_cell_model/sys_special_cell_model.dart';
import 'package:yuseman_app/utils/ad_jump.dart';

class MarqueerAds extends StatefulWidget {
  const MarqueerAds({super.key, required this.ads});
  final List<AdvertisementInfos> ads;

  @override
  State<MarqueerAds> createState() => _MarqueerAdsState();
}

class _MarqueerAdsState extends State<MarqueerAds> {
  final MarqueerController marqueerController = MarqueerController();
  static const int splitCount = 5;

  List<AdvertisementInfos> get fist4Ads => widget.ads.take(splitCount).toList();

  List<AdvertisementInfos> get lastAds => widget.ads.skip(splitCount).toList();

  Widget _buildSpecialsItem(AdvertisementInfos e) {
    return GestureDetector(
        onTap: () {
          kAdjump(e, e.adId ?? 0);
          // jumpExternalAddress(e.link ?? '', {
          //   "type": 4,
          //   "adId": e.id,
          //   "address": "顶部专区广告",
          // });
        },
        child: Column(
          children: [
            ImageView(e.adImage ?? '',
                width: 54.w,
                height: 54.w,
                borderRadius: BorderRadius.circular(5.w)),
            5.verticalSpaceFromWidth,
            SizedBox(
              width: 54.w,
              child: Text(e.adName ?? '',
                  style: TextStyle(color: Colors.white, fontSize: 13.w),
                  maxLines: 1,
                  textAlign: TextAlign.center,
                  overflow: TextOverflow.ellipsis),
            )
          ],
        ));
  }

  Widget _buildFirst4Specials() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        ...fist4Ads.map((e) => _buildSpecialsItem(e)),
      ],
    );
  }

  Widget _buildLastSpecials() {
    return SizedBox(
        width: double.infinity,
        height: 80.w,
        child: Marqueer(
          // interaction: false,
          // restartAfterInteraction: true,
          // pps: 100,

          /// optional
          controller: marqueerController,

          /// optional
          direction: MarqueerDirection.rtl,

          /// optional
          // restartAfterInteractionDuration: const Duration(seconds: 6),

          /// optional
          // restartAfterInteraction: false,
          separatorBuilder: (context, index) => SizedBox(width: 10.w),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            spacing: 10.w,
            children: [
              ...lastAds.map((e) => _buildSpecialsItem(e)),
            ],
          ),
        ));
  }

  @override
  Widget build(BuildContext context) {
    return widget.ads.isEmpty
        ? const SizedBox.shrink()
        : Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: 14.w,
            mainAxisSize: MainAxisSize.min,
            children: [
              if (fist4Ads.isNotEmpty) _buildFirst4Specials(),
              if (lastAds.isNotEmpty) _buildLastSpecials(),
            ],
          );
  }
}
