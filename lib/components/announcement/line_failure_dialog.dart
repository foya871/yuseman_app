import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:yuseman_app/theme/color.dart';
import 'package:yuseman_app/generate/app_image_path.dart';
import 'package:yuseman_app/utils/ad_jump.dart';
import 'package:yuseman_app/utils/app_utils.dart';

showLineFailureDialog(
    String email, String customerServiceAddress, List<String> domain) {
  return Container(
    width: 286.w,
    height: 385.w,
    padding: EdgeInsets.symmetric(horizontal: 20.w),
    decoration: BoxDecoration(
      image: const DecorationImage(
        image: AssetImage(AppImagePath.line_failure_bg),
        fit: BoxFit.fill,
      ),
      borderRadius: BorderRadius.circular(18.w),
    ),
    alignment: Alignment.center,
    child: Column(
      children: [
        SizedBox(height: 15.w),
        Text(
          "温馨提示",
          style: TextStyle(
            color: COLOR.white,
            fontSize: 18.w,
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 30.w),
        Expanded(
          child: SingleChildScrollView(
            child: Text.rich(
              TextSpan(
                text: 'APP线路检测失败\n\n',
                style: TextStyle(fontSize: 15.w, color: COLOR.white),
                children: <TextSpan>[
                  TextSpan(
                    text: '解决方案：\n'
                        '1.请检测您的网络是否正常，手机是否开了VPN或3分钟后再尝试访问；\n'
                        '2.请联系在线客服或发送任意消息到邮箱获取最新地址，邮箱：',
                    style: TextStyle(
                      fontSize: 14.w,
                      color: COLOR.white,
                    ),
                  ),
                  TextSpan(
                    text: email,
                    style: TextStyle(
                      fontSize: 14.w,
                      color: COLOR.hexColor("#ffb102"),
                    ),
                    recognizer: TapGestureRecognizer()
                      ..onTap = () {
                        AppUtils.copyToClipboard(email);
                      },
                  ),
                  TextSpan(
                    text: '\n3.请到官网下载最新版，官网地址：',
                    style: TextStyle(
                      fontSize: 14.w,
                      color: COLOR.white,
                    ),
                  ),
                  // for (int index = 0; index < domain.length; index++)
                  if (domain.isNotEmpty)
                    TextSpan(
                      text: domain[0] ?? "",
                      style: TextStyle(
                        fontSize: 14.w,
                        color: COLOR.hexColor("#ffb102"),
                      ),
                      recognizer: TapGestureRecognizer()
                        ..onTap = () {
                          jumpExternalAddress(domain[0], null);
                        },
                    ),
                ],
              ),
            ),
          ),
        ),
        Row(
          children: [
            Expanded(
              flex: 1,
              child: InkWell(
                onTap: () {
                  kOnLineService(onLineServiceUrl: customerServiceAddress);
                },
                child: _buildButton("联系客服"),
              ),
            ),
            SizedBox(width: 20.w),
            Expanded(
              flex: 1,
              child: InkWell(
                onTap: () {
                  if (domain.isEmpty) {
                    return;
                  }
                  if (domain.length > 1) {
                    jumpExternalAddress(domain[1], null);
                  } else {
                    jumpExternalAddress(domain[0], null);
                  }
                },
                child: _buildButton("前往官网"),
              ),
            ),
          ],
        ),
        SizedBox(height: 20.w),
      ],
    ),
  );
}

Widget _buildButton(String text) {
  return Container(
    width: double.infinity,
    height: 37,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(19.w),
      color: COLOR.hexColor("#dd0202"),
      border: Border.all(color: COLOR.hexColor("#dd0202"), width: 1.w),
    ),
    alignment: Alignment.center,
    child: Text(
      text,
      style: TextStyle(
        color: COLOR.white,
        fontSize: 16.w,
      ),
      maxLines: 1,
    ),
  );
}
