import 'package:yuseman_app/api/api.dart';
import 'package:yuseman_app/model/community/community_model.dart';
import 'package:yuseman_app/components/keep_alive_wrapper.dart';
import 'package:yuseman_app/components/no_more/no_data.dart';
import 'package:yuseman_app/pages/community/views/community_cell.dart';
import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class ForbiddenCommunityListPage extends StatefulWidget {
  const ForbiddenCommunityListPage({
    super.key,
    required this.topic,
  });

  final String topic;

  @override
  State createState() {
    return _ForbiddenCommunityListPageState();
  }
}

class _ForbiddenCommunityListPageState
    extends State<ForbiddenCommunityListPage> {
  late int _page = 1;
  final _pageSize = 10;
  var communityList = <CommunityModel>[];
  var shouldShowDialog = false;

  Future<IndicatorResult> initListData(int page) async {
    shouldShowDialog = true;
    final result = await Api.getForbiddenDynamicList(
      topic: widget.topic,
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
    initListData(_page);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return KeepAliveWrapper(
      child: EasyRefresh(
        onRefresh: () async {
          _page = 1;
          return initListData(_page);
        },
        onLoad: () async {
          _page++;
          return initListData(_page);
        },
        child: ListView.builder(
            padding: EdgeInsets.zero,
            itemCount: communityList.isNotEmpty ? communityList.length : 1,
            itemBuilder: (context, index) {
              if (communityList.isNotEmpty) {
                return CommunityCell(
                  data: communityList[index],
                  isBlack: true,
                );
              } else {
                return const NoData().marginOnly(top: 150.w);
              }
            }).marginOnly(top: 10.w),
      ),
    );
  }
}
