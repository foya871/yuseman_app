import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:yuseman_app/api/api.dart';
import 'package:yuseman_app/model/comic_cell_model/comic_cell_model.dart';
import 'package:yuseman_app/components/comic_cell/comic_cell.dart';
// import 'package:yuseman_app/components/no_more/no_data.dart';
// import 'package:yuseman_app/components/no_more/no_more.dart';

class ComicListByRecommendView extends StatefulWidget {
  const ComicListByRecommendView({super.key, required this.comicId});

  final int comicId;

  @override
  State<ComicListByRecommendView> createState() =>
      _ComicListByRecommendViewState();
}

class _ComicListByRecommendViewState extends State<ComicListByRecommendView> {
  List<ComicCellModel> comicList = [];

  @override
  void initState() {
    super.initState();
    _initListData();
  }

  Future _initListData() async {
    final resp = await Api.getComicRecommend(widget.comicId);
    comicList = resp;
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return MasonryGridView.builder(
      gridDelegate: const SliverSimpleGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
      ),
      padding: const EdgeInsets.symmetric(horizontal: 0),
      mainAxisSpacing: 12.w,
      crossAxisSpacing: 8.w,
      itemCount: comicList.length,
      shrinkWrap: false,
      itemBuilder: (BuildContext context, int index) {
        //       noMoreItemsIndicatorBuilder: (_) {
        //   return const NoMore();
        // },
        // noItemsFoundIndicatorBuilder: (_) {
        //   return const NoData();
        // },
        return ComicCell(model: comicList[index]);
      },
    );
  }
}
