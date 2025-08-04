import 'package:yuseman_app/pages/community/controllers/community_release_page_controller.dart';
import 'package:yuseman_app/components/video_upload/video_upload.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class CommunityReleaseVideoView extends StatelessWidget {
  const CommunityReleaseVideoView({
    super.key,
    required this.controller,
  });

  final CommunityReleasePageController controller;

  void success(Map map) {
    controller.addVideo(map);
  }

  @override
  Widget build(BuildContext context) {
    return VideoUpload(
      success: (v) {
        success(v);
      },
    ).marginOnly(top: 5.w);
  }
}
