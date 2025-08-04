/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-09-24 09:02:43
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2024-11-14 09:27:59
 * @FilePath: /yuseman_app/lib/src/views/search/search_history.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:yuseman_app/pages/search/search_controller.dart';

import 'package:yuseman_app/routes/routes.dart';

import 'package:yuseman_app/theme/color.dart';
import 'package:yuseman_app/utils/extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class SearchHistory extends StatefulWidget {
  const SearchHistory({
    super.key,
  });

  @override
  State<SearchHistory> createState() => _SearchHistory();
}

class _SearchHistory extends State<SearchHistory> {
  final searchvc = Get.find<SearchPageController>();

  void handleClear() {
    searchvc.clearHistory();
  }

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(padding: EdgeInsets.only(top: 20.w)),
        Flex(
          direction: Axis.horizontal,
          children: [
            Expanded(
                child: Text(
              '历史记录',
              style: TextStyle(
                  color: Colors.black,
                  fontSize: 15.w,
                  fontWeight: FontWeight.w600),
            )),
            GestureDetector(
              onTap: handleClear,
              child: Image.asset(
                'assets/search/ic_clean.png',
                width: 15.w,
              ),
            )
          ],
        ),
        Padding(padding: EdgeInsets.only(bottom: 10.w)),
        Obx(() {
          return Wrap(
            spacing: 10.w,
            runSpacing: 10.w,
            alignment: WrapAlignment.start,
            children: searchvc.history
                .map(
                  (e) => Container(
                    height: 30.w,
                    padding:
                        EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.w),
                    decoration: BoxDecoration(
                        color: COLOR.hexColor('#f5f5f5'),
                        borderRadius: BorderRadius.circular(5.w)),
                    child: Text(
                      e,
                      style: TextStyle(
                          color: COLOR.hexColor('#9f9f9f'), fontSize: 12.w),
                    ).onOpaqueTap(() {
                      searchvc.addHistory(e);
                      Get.toNamed(Routes.searchresult, arguments: {'word': e});
                    }),
                  ),
                )
                .toList(),
          );
        })
      ],
    );
  }
}
