import 'package:yuseman_app/model/community/topic_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yuseman_app/pages/community/controllers/community_release_page_controller.dart';
import 'package:yuseman_app/theme/color.dart';
import 'package:yuseman_app/generate/app_image_path.dart';
import 'package:yuseman_app/utils/extension.dart';

class TopicLabelCell extends StatelessWidget {
  const TopicLabelCell(
      {super.key, required this.data, required this.controller});

  final TopicModel data;
  final CommunityReleasePageController controller;

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.topRight,
      children: <Widget>[
        Container(
          width: 82.w,
          height: 40.w,
          decoration: BoxDecoration(
            color:
                data.selected == true ? COLOR.color_ff813e : COLOR.color_f5f5f5,
            borderRadius: BorderRadius.circular(5),
          ),
          child: Center(
            child: Text(
              '#${data.name}',
              style: TextStyle(
                color: data.selected == true ? COLOR.white : COLOR.color_a0a0a0,
                fontSize: 14.w,
              ),
            ),
          ),
        ),
        data.selected == true
            ? Image.asset(
                AppImagePath.community_delete,
                width: 12.w,
                height: 12.w,
              ).onOpaqueTap(() {
                controller.deleteTopic(data);
              })
            : const SizedBox.shrink(),
      ],
    );
  }
}
