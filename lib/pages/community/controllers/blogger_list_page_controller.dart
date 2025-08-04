import 'package:yuseman_app/api/api.dart';
import 'package:yuseman_app/model/blogger/blogger_models.dart';
import 'package:easy_refresh/easy_refresh.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/components/base_refresh/base_refresh_controller.dart';
import 'package:yuseman_app/components/base_refresh/base_refresh_page_counter.dart';

const _pageSize = 20;

class BloggerListPageController extends BaseRefreshController
    with BaseRefreshPageCounter {
  bool _requesting = false;
  var bloggers = <BloggerModel>[].obs;

  Future attention(int userId, bool isAttention) async {
    if (_requesting) {
      return;
    }
    _requesting = true;

    final result =
        await Api.toogleAttentionUser(userId, attention: isAttention);
    _requesting = false;
    if (result) {
      for (int i = 0; i < bloggers.length; i++) {
        if (bloggers[i].userId == userId) {
          bloggers[i].isAttention = !isAttention;
        }
      }
      bloggers.refresh();
    }
  }

  @override
  Future<IndicatorResult> onRefresh() async {
    resetPage();
    final result = await Api.getHotUserList(
      page: page,
      pageSize: _pageSize,
    );
    if (result == null) {
      return IndicatorResult.fail;
    }
    incPage();
    _setList(result);
    return IndicatorResult.success;
  }

  @override
  Future<IndicatorResult> onLoad() async {
    final result = await Api.getHotUserList(
      page: page,
      pageSize: _pageSize,
    );
    if (result == null) {
      return IndicatorResult.fail;
    }

    _addList(result);
    if (result.length < _pageSize) {
      return IndicatorResult.noMore;
    }

    incPage();
    return IndicatorResult.success;
  }

  void _setList(List<BloggerModel>? list) {
    bloggers.clear();
    _addList(list);
  }

  void _addList(List<BloggerModel>? list) {
    if (null != list && list.isNotEmpty) {
      bloggers.addAll(list);
    }
  }
}
