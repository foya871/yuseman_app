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

class SearchCommunityListPage extends StatefulWidget {
  const SearchCommunityListPage({
    super.key,
    required this.searchWord,
  });

  final String searchWord;

  @override
  State createState() => _SearchCommunityListPageState();
}

class _SearchCommunityListPageState extends State<SearchCommunityListPage> {
  late int _page = 1;
  final _pageSize = 20;
  var communityList = <CommunityModel>[];
  late String currentWord;
  var shouldShowDialog = false;

  Future<IndicatorResult> initListData(int page) async {
    shouldShowDialog = true;
    final result = await Api.keyWord(
      searchWord: currentWord,
      searchType: 5,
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
        communityList = result.dynamicList ?? [];
      } else {
        communityList.addAll(result.dynamicList ?? []);
      }
      shouldShowDialog = false;
    });
    return IndicatorResult.success;
  }

  @override
  void initState() {
    super.initState();
    currentWord = widget.searchWord;
    initListData(_page);
  }

  @override
  void didUpdateWidget(covariant SearchCommunityListPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.searchWord != widget.searchWord) {
      setState(() {
        currentWord = widget.searchWord;
        _page = 1;
        initListData(_page);
      });
    }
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
              ).marginOnly(top: 15.w)
            : const BaseLoadingWidget(),
      ),
    );
  }
}
