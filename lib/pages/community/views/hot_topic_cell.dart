import 'package:yuseman_app/generate/app_image_path.dart';
import 'package:yuseman_app/assets/styles.dart';
import 'package:yuseman_app/components/image_view.dart';
import 'package:yuseman_app/model/community/community_topic_model.dart';
import 'package:yuseman_app/routes/routes.dart';
import 'package:yuseman_app/theme/color.dart';
import 'package:yuseman_app/utils/extension.dart';
import 'package:yuseman_app/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class HotTopicCell extends StatelessWidget {
  final CommunityTopicModel data;

  const HotTopicCell({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: <Widget>[
        ImageView(
          data.logo ?? '',
          width: 108.w,
          height: 50.w,
          borderRadius: Styles.borderRaidus.xs,
        ),
        Image.asset(
          AppImagePath.community_topic_shadow,
          width: 108.w,
          height: 50.w,
        ),
        Column(
          children: <Widget>[
            Text(
              '#${data.name}',
              style: TextStyle(
                color: COLOR.white,
                fontSize: 13.w,
                fontWeight: FontWeight.w500,
              ),
            ),
            Text(
              '${Utils.numFmtCh(data.postNum ?? 0)}个帖子',
              style: TextStyle(
                color: COLOR.color_cecece,
                fontSize: 12.w,
              ),
            ),
          ],
        ),
      ],
    ).onOpaqueTap(() {
      Get.toTopicDetail(
        name: data.name ?? '',
      );
    });
  }
}
