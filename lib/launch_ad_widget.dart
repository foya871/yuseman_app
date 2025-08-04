import 'dart:async';
import 'package:collection/collection.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/routes/routes.dart';
import 'package:yuseman_app/utils/extension.dart';
import 'model/advertisements/ad_resp_model.dart';
import 'services/storage_service.dart';
import 'package:yuseman_app/assets/assets.dart';
import 'package:yuseman_app/assets/styles.dart';
import 'package:yuseman_app/components/easy_button.dart';
import 'package:yuseman_app/components/easy_toast.dart';
import 'package:yuseman_app/components/image_view.dart';
import 'package:yuseman_app/utils/ad_jump.dart';
import 'package:yuseman_app/utils/enum.dart';
import 'package:yuseman_app/utils/initAdvertisementInfo.dart';
import 'package:yuseman_app/utils/safe_state.dart';
import 'env/environment_service.dart';

class LuanchAdWidget extends StatefulWidget {
  const LuanchAdWidget({super.key});

  @override
  State<StatefulWidget> createState() => _State();
}

class _State extends SafeState<LuanchAdWidget> {
  late Timer _timer;
  int _currentTimer = 5;
  List<AdvertisementInfos> ads = [];

  @override
  void initState() {
    initService();
    super.initState();
  }

  void initService() async {
    ads = initSequenceAdvertisementInfo(AdPlaceNameEnum.START);
    _timer = Timer.periodic(
      const Duration(seconds: 1),
      (timer) {
        if (_currentTimer == 0) return;
        setState(() {
          if (_currentTimer > 0) {
            _currentTimer -= 1;
          }
        });
      },
    );
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  Widget _buildAds() {
    if (ads.isEmpty) {
      return Positioned.fill(
        child: Image.asset(
          Assets.splash,
          width: Get.width,
          height: Get.height,
          fit: BoxFit.fill,
        ),
      );
    }
    var itemH = Get.height;
    final adLength = ads.length;
    if (adLength > 1) itemH = (Get.height - 5.w * (adLength - 1)) / adLength;
    final placeHolder = adLength == 1 ? Assets.splash : Assets.placeholer;
    return Positioned.fill(
        child: Column(
      children: ads
          .mapIndexed(
            (index, e) => ImageView(
              ads[index].adImage ?? '',
              width: Get.width,
              height: itemH,
              fit: BoxFit.fill,
              defaultPlace: placeHolder,
            )
                .onTap(() => kAdjump(ads[index], ads[index].adId))
                .marginBottom(index == adLength - 1 ? 0 : 5.w),
          )
          .toList(),
    ));
  }

  void _tapJumpAction() async {
    if (_currentTimer == 0) {
      final hasToken = Get.find<StorageService>().token?.isNotEmpty;
      if (GetPlatform.isWeb) {
        if (hasToken == false) {
          EasyToast.show("初始化失败,请退出重试!");
          return;
        }
      } else {
        if (hasToken == false || Environment.androidiOSAPI.isEmpty) {
          EasyToast.show("初始化失败,请退出重试!");
          return;
        }
      }
      Get.offHome();
    }
  }

  Widget _buildBtn() {
    final fail = !GetPlatform.isWeb && Environment.androidiOSAPI.isEmpty;
    if (fail) return const SizedBox.shrink();
    final txt = _currentTimer > 0 ? '$_currentTimer' : '跳过';
    return Positioned(
      right: 15.w,
      top: kIsWeb ? 25.w : 60.w,
      child: EasyButton(
        txt,
        textStyle: kTextStyle(
          Colors.white,
          fontsize: 16.w,
          weight: FontWeight.bold,
        ),
        width: 90.w,
        height: 35.w,
        borderRadius: BorderRadius.circular(17.5.w),
        backgroundColor: const Color.fromRGBO(0, 0, 0, 0.7),
        onTap: _tapJumpAction,
      ),
    );
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        body: SizedBox.expand(
          child: Stack(
            children: [
              _buildAds(),
              _buildBtn(),
            ],
          ),
        ),
      );
}
