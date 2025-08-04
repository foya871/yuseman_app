import 'package:yuseman_app/pages/community/views/community_bottom_cell.dart';
import 'package:yuseman_app/pages/community/views/community_picture_cell.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/model/community/community_model.dart';
import 'package:yuseman_app/routes/routes.dart';
import 'package:yuseman_app/theme/color.dart';
import 'package:yuseman_app/utils/extension.dart';
import 'package:yuseman_app/utils/utils.dart';
import 'package:yuseman_app/generate/app_image_path.dart';

class CommunityPersonCell extends StatelessWidget {
  final CommunityModel data;

  const CommunityPersonCell({
    super.key,
    required this.data,
  });

  @override
  Widget build(BuildContext context) {
    String contentText = data.contentText ?? '';
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Row(
          children: <Widget>[
            Image.asset(
              AppImagePath.community_person_label,
              width: 5.w,
              height: 14.w,
            ),
            Text(
              Utils.dateAgo(data.checkAt ?? ''),
              style: TextStyle(
                color: Colors.black,
                fontSize: 15.w,
                fontWeight: FontWeight.w500,
              ),
            ).marginOnly(left: 10.w),
          ],
        ),
        CommunityPictureCell(
          data: data,
          width: 111,
          height: 111,
          borderRadius: BorderRadius.circular(5),
        ).marginOnly(left: 15.w, top: 5.w, right: 15.w),
        contentText.isNotEmpty
            ? RichText(
                text: TextSpan(
                  style: TextStyle(
                    fontSize: 13.w,
                    color: COLOR.black,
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
                      text: data.contentText ?? '',
                    ),
                  ],
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ).marginOnly(left: 15.w, top: 5.w, right: 15.w)
            : const SizedBox.shrink(),
        CommunityBottomCell(
          data: data,
        ).marginOnly(left: 15.w, top: 5.w, right: 15.w),
      ],
    ).marginOnly(bottom: 15.w).onOpaqueTap(() {
      Get.toCommunityDetail(dynamicId: data.dynamicId ?? 0);
    });
  }
}
