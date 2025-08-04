import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/api/api.dart';
import 'package:yuseman_app/model/engagement/engagement_model.dart';
import 'package:yuseman_app/pages/engagement/views/engagement_cell.dart';
import 'package:yuseman_app/components/base_page/base_loading_widget.dart';
import 'package:yuseman_app/components/keep_alive_wrapper.dart';
import 'package:yuseman_app/components/no_more/no_data.dart';

class EngagementListPage extends StatefulWidget {
  const EngagementListPage({
    super.key,
    required this.dataType,
    required this.cityName,
  });

  final int dataType;
  final String cityName;

  @override
  State createState() => _EngagementListPageState();
}

class _EngagementListPageState extends State<EngagementListPage> {
  late int _page = 1;
  final _pageSize = 20;
  var engagementList = <EngagementModel>[];
  late String currentCity;
  var shouldShowDialog = false;

  Future<IndicatorResult> initListData(int page, int dataType) async {
    shouldShowDialog = true;
    List<EngagementModel>? result;
    if (dataType == 1 || dataType == 2 || dataType == 3) {
      result = await Api.getEngagementList(
          sortType: dataType,
          cityName: currentCity,
          page: _page,
          pageSize: _pageSize);
    }

    if (result == null) {
      setState(() {
        shouldShowDialog = false;
      });
      return IndicatorResult.fail;
    }

    setState(() {
      if (page == 1) {
        engagementList = result ?? [];
      } else {
        engagementList.addAll(result ?? []);
      }
      shouldShowDialog = false;
    });
    return IndicatorResult.success;
  }

  @override
  void initState() {
    super.initState();
    currentCity = widget.cityName;
    initListData(_page, widget.dataType);
  }

  @override
  void didUpdateWidget(covariant EngagementListPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.cityName != widget.cityName) {
      setState(() {
        currentCity = widget.cityName;
        _page = 1;
        initListData(_page, widget.dataType);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return KeepAliveWrapper(
      child: EasyRefresh(
        onRefresh: () async {
          _page = 1;
          return initListData(_page, widget.dataType);
        },
        onLoad: () async {
          _page++;
          return initListData(_page, widget.dataType);
        },
        child: shouldShowDialog != true
            ? ListView.builder(
                itemCount:
                    engagementList.isNotEmpty ? engagementList.length : 1,
                itemBuilder: (context, index) {
                  if (engagementList.isNotEmpty) {
                    return EngagementCell(
                      data: engagementList[index],
                    );
                  } else {
                    return const NoData().marginOnly(top: 150.w);
                  }
                })
            : const BaseLoadingWidget(),
      ),
    );
  }
}
