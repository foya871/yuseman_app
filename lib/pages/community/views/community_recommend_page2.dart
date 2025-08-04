import 'package:yuseman_app/pages/community/controllers/community_recommend_page_controller.dart';
import 'package:yuseman_app/pages/community/views/community_list_page.dart';
import 'package:yuseman_app/pages/community/views/community_release_view.dart';
import 'package:yuseman_app/components/ad_banner/ad_banner.dart';
import 'package:yuseman_app/utils/enum.dart';
import 'package:yuseman_app/utils/extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class CommunityRecommendPage2 extends StatelessWidget {
  CommunityRecommendPage2({
    super.key,
    required this.classifyId,
  });

  final int classifyId;

  final controller = Get.put(CommunityRecommendPageController());

  Widget _buildBody() {
    return Container(
      height: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(15.w),
          topRight: Radius.circular(15.w),
        ),
      ),
      child: CommunityListPage(
        dataType: 9,
        classifyId: classifyId,
      ).marginOnly(top: 15.w),
    ).marginOnly(top: 15.w);
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.bottomRight,
      children: <Widget>[
        NestedScrollView(
          headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
            return <Widget>[
              const AdBanner(adress: AdPlaceNameEnum.INDEXBANNER)
                  .marginOnly(left: 15.w, right: 15.w)
                  .sliver,
            ];
          },
          body: _buildBody(),
        ),
        CommunityReleaseView(),
      ],
    );
  }
}
