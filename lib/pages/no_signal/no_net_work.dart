import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:yuseman_app/assets/styles.dart';

class NoNetWork extends StatelessWidget {
  const NoNetWork({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.wifi_off,
              color: Colors.grey,
              size: 40.w,
            ),
            SizedBox(height: 10.w),
            Text(
              '断网了!!!\n'
              '请确认您的网络是否正常',
              textAlign: TextAlign.center,
              style: TextStyle(color: Styles.color.greyWhiteText),
            ),
          ],
        ),
      ),
    );
  }
}
