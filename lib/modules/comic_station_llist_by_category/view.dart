import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:yuseman_app/model/comic_station_cell/model.dart';
import 'package:yuseman_app/components/no_more/no_data.dart';
import 'package:yuseman_app/components/no_more/no_more.dart';

import 'controller.dart';

class ComicStationListByCategoryView extends StatefulWidget {
  const ComicStationListByCategoryView(
      {super.key, required this.controllerTag});

  final String controllerTag;

  @override
  State<ComicStationListByCategoryView> createState() =>
      _ComicStationListByCategoryViewState();
}

class _ComicStationListByCategoryViewState
    extends State<ComicStationListByCategoryView> {
  @override
  Widget build(BuildContext context) {
    return GetBuilder<ComicStationListByCategoryController>(
      tag: widget.controllerTag,
      builder: (controller) {
        return RefreshIndicator(
          onRefresh: () async {
            controller.refresh();
          },
          child: PagedListView<int, ComicStationCellModel>(
            pagingController: controller.pagingController,
            builderDelegate: PagedChildBuilderDelegate<ComicStationCellModel>(
              noMoreItemsIndicatorBuilder: (_) {
                return const NoMore();
              },
              noItemsFoundIndicatorBuilder: (_) {
                return const NoData();
              },
              itemBuilder: (context, item, index) {
                return Text('${item.stationName}');
              },
            ),
          ),
        );
      },
    );
  }
}
