import 'package:yuseman_app/routes/routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/model/community/community_model.dart';
import 'package:yuseman_app/theme/color.dart';
import 'package:yuseman_app/assets/styles.dart';
import 'package:yuseman_app/utils/extension.dart';
import 'package:yuseman_app/pages/community/views/community_bottom_cell.dart';
import 'package:yuseman_app/pages/community/views/community_picture_cell.dart';
import 'package:yuseman_app/pages/community/views/community_top_cell.dart';
import 'package:yuseman_app/generate/app_image_path.dart';

class CommunityCell extends StatelessWidget {
  const CommunityCell({
    super.key,
    required this.data,
    this.isBlack,
  });

  final CommunityModel data;
  final bool? isBlack;

  @override
  Widget build(BuildContext context) {
    String contentText = data.contentText ?? '';
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        CommunityTopCell(
          data: data,
          isBlack: isBlack,
        ),
        Text(
          data.title ?? '',
          style: TextStyle(
            fontSize: 13.w,
            color: isBlack == true ? COLOR.white : COLOR.black,
          ),
        ).marginOnly(top: 5.w),
        CommunityPictureCell(
          data: data,
          width: 111,
          height: 111,
          borderRadius: BorderRadius.circular(5),
        ).marginOnly(top: 5.w),
        contentText.isNotEmpty
            ? RichText(
                text: TextSpan(
                  style: TextStyle(
                    fontSize: 13.w,
                    color: isBlack == true ? COLOR.white : COLOR.black,
                    height: 1.6,
                  ),
                  children: <InlineSpan>[
                    WidgetSpan(
                      child: data.featured == true
                          ? Image.asset(
                              AppImagePath.community_featured,
                              width: 30.w,
                              height: 17.w,
                            ).marginOnly(right: 5.w)
                          : const SizedBox.shrink(),
                    ),
                    TextSpan(
                      text: contentText.trim(),
                    ),
                  ],
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ).marginOnly(top: 5.w)
            : const SizedBox.shrink(),
        CommunityBottomCell(
          data: data,
        ).marginOnly(top: 5.w),
        if (data.notPass != null && data.notPass!.isNotEmpty)
          Container(
            margin: EdgeInsets.only(top: 8.w),
            width: 345.w,
            padding: EdgeInsets.all(15.w),
            decoration: BoxDecoration(
                color: COLOR.color_f5f5f5,
                borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(5.w),
                    bottomRight: Radius.circular(5.w))),
            child: Text(
              "${data.notPass}",
              style: kTextStyle(COLOR.color_1a1d29, fontsize: 14.w),
            ),
          )
      ],
    ).marginOnly(left: 15.w, right: 15.w, bottom: 20.w).onOpaqueTap(() {
      if (isBlack == true) {
        Get.toForbiddenCommunityDetail(dynamicId: data.dynamicId ?? 0);
      } else {
        Get.toCommunityDetail(dynamicId: data.dynamicId ?? 0);
      }
    });
  }
}
