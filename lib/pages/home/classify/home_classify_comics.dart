import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:yuseman_app/model/comic_cell_model/comic_cell_model.dart';
import 'package:yuseman_app/model/comics/comics_classify.dart';

import 'package:yuseman_app/routes/routes_parameters_jump.dart';
import 'package:yuseman_app/theme/color.dart';

import 'package:yuseman_app/components/image_view.dart';
import 'package:yuseman_app/components/keep_alive_wrapper.dart';
import 'package:yuseman_app/components/no_more/no_data.dart';
import 'package:yuseman_app/components/no_more/no_more.dart';
import 'package:yuseman_app/http/api_service.dart';
import 'package:yuseman_app/utils/extension.dart';
import 'package:yuseman_app/utils/utils.dart';
import 'package:yuseman_app/generate/app_image_path.dart';

class HomeClassifyComics extends StatefulWidget {
  final int orderType;
  final List<ComicsClassifyModel> classifys;
  const HomeClassifyComics({
    super.key,
    required this.orderType,
    required this.classifys,
  });

  @override
  State<StatefulWidget> createState() => _HomeClassifyComics();
}

class _HomeClassifyComics extends State<HomeClassifyComics> {
  List<ComicsClassifyModel> classifys = [];
  ValueNotifier<int> classifyId = ValueNotifier(0);

  final _pageSize = 48;
  final PagingController<int, ComicCellModel> _pagingController =
      PagingController(firstPageKey: 1);

  Future _initListData(int pageKey) async {
    final resp = await httpInstance.get<ComicCellModel>(
        url: 'comics/base/findListByTag',
        queryMap: {
          'pageSize': _pageSize,
          'page': pageKey,
          'orderType': widget.orderType,
          'tagId': classifyId.value > 0 ? classifyId.value : null
        },
        complete: ComicCellModel.fromJson);

    final isLastPage = resp.length < _pageSize;
    if (isLastPage) {
      _pagingController.appendLastPage(resp);
    } else {
      final nextPageKey = pageKey + 1;
      _pagingController.appendPage(resp, nextPageKey as int?);
    }
  }

  void init() {
    classifyId.value = widget.classifys.first.tagId!;
    _pagingController.addPageRequestListener((pageKey) {
      _initListData(pageKey);
    });
  }

  @override
  void initState() {
    init();
    super.initState();
  }

  Widget buildClassify() {
    return Container(
      width: 81.w,
      padding: EdgeInsets.only(bottom: 34.w),
      margin: EdgeInsets.only(right: 10.w),
      child: SingleChildScrollView(
        child: ValueListenableBuilder(
            valueListenable: classifyId,
            builder: (context, value, child) {
              return Column(
                children: widget.classifys.map((v) {
                  return Container(
                    alignment: Alignment.center,
                    margin: EdgeInsets.only(bottom: 8.w),
                    decoration: BoxDecoration(
                        color: COLOR
                            .hexColor(value == v.tagId ? '#36a5e9' : '#fff'),
                        borderRadius: BorderRadius.only(
                            topRight: Radius.circular(
                              15.5.w,
                            ),
                            bottomRight: Radius.circular(15.5.w))),
                    width: 81.w,
                    height: 31.w,
                    child: Text(
                      '${v.title}',
                      style: TextStyle(
                          color: COLOR
                              .hexColor(value == v.tagId ? '#fff' : '#666'),
                          fontSize: 14.w),
                    ),
                  ).onOpaqueTap(() {
                    if (classifyId.value == v.tagId) return;
                    classifyId.value = v.tagId!;
                    _pagingController.refresh();
                  });
                }).toList(),
              );
            }),
      ),
    );
  }

  Widget buildText(String str) {
    return Text(
      str,
      style: TextStyle(color: COLOR.hexColor('#9f9f9f'), fontSize: 10.w),
    );
  }

  Widget buildUpdate(ComicCellModel comics) {
    var str = '';
    if (comics.isEnd == true) {
      str = '已完结·共${comics.chapterNewNum}章';
    } else {
      str = '连载中·更新${comics.chapterNewNum}章';
    }

    return Text(
      str,
      style: TextStyle(color: COLOR.hexColor('#9f9f9f'), fontSize: 10.w),
    );
  }

  Widget buildComicsItem(ComicCellModel comics) {
    return Row(
      children: [
        Stack(
          children: [
            Container(
              width: 85.w,
              height: 119.w,
              clipBehavior: Clip.hardEdge,
              decoration:
                  BoxDecoration(borderRadius: BorderRadius.circular(5.w)),
              child: ImageView(comics.coverImg ?? ''),
            ),
            comics.watchCondition == 1
                ? Positioned(
                    right: 0,
                    top: 0,
                    child: Image.asset(
                      AppImagePath.icon_vip,
                      width: 30.w,
                      height: 20.w,
                    ))
                : const SizedBox.shrink()
          ],
        ),
        SizedBox(
          width: 10.w,
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: 169.w,
              child: Text(
                '${comics.comicsTitle}',
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(color: Colors.black, fontSize: 13.w),
              ),
            ),
            SizedBox(
              height: 8.w,
            ),
            comics.authorName != null && comics.authorName!.isNotEmpty
                ? Container(
                    padding:
                        EdgeInsets.symmetric(horizontal: 5.w, vertical: 1.w),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(2.w),
                      color: COLOR.hexColor('#ffe6d8'),
                    ),
                    child: Text(
                      '${comics.authorName}',
                      style: TextStyle(
                          color: COLOR.playerThemColor, fontSize: 10.w),
                    ),
                  )
                : const SizedBox.shrink(),
            SizedBox(
              height: 8.w,
            ),
            buildUpdate(comics),
            SizedBox(
              height: 8.w,
            ),
            Row(
              children: [
                buildText('人气${Utils.numFmt(comics.fakeWatchTimes ?? 0)}'),
                SizedBox(
                  width: 15.w,
                ),
                buildText('点赞${Utils.numFmt(comics.fakeLikes ?? 0)}')
              ],
            )
          ],
        )
      ],
    ).onOpaqueTap(() {
      Get.toComicDetail(comicId: comics.comicsId!);
    });
  }

  Widget buildList() {
    return KeepAliveWrapper(
        child: RefreshIndicator(
      onRefresh: () => Future.sync(
        () => _pagingController.refresh(),
      ),
      child: PagedListView<int, ComicCellModel>(
        pagingController: _pagingController,
        builderDelegate: PagedChildBuilderDelegate<ComicCellModel>(
            noMoreItemsIndicatorBuilder: (_) {
          return const NoMore();
        }, noItemsFoundIndicatorBuilder: (_) {
          return const NoData();
        }, itemBuilder: (context, item, index) {
          return buildComicsItem(
            item,
          ).paddingBottom(15.w);
        }),
      ),
    ));
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [buildClassify(), Expanded(child: buildList())],
    );
  }
}
