import 'package:easy_refresh/easy_refresh.dart';
import 'package:yuseman_app/api/api.dart';
import 'package:yuseman_app/model/blogger/blogger_models.dart';
import 'package:yuseman_app/model/community/community_model.dart';
import 'package:yuseman_app/pages/community/views/community_cell.dart';
import 'package:yuseman_app/routes/routes.dart';
import 'package:yuseman_app/theme/color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/components/base_page/base_loading_widget.dart';
import 'package:yuseman_app/components/circle_image.dart';
import 'package:yuseman_app/components/keep_alive_wrapper.dart';
import 'package:yuseman_app/components/no_more/no_data.dart';
import 'package:yuseman_app/utils/extension.dart';
import 'package:yuseman_app/generate/app_image_path.dart';

class CommunityAttentionPage extends StatefulWidget {
  const CommunityAttentionPage({
    super.key,
    required this.classifyId,
  });

  final int classifyId;

  @override
  State createState() => _CommunityAttentionPageState();
}

class _CommunityAttentionPageState extends State<CommunityAttentionPage> {
  late int _page = 1;
  final _pageSize = 20;
  var communityList = <CommunityModel>[];
  var bloggers = <BloggerModel>[];
  var shouldShowDialog = false;

  Future getBloggers() async {
    final result = await Api.getHotUserList(page: 1, pageSize: 10);

    if (result != null) {
      setState(() {
        bloggers.addAll(result);
      });
    }
  }

  Future<IndicatorResult> initListData(int page) async {
    shouldShowDialog = true;
    final result = await Api.getAttentionDynamicList(
      classifyId: widget.classifyId,
      page: page,
      pageSize: _pageSize,
    );

    if (result == null) {
      setState(() {
        shouldShowDialog = false;
      });
      return IndicatorResult.fail;
    }

    setState(() {
      if (page == 1) {
        communityList = result;
      } else {
        communityList.addAll(result);
      }
      shouldShowDialog = false;
    });
    return IndicatorResult.success;
  }

  @override
  void initState() {
    getBloggers();
    initListData(_page);
    super.initState();
  }

  Widget _buildHead() {
    return Column(
      children: <Widget>[
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            Text(
              '热门涩友',
              style: TextStyle(
                color: COLOR.black,
                fontSize: 15.w,
                fontWeight: FontWeight.w600,
              ),
            ),
            Row(
              children: <Widget>[
                Text(
                  '更多',
                  style: TextStyle(
                    color: COLOR.color_9f9f9f,
                    fontSize: 11.w,
                  ),
                ),
                Icon(
                  Icons.arrow_forward_ios,
                  size: 10,
                  weight: 6.w,
                  color: COLOR.color_9f9f9f,
                ),
              ],
            ).onOpaqueTap(() {
              Get.toNamed(Routes.bloggerList);
            })
          ],
        ).marginOnly(left: 15.w, top: 15.w, right: 15.w, bottom: 10.w),
        SizedBox(
          height: 125.w,
          child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: bloggers.length,
              itemBuilder: (_, index) {
                return Column(
                  children: <Widget>[
                    Stack(
                      alignment: Alignment.bottomRight,
                      children: <Widget>[
                        CircleImage.network(
                          bloggers[index].logo ?? '',
                          size: 80.w,
                        ),
                        Image.asset(
                          AppImagePath.blogger_certification,
                          width: 20.w,
                          height: 20.w,
                        ),
                      ],
                    ),
                    Text(
                      bloggers[index].nickName ?? '',
                      style: TextStyle(
                        color: COLOR.black,
                        fontSize: 13.w,
                        fontWeight: FontWeight.w500,
                      ),
                    ).marginOnly(top: 5.w),
                    Text(
                      '${bloggers[index].dynNum ?? 0}部作品',
                      style: TextStyle(
                        color: COLOR.color_5c1bc2,
                        fontSize: 13.w,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ).marginOnly(right: 10.w).onOpaqueTap(() {
                  Get.toBloggerDetail(userId: bloggers[index].userId ?? 0);
                });
              }),
        ).marginOnly(left: 15.w),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return KeepAliveWrapper(
      child: Container(
        height: MediaQuery.of(context).size.height,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(15.w),
            topRight: Radius.circular(15.w),
          ),
        ),
        child: NestedScrollView(
          headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
            return <Widget>[
              _buildHead().sliver,
            ];
          },
          body: EasyRefresh(
            onRefresh: () async {
              _page = 1;
              return initListData(_page);
            },
            onLoad: () async {
              _page++;
              return initListData(_page);
            },
            child: shouldShowDialog != true
                ? ListView.builder(
                    itemCount:
                        communityList.isNotEmpty ? communityList.length : 1,
                    itemBuilder: (context, index) {
                      if (communityList.isNotEmpty) {
                        return CommunityCell(
                          data: communityList[index],
                        );
                      } else {
                        return const NoData().marginOnly(top: 150.w);
                      }
                    }).marginOnly(top: 15.w)
                : const BaseLoadingWidget(),
          ),
        ),
      ).marginOnly(top: 5.w),
    );
  }
}
