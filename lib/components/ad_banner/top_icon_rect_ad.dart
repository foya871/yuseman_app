import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yuseman_app/components/marqueer_ads/widget.dart';

// import 'package:yuseman_app/model/advertisements/ad_resp_model.dart';
// import 'package:yuseman_app/theme/color.dart';
// import 'package:yuseman_app/assets/styles.dart';
// import 'package:yuseman_app/utils/ad_jump.dart';
import 'package:yuseman_app/utils/enum.dart';
// import 'package:yuseman_app/utils/extension.dart';
import 'package:yuseman_app/utils/initAdvertisementInfo.dart';
// import 'package:yuseman_app/components/image_view.dart';

class TopIconRectAd extends StatelessWidget {
  final AdPlaceEnum adress;

  const TopIconRectAd(this.adress, {super.key});

  // Widget _buildOne(AdvertisementInfos ad) => Column(
  //       spacing: 5.5.w,
  //       mainAxisSize: MainAxisSize.min,
  //       children: [
  //         ImageView(
  //           ad.adImage ?? '',
  //           width: 61.w,
  //           height: 61.w,
  //           borderRadius: Styles.borderRadius.all(10.w),
  //         ),
  //         Text(
  //           ad.adName ?? '',
  //           style: TextStyle(color: COLOR.white, fontSize: 13.w),
  //         )
  //       ],
  //     ).onOpaqueTap(() => kAdjump(ad, ad.adId));

  @override
  Widget build(BuildContext context) {
    final ads = initSequenceAdvertisementInfo(adress);
    if (ads.isEmpty) return const SizedBox.shrink();
    return MarqueerAds(ads: ads);
    // return Wrap(
    //   spacing: 10.w,
    //   runSpacing: 10.w,
    //   children: ads.map(_buildOne).toList(),
    // );
  }
}
