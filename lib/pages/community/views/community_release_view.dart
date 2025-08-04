import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/model/user/user_info_model.dart';
import 'package:yuseman_app/pages/community/views/community_release_page.dart';
import 'package:yuseman_app/services/user_service.dart';
import 'package:yuseman_app/generate/app_image_path.dart';
import 'package:yuseman_app/utils/extension.dart';

class CommunityReleaseView extends StatelessWidget {
  CommunityReleaseView({super.key});

  final us = Get.find<UserService>();

  UserInfo get user => us.user;

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      AppImagePath.community_release,
      width: 68.w,
      height: 69.w,
    ).marginOnly(right: 15.w, bottom: 81.w).onOpaqueTap(() {
      showModalBottomSheet(
          context: context,
          backgroundColor: Colors.transparent,
          builder: (BuildContext context) {
            return SizedBox(
              height: 180.w,
              child: Column(
                children: <Widget>[
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: <Widget>[
                      Image.asset(
                        AppImagePath.community_release_text,
                        width: (MediaQuery.of(context).size.width - 40) / 2,
                        height: 80.w,
                        fit: BoxFit.cover,
                      ).onOpaqueTap(() {
                        Navigator.pop(context);
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const CommunityReleasePage(
                              dataType: 1,
                            ),
                          ),
                        );
                      }),
                      Image.asset(
                        AppImagePath.community_release_video,
                        width: (MediaQuery.of(context).size.width - 40) / 2,
                        height: 80.w,
                        fit: BoxFit.cover,
                      ).onOpaqueTap(() {
                        Navigator.pop(context);
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const CommunityReleasePage(
                              dataType: 2,
                            ),
                          ),
                        );
                      }),
                    ],
                  ).marginOnly(left: 15.w, right: 15.w),
                  Image.asset(
                    AppImagePath.community_dialog_close,
                    width: 22.w,
                    height: 22.w,
                  ).marginOnly(top: 20.w).onOpaqueTap(() {
                    Navigator.pop(context);
                  }),
                ],
              ),
            );
          });
    });
  }
}
