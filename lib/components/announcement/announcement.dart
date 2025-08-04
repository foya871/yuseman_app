/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-08-28 10:02:57
 * @LastEditors: wdz
 * @LastEditTime: 2025-06-19 15:07:04
 * @FilePath: /yuseman_app/lib/common/components/announcement/announcement.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */

import 'package:collection/collection.dart';
// import 'package:get/get.dart';
import 'package:yuseman_app/components/announcement/version_update_box.dart';
// import 'package:yuseman_app/components/easy_toast.dart';
import 'package:yuseman_app/utils/enum.dart';
import 'package:yuseman_app/utils/initAdvertisementInfo.dart';
// import 'package:yuseman_app/generate/app_image_path.dart';

// import 'package:yuseman_app/components/image_view.dart';

import 'package:yuseman_app/http/api_service.dart';
import 'package:yuseman_app/model/activity/activity_model.dart';
import 'package:yuseman_app/model/announcement/announcement.dart';
import 'package:yuseman_app/model/announcement/home_activity.dart';

// import 'package:yuseman_app/utils/ad_jump.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
// import 'package:yuseman_app/utils/extension.dart';
import '../../../api/api.dart';
import '../../../model/advertisements/app_update.dart';
import '../../utils/logger.dart';
import 'notice_box.dart';
import 'open_screen_ads.dart';
import 'vertical_group_ads.dart';

void showAllEntranceAds(
    {bool? justBullet = false, VoidCallback? dismissAction}) async {
  ValueNotifier<int> currentIndex = ValueNotifier(0);
  List<Widget> toastList = [];
  AppUpdateModel;

  // ignore: no_leading_underscores_for_local_identifiers
  void _dismissOrNextAction() {
    if (currentIndex.value == toastList.length - 1) {
      SmartDialog.dismiss();
      if (justBullet == true) {
        dismissAction?.call();
      }
    } else {
      currentIndex.value += 1;
    }
  }

  // ignore: no_leading_underscores_for_local_identifiers

  // ignore: no_leading_underscores_for_local_identifiers
  // Widget _buildActivityAd(ActivityModel activity) {
  //   return Container(
  //     width: 200.w,
  //     height: 350.w,
  //     alignment: Alignment.center,
  //     child: Column(
  //       children: [
  //         ValueListenableBuilder(
  //           valueListenable: currentIndex,
  //           builder: (context, value, index) {
  //             return ImageView(
  //               activity.coverPicture ?? '',
  //               width: 200.w,
  //               height: 250.w,
  //               fit: BoxFit.fill,
  //             ).onTap(() => kAdjump(activity.actUrl, activity.actId));
  //           },
  //         ),
  //         20.verticalSpaceFromWidth,
  //         Image.asset(AppImagePath.ann_close, width: 25.w)
  //             .onTap(_dismissOrNextAction),
  //       ],
  //     ),
  //   );
  // }

  ///系统更新
  AppUpdateModel? versionModel;
  if (!kIsWeb && justBullet == false) {
    versionModel = await Api.checkVersion();
    // versionModel = AppUpdateModel.test();
    logger.d('update:${versionModel != null}');
    if (versionModel != null && versionModel.hasNewVersion == true) {
      toastList.add(
        VersionUpdateBox(
          model: versionModel,
          dismiss: _dismissOrNextAction,
        ),
      );
    }
  }
  //公告
  if (justBullet == false) {
    final model = await httpInstance.get<AnnouncementModel>(
        url: 'sys/ann', complete: AnnouncementModel.fromJson);
    // final model = AnnouncementModel.test();
    if (model != null) {
      toastList.add(
        NoticeBox(
          model: model,
          dismiss: _dismissOrNextAction,
        ),
      );
    }
  }

  ///开屏广告
  if (justBullet == false) {
    final models =
        initSequenceAdvertisementInfo(AdPlaceNameEnum.INDEX_POP_ICON);
    if (models.isNotEmpty) {
      toastList.add(
        OpenScreenAds(
          models: models,
          dismiss: _dismissOrNextAction,
        ),
      );
    }
  }

  //活动
  HomeActivityModel? resp = await httpInstance.get<HomeActivityModel>(
      url: 'activity/indexActs', complete: HomeActivityModel.fromJson);
  final List<ActivityModel> actList = resp?.actList ?? [];

  if (resp != null) {
    /// 活动数组
    if (actList.isNotEmpty) {
      final items = actList.slices(3);
      if (items.isNotEmpty) {
        for (List<ActivityModel> arr in items) {
          toastList.add(
            VerticalGroupAds(
              models: arr,
              dismiss: _dismissOrNextAction,
            ),
          );
        }
      }
    }

    ///固定悬浮活动
    // if (resp.act != null) {
    //   toastList.add(_buildActivityAd(resp.act!));
    // }
  }

  // ignore: no_leading_underscores_for_local_identifiers
  _showAdsSequence({
    bool clickMaskDismiss = false,
  }) async {
    SmartDialog.show(
        maskColor: const Color.fromRGBO(0, 0, 0, 0.5),
        builder: (_) {
          return ValueListenableBuilder(
              valueListenable: currentIndex,
              builder: (context, value, child) {
                return toastList[value];
              });
        },
        clickMaskDismiss: clickMaskDismiss,
        onMask: () {
          final androidForceUpdate = !kIsWeb &&
              versionModel != null &&
              versionModel.hasNewVersion == true &&
              versionModel.isForceUpdate == true;
          if (androidForceUpdate) return;
          _dismissOrNextAction();
        });
  }

  if (toastList.isEmpty) return;
  await _showAdsSequence();
}
