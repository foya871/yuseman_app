/*
 * @Author: wangdazhuang
 * @Date: 2024-09-23 14:09:31
 * @LastEditTime: 2025-06-19 15:06:37
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /yuseman_app/lib/app/api/api_sys.dart
 */
part of 'api.dart';

// ignore: library_private_types_in_public_api
extension ApiSys on _Api {
  /// 系统消息
  Future<List<SystemNoticeModel>?> fetchSystemNotice(
      {required int page, required int pageSize}) async {
    try {
      final resp = await httpInstance.get<SystemNoticeModel>(
        url: 'information/sys/notice',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
        },
        complete: SystemNoticeModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  ///检查更新
  Future<AppUpdateModel?> checkVersion() async {
    if (!kIsWeb) {
      try {
        AppUpdateModel? updates = await httpInstance.get<AppUpdateModel>(
            url: 'sys/version/update', complete: AppUpdateModel.fromJson);
        if (updates != null && updates.hasNewVersion == true) {
          return updates;
        }
        return null;
      } catch (e) {
        return null;
      }
    }
    return null;
  }


  ///获取AI链接
  Future<String?> fetchAILink({CancelToken? cancelToken}) async {
    try {
      final resp = await httpInstance.get(
        url: "aiboxNew/getJumpLink",
        token: cancelToken,
      );
      if (resp case {'data': String url}) {
        final localStore = Get.find<StorageService>();
        await localStore.updateAiLink(url);
        return url;
      }
      return null;
    } catch (_) {
      return null;
    }
  }
}
