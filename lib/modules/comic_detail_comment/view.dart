import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:yuseman_app/model/comic_comment_cell_model/model.dart';
import 'package:yuseman_app/api/api.dart';
import 'package:yuseman_app/modules/comic_detail_comment/comic_comment_cell.dart';
import 'package:yuseman_app/components/no_more/no_data.dart';
import 'package:yuseman_app/components/no_more/no_more.dart';

import 'comic_comment_replys.dart';

class ComicDetailCommentView extends StatefulWidget {
  const ComicDetailCommentView({super.key, required this.comicId});

  final int comicId;

  @override
  State<ComicDetailCommentView> createState() => _ComicDetailCommentViewState();
}

class _ComicDetailCommentViewState extends State<ComicDetailCommentView> {
  final int pageSize = 30;

  final PagingController<int, ComicCommendCellModel> pagingController =
      PagingController(firstPageKey: 1);

  @override
  void initState() {
    super.initState();
    pagingController.addPageRequestListener((pageKey) {
      _getComicCommentList(pageKey);
    });
  }

  Future<void> _getComicCommentList(int pageKey) async {
    final resp =
        await Api.getComicCommentList(widget.comicId, pageKey, pageSize, null);

    final isLastPage = resp.length < pageSize;

    if (isLastPage) {
      pagingController.appendLastPage(resp);
    } else {
      pagingController.appendPage(resp, pageKey + 1);
    }
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () async {
        pagingController.refresh();
      },
      child: PagedListView<int, ComicCommendCellModel>.separated(
        pagingController: pagingController,
        padding: EdgeInsets.only(top: 0.w),
        separatorBuilder: (context, index) => SizedBox(
          height: 15.w,
        ),
        builderDelegate: PagedChildBuilderDelegate<ComicCommendCellModel>(
          noMoreItemsIndicatorBuilder: (_) {
            return const NoMore();
          },
          noItemsFoundIndicatorBuilder: (_) {
            return const NoData();
          },
          itemBuilder: (context, item, index) {
            // return ComicCommentCell(model: item);
            return Column(
              children: [
                ComicCommentCell(model: item),
                SizedBox(
                  height: 5.w,
                ),
                if (item.replyNum != null && item.replyNum! > 0)
                  Padding(
                    padding: EdgeInsets.only(left: 40.w),
                    child: Container(
                      decoration: BoxDecoration(
                        color: const Color(0xfff5f5f5),
                        borderRadius: BorderRadius.circular(5.w),
                      ),
                      width: double.infinity,
                      padding: EdgeInsets.all(10.w),
                      child: ComicCommentReplys(
                        comicId: widget.comicId,
                        parentId: item.commentId!,
                        replyNum: item.replyNum!,
                      ),
                    ),
                  )
              ],
            );
          },
        ),
      ),
    );
  }
}
