part of 'api.dart';

// ignore: library_private_types_in_public_api
extension ApiMineMessage on _Api {
  
  Future<List<SysNoticeModelResp>?> getSysNotice({
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get<SysNoticeModelResp>(
        url: 'sys/annList',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
        },
        complete: SysNoticeModelResp.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  Future<bool> cleanNoticeNum() async {
    try {
      final _ = await httpInstance.post(
        url: "information/cleanNoticeNum",
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<MessageNumModel?> getMsgNoticeNum() async {
    try {
      final resp = await httpInstance.get(
        url: 'information/msgNoticeNum',
        complete: MessageNumModel.fromJson,
      );
      return resp;
    } catch (e) {
      return null;
    }
  }
}
