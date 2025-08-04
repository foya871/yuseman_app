part of 'api.dart';

extension ApiComicsStation on _Api {
  Future<List<ComicStationCellModel>> getComicStationListByCategory(
      int categoryId, int page, int pageSize) async {
    final resp = await httpInstance.get<ComicStationCellModel>(
      url: 'comics/station/getComicsStations',
      queryMap: {'categoryId': categoryId, 'page': page, 'pageSize': pageSize},
      complete: ComicStationCellModel.fromJson,
    );
    return resp ?? [];
  }

  Future<List<ComicCellModel>> getComicListByStation(
      int stationId, int sortType, int page, int pageSize) async {
    final resp = await httpInstance.get<ComicCellModel>(
      url: 'comics/station/getStationComicsMore',
      queryMap: {
        'stationId': stationId,
        'sortType': sortType,
        'page': page,
        'pageSize': pageSize,
      },
      complete: ComicCellModel.fromJson,
    );
    return resp ?? [];
  }
}
