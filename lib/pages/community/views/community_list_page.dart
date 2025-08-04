import 'package:yuseman_app/api/api.dart';
import 'package:yuseman_app/model/community/community_model.dart';
import 'package:yuseman_app/components/base_page/base_loading_widget.dart';
import 'package:yuseman_app/components/keep_alive_wrapper.dart';
import 'package:yuseman_app/components/no_more/no_data.dart';
import 'package:yuseman_app/pages/community/views/community_cell.dart';
import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class CommunityListPage extends StatefulWidget {
  const CommunityListPage({
    super.key,
    required this.dataType,
    this.isRecommend,
    this.topic,
    this.classifyId,
  });

  final int dataType;
  final bool? isRecommend;
  final String? topic;
  final int? classifyId;

  @override
  State createState() => _CommunityListPageState();
}

class _CommunityListPageState extends State<CommunityListPage> {
  late int _page = 1;
  final _pageSize = 20;
  var communityList = <CommunityModel>[];
  late String currentWord;
  var shouldShowDialog = false;

  Future<IndicatorResult> initListData(
      int page, int dataType, bool? isRecommend, String? topic) async {
    shouldShowDialog = true;
    List<CommunityModel>? result;
    if (isRecommend == true) {
      result = await Api.getRecommendDynamicList(
        classifyId: widget.classifyId ?? 0,
        loadType: dataType,
        page: page,
        pageSize: _pageSize,
      );
    } else {
      if (dataType == 5 || dataType == 6 || dataType == 7 || dataType == 8) {
        int type = 1;
        if (dataType == 5) {
          type = 1;
        } else if (dataType == 6) {
          type = 2;
        } else if (dataType == 7) {
          type = 3;
        } else if (dataType == 8) {
          type = 4;
        }
        result = await Api.getTopicDynamicList(
          topic: widget.topic ?? '',
          loadType: type,
          page: page,
          pageSize: _pageSize,
        );
      } else if (dataType == 9) {
        result = await Api.getRecommendDynamicList2(
          classifyId: widget.classifyId ?? 0,
          page: page,
          pageSize: _pageSize,
        );
      }
    }

    if (result == null) {
      setState(() {
        shouldShowDialog = false;
      });
      return IndicatorResult.fail;
    }

    setState(() {
      if (page == 1) {
        communityList = result ?? [];
      } else {
        communityList.addAll(result ?? []);
      }
      shouldShowDialog = false;
    });
    return IndicatorResult.success;
  }

  @override
  void initState() {
    super.initState();
    initListData(_page, widget.dataType, widget.isRecommend, widget.topic);
  }

  @override
  Widget build(BuildContext context) {
    return KeepAliveWrapper(
      child: EasyRefresh(
        onRefresh: () async {
          _page = 1;
          return initListData(
              _page, widget.dataType, widget.isRecommend, widget.topic);
        },
        onLoad: () async {
          _page++;
          return initListData(
              _page, widget.dataType, widget.isRecommend, widget.topic);
        },
        child: shouldShowDialog != true
            ? ListView.builder(
                padding: EdgeInsets.zero,
                itemCount: communityList.isNotEmpty ? communityList.length : 1,
                itemBuilder: (context, index) {
                  if (communityList.isNotEmpty) {
                    return CommunityCell(
                      data: communityList[index],
                    );
                  } else {
                    return const NoData().marginOnly(top: 150.w);
                  }
                },
              )
            : const BaseLoadingWidget(),
      ),
    );
  }
}
