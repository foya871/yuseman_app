import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/components/get_builder.dart';

import 'package:yuseman_app/assets/styles.dart';
import 'package:yuseman_app/utils/extension.dart';
import 'package:yuseman_app/generate/app_image_path.dart';
import 'package:yuseman_app/theme/color.dart';
import '../../player/views/av_change_line_pop.dart';
import 'short_video_player_controller.dart';

class ShortVPSelectLineCell extends StatefulWidget {
  final ShortVideoPlayType type;
  const ShortVPSelectLineCell(this.type, {super.key});

  @override
  State<StatefulWidget> createState() => _State();
}

class _State extends State<ShortVPSelectLineCell> {
  ///线路切换
  _chooseLineAction(ShortVideoPlayerController _) {
    if (_.lines.isEmpty) return;
    Get.bottomSheet(
      AvChangeLinePop(
        items: _.lines,
        current: _.currentVideo!.cdnRes,
        tap: (line) {
          _.changeLine(line);
        },
      ),
    );
  }

  Widget _buildBody(ShortVideoPlayerController _) {
    final hasCdn = _.currentVideo?.cdnRes != null;
    if (!hasCdn) return const SizedBox.shrink();
    final line = _.currentVideo!.cdnRes!.line ?? '';
    return Container(
      width: 90.w,
      height: 30.w,
      decoration: BoxDecoration(
          color: COLOR.white.withOpacity(0.5),
          borderRadius: BorderRadius.circular(15.w)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            line,
            style: kTextStyle(
              COLOR.white,
              fontsize: 14.w,
              weight: FontWeight.w600,
            ),
          ),
          SizedBox(width: 3.w),
          Image.asset(AppImagePath.short_line_arrow_down,
              width: 7.w, height: 5.5.w)
        ],
      ),
    ).onTap(() => _chooseLineAction(_));
  }

  @override
  Widget build(BuildContext context) {
    return NoAutoRemoveGetBuilder<ShortVideoPlayerController>(
      tag: widget.type,
      id: widget.type,
      builder: (_) => _buildBody(_),
    );
  }
}
