import 'package:yuseman_app/components/circle_image.dart';
import 'package:yuseman_app/model/advertisements/ad_resp_model.dart';
import 'package:yuseman_app/utils/ad_jump.dart';
import 'package:yuseman_app/theme/color.dart';
import 'package:yuseman_app/utils/extension.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_utils/src/extensions/widget_extensions.dart';

class CommunityAdCell extends StatelessWidget {
  const CommunityAdCell({super.key, required this.data});

  final AdvertisementInfos data;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: <Widget>[
        CircleImage.network(
          data.adImage ?? '',
          size: 64.w,
        ),
        Text(
          data.adName ?? '',
          style: TextStyle(
            color: COLOR.color_333333,
            fontSize: 14.w,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ).marginOnly(top: 8.h),
      ],
    ).onOpaqueTap(() {
      kAdjump(data, data.adId);
    });
  }
}
