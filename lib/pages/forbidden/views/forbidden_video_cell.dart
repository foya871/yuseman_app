import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/model/video_base_model.dart';
import 'package:yuseman_app/routes/routes.dart';
import 'package:yuseman_app/theme/color.dart';
import 'package:yuseman_app/assets/styles.dart';
import 'package:yuseman_app/components/image_view.dart';
import 'package:yuseman_app/utils/enum.dart';
import 'package:yuseman_app/utils/extension.dart';
import 'package:yuseman_app/generate/app_image_path.dart';

class ForbiddenVideoCell extends StatelessWidget {
  const ForbiddenVideoCell({super.key, required this.data});

  final VideoBaseModel data;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: <Widget>[
        ImageView(
          data.coverImg?[0] ?? '',
          width: 109.w,
          height: 151.w,
          borderRadius: Styles.borderRadius.s,
        ),
        Positioned(
          left: 0,
          right: 0,
          bottom: 20,
          child: Image.asset(
            AppImagePath.community_shadow,
            width: double.infinity,
            height: 34.w,
            fit: BoxFit.fill,
          ),
        ),
        Positioned(
          left: 0,
          right: 0,
          bottom: 25,
          child: Text(
            data.title ?? '',
            style: TextStyle(
              fontSize: 12.w,
              color: COLOR.white,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ).marginOnly(left: 5.w, right: 5.w),
        ),
        Positioned(
          top: 0,
          right: 0,
          child: data.videoType == VideoTypeValueEnum.VIP
              ? Image.asset(
                  AppImagePath.icon_vip,
                  width: 30.w,
                  height: 20.w,
                )
              : data.videoType == VideoTypeValueEnum.Pay
                  ? Container(
                      decoration: BoxDecoration(
                        borderRadius: Styles.borderRadius.diagonalRight(5.w),
                        color: COLOR.color_1a1d29_80,
                      ),
                      padding: EdgeInsets.symmetric(horizontal: 3.w),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Image.asset(
                            AppImagePath.icon_gold,
                            width: 12.5.w,
                            height: 12.5.w,
                          ),
                          SizedBox(width: 2.w),
                          Text(
                            '${data.price?.toStringAsShort()}',
                            style: TextStyle(
                              color: const Color(0xfffbe945),
                              fontSize: Styles.fontSize.s,
                            ),
                          ),
                          SizedBox(width: 3.w),
                        ],
                      ),
                    )
                  : const SizedBox.shrink(),
        ),
      ],
    ).onOpaqueTap(() {
      Get.toPlayVideo(videoId: data.videoId ?? 0);
    });
  }
}
