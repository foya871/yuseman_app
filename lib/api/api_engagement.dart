part of 'api.dart';

extension ApiEngagement on _Api {
  Future<List<EngagementModel>?> getEngagementList({
    required int sortType,
    required String cityName,
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get<EngagementModel>(
        url: 'meet/user/list',
        queryMap: {
          'sortType': sortType,
          'cityName': cityName,
          'page': page,
          'pageSize': pageSize,
        },
        complete: EngagementModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  Future<EngagementModel?> getEngagementInfo({
    required int meetUserId,
  }) async {
    try {
      final resp = await httpInstance.get<EngagementModel>(
        url: 'meet/user/dtl',
        queryMap: {
          'meetUserId': meetUserId,
        },
        complete: EngagementModel.fromJson,
      );
      return resp;
    } catch (e) {
      return null;
    }
  }

  Future<CityListModel?> getCity() async {
    try {
      final resp = await httpInstance.get<CityListModel>(
        url: 'region/regionList',
        complete: CityListModel.fromJson,
      );
      return resp;
    } catch (e) {
      return null;
    }
  }

  Future<bool> engagementAttention({
    required int meetUserId,
    required bool isAttention,
  }) async {
    try {
      String apiUrl = '';
      if (isAttention == true) {
        apiUrl = 'meet/user/like/cancel';
      } else {
        apiUrl = 'meet/user/like';
      }
      final _ = await httpInstance.post(
        url: apiUrl,
        body: {
          'meetUserId': meetUserId,
        },
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<bool> unlock({
    required int meetUserId,
  }) async {
    try {
      final _ = await httpInstance.post(
        url: 'meet/user/unlock',
        body: {
          'meetUserId': meetUserId,
          'unlockType': 1,
        },
      );
      return true;
    } catch (e) {
      return false;
    }
  }
}
