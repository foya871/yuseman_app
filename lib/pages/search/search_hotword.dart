import 'package:yuseman_app/api/api.dart';
import 'package:yuseman_app/model/search/search_hot_model.dart';

import 'package:yuseman_app/pages/search/search_controller.dart';
import 'package:yuseman_app/routes/routes.dart';
import 'package:yuseman_app/theme/color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class SearchHotWord extends StatefulWidget {
  const SearchHotWord({
    super.key,
  });

  @override
  State<SearchHotWord> createState() => _SearchHotWord();
}

class _SearchHotWord extends State<SearchHotWord> {
  List<SearHotModel> hotTags = [];
  Future fetchAllTags() async {
    final r = await Api.getHotTag();
    if (r != null) {
      setState(() {
        hotTags = r;
      });
    }
  }

  @override
  void initState() {
    fetchAllTags();

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final searchvc = Get.find<SearchPageController>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          alignment: Alignment.centerLeft,
          margin: EdgeInsets.only(top: 20.w, bottom: 10.w),
          child: Text(
            '热门标签',
            style: TextStyle(
                color: Colors.black,
                fontSize: 15.w,
                fontWeight: FontWeight.w600),
          ),
        ),
        Wrap(
          spacing: 10.w,
          runSpacing: 10.w,
          alignment: WrapAlignment.start,
          children: hotTags
              .map((e) => GestureDetector(
                    onTap: () {
                      searchvc.addHistory(e.hotTitle!);
                      Get.toNamed(Routes.searchresult, arguments: {
                        'word': e.hotTitle,
                      });
                    },
                    child: Container(
                      padding:
                          EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.w),
                      decoration: BoxDecoration(
                          color: COLOR.hexColor('#f5f5f5'),
                          borderRadius: BorderRadius.circular(5.w)),
                      child: Text(
                        e.hotTitle!,
                        style: TextStyle(color: Colors.black, fontSize: 12.w),
                      ),
                    ),
                  ))
              .toList(),
        )
      ],
    );
  }
}
