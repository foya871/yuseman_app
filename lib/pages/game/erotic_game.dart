/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-11-25 09:14:59
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2024-11-28 15:51:04
 * @FilePath: /yuseman_app/lib/app/pages/game/erotic_game.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import 'package:yuseman_app/model/game/adult_game_model.dart';

import 'package:yuseman_app/components/adult_game_cell/view.dart';
import 'package:yuseman_app/components/keep_alive_wrapper.dart';
import 'package:yuseman_app/components/no_more/no_data.dart';
import 'package:yuseman_app/components/no_more/no_more.dart';
import 'package:yuseman_app/http/api_service.dart';
import 'package:yuseman_app/utils/extension.dart';

class EroticGame extends StatefulWidget {
  const EroticGame({super.key});

  @override
  State<StatefulWidget> createState() => _EroticGame();
}

class _EroticGame extends State<EroticGame> {
  static const _pageSize = 50;
  final PagingController<int, AdultGameModel> _pagingController =
      PagingController(firstPageKey: 1);

  Future _initListData(int pageKey) async {
    final result = await httpInstance.get<AdultGameModel>(
        url: 'adultgame/getGameList',
        queryMap: {
          'pageSize': _pageSize,
          'page': pageKey,
        },
        complete: AdultGameModel.fromJson);
    final isLastPage = result.length < _pageSize;
    if (isLastPage) {
      _pagingController.appendLastPage(result);
    } else {
      final nextPageKey = pageKey + 1;
      _pagingController.appendPage(result, nextPageKey as int?);
    }
  }

  @override
  void initState() {
    super.initState();
    _pagingController.addPageRequestListener((pageKey) {
      _initListData(pageKey);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          title: const Text('涩游'),
          backgroundColor: Colors.white,
          iconTheme: const IconThemeData(color: Colors.black),
        ),
        body: KeepAliveWrapper(
          child: RefreshIndicator(
              onRefresh: () => Future.sync(
                    () => _pagingController.refresh(),
                  ),
              child: PagedListView(
                padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 5.w),
                pagingController: _pagingController,
                builderDelegate: PagedChildBuilderDelegate<AdultGameModel>(
                    noMoreItemsIndicatorBuilder: (_) {
                  return const NoMore();
                }, noItemsFoundIndicatorBuilder: (_) {
                  return const NoData();
                }, itemBuilder: (context, value, index) {
                  return AdultGameCell(
                    model: value,
                  ).marginBottom(15.w);
                }),
              )),
        ));
  }
}
