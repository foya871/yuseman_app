part of 'api.dart';

// ignore: library_private_types_in_public_api
extension ApiGlobal on _Api {
  // 全局热点查询
  Future<List<GlobalHotspotModel>?> fetchAllGlobal({
    int? classifyId,
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get(
        url: 'global/getAllGlobal',
        queryMap: {
          'classifyId': classifyId,
          'page': page,
          'pageSize': pageSize
        },
        complete: GlobalHotspotModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  Future<String> getNewCustomerService(String domain, String deviceId) async {
    try {
      final response = await httpInstance.get(
        url: '${domain}news/customer/sign/tourists',
        queryMap: {
          'deviceId': deviceId,
        },
        complete: ServiceModel.fromJson,
      );
      if (response != null) {
        ServiceModel serviceModel = response;
        return serviceModel.signUrl ?? "";
      }
      return "";
    } catch (e) {
      return "";
    }
  }
}
