import 'package:yuseman_app/model/comic_cell_model/comic_cell_model.dart';
// import 'package:yuseman_app/routes/routes_parameters_jump.dart';
import 'package:yuseman_app/components/comic_cell/comic_cell.dart';
import 'package:yuseman_app/components/keep_alive_wrapper.dart';
import 'package:yuseman_app/components/no_more/no_data.dart';
import 'package:yuseman_app/components/no_more/no_more.dart';
import 'package:yuseman_app/http/api_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import 'controller.dart';

class _ComicList extends StatefulWidget {
  const _ComicList({super.key, required this.orderType, required this.classId});

  final int orderType;
  final int classId;

  @override
  State<_ComicList> createState() => __ComicListState();
}

class __ComicListState extends State<_ComicList> {
  final _pageSize = 48;

  final PagingController<int, ComicCellModel> _pagingController =
      PagingController(firstPageKey: 1);

  @override
  void initState() {
    super.initState();
    _pagingController.addPageRequestListener((pageKey) {
      if (widget.orderType == 3) {
        _initListDataByLike(pageKey);
      } else {
        _initListData(pageKey);
      }
    });
  }

  Future _initListDataByLike(int pageKey) async {
    final queryMap = {
      'pageSize': _pageSize,
      'page': pageKey,
      'classId': widget.classId,
    };

    final result = await httpInstance.get<ComicCellModel>(
        url: Get.find<ComicListByClassifyController>().getUrl(widget.orderType),
        queryMap: queryMap,
        complete: ComicCellModel.fromJson);

    final isLastPage = result.length < _pageSize;
    if (isLastPage) {
      _pagingController.appendLastPage(result);
    } else {
      final nextPageKey = pageKey + 1;
      _pagingController.appendPage(result, nextPageKey as int?);
    }
  }

  Future _initListData(int pageKey) async {
    final result = await httpInstance.post<ComicCellModel>(
        url: Get.find<ComicListByClassifyController>().getUrl(widget.orderType),
        body: {
          'pageSize': _pageSize,
          'page': pageKey,
          'classId': widget.classId,
          'orderType': widget.orderType,
        },
        complete: ComicCellModel.fromJson);

    final isLastPage = result.length < _pageSize;
    if (isLastPage) {
      _pagingController.appendLastPage(result);
    } else {
      final nextPageKey = pageKey + 1;
      _pagingController.appendPage(result, nextPageKey as int?);
    }
  }

  @override
  Widget build(BuildContext context) {
    return KeepAliveWrapper(
      child: RefreshIndicator(
          onRefresh: () => Future.sync(
                () => _pagingController.refresh(),
              ),
          child: PagedGridView(
            showNewPageProgressIndicatorAsGridChild: false,
            showNoMoreItemsIndicatorAsGridChild: false,
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            pagingController: _pagingController,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 178 / 296,
                mainAxisSpacing: 6.w,
                crossAxisSpacing: 12.w),
            builderDelegate: PagedChildBuilderDelegate<ComicCellModel>(
                noMoreItemsIndicatorBuilder: (_) {
              return const NoMore();
            }, noItemsFoundIndicatorBuilder: (_) {
              return const NoData();
            }, itemBuilder: (context, value, index) {
              return ComicCell(model: value);
            }),
          )),
    );
  }
}

class ComicListByClassify extends StatefulWidget {
  const ComicListByClassify({super.key});

  @override
  State<ComicListByClassify> createState() => _ComicListByClassifyState();
}

class _ComicListByClassifyState extends State<ComicListByClassify>
    with SingleTickerProviderStateMixin {
  @override
  void initState() {
    super.initState();
    Get.find<ComicListByClassifyController>().initTabController(this);
  }

  Widget buildTabbar() {
    final controller = Get.find<ComicListByClassifyController>();

    return TabBar(
        labelPadding: EdgeInsets.only(left: 0, right: 40.w),
        tabAlignment: TabAlignment.start,
        isScrollable: true,
        labelColor: const Color(0xffff0331),
        unselectedLabelColor: const Color(0xff333333),
        indicatorColor: Colors.transparent,
        labelStyle: TextStyle(fontSize: 14.w, fontWeight: FontWeight.w600),
        unselectedLabelStyle:
            TextStyle(fontSize: 14.w, fontWeight: FontWeight.w500),
        dividerColor: Colors.transparent,
        controller: controller.tabController,
        indicatorPadding: EdgeInsets.only(bottom: 6.w),
        tabs: controller.orderTypes
            .map((v) => Tab(text: '${v['type']}'))
            .toList());
  }

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ComicListByClassifyController>();

    return Scaffold(
      appBar: AppBar(
        title: Text(controller.title),
        elevation: 0,
        scrolledUnderElevation: 0,
      ),
      body: NestedScrollView(
        headerSliverBuilder: (context, innerBoxIsScrolled) {
          return [
            SliverAppBar(
              pinned: true,
              title: buildTabbar(),
              elevation: 0,
              leadingWidth: 0,
              shadowColor: Colors.transparent,
              surfaceTintColor: const Color(0xffffffff),
              leading: const SizedBox.shrink(),
            ),
          ];
        },
        body: TabBarView(
          controller: controller.tabController,
          children: controller.orderTypes.map((v) {
            return _ComicList(
              orderType: v['order'] as int,
              classId: controller.classId,
            );
          }).toList(),
        ),
      ),
    );
  }
}
