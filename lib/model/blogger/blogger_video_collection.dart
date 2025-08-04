import 'package:json2dart_safe/json2dart.dart';
import 'package:yuseman_app/model/video_base_model.dart';

class BloggerVideoCollectionModel {
  final int collectionId;
  final String collectionName;
  final int collectionType;
  final String coverImg;
  final String introduction;
  final bool isEnd;
  final bool isRecommend;
  final bool isUnlock;
  final int mark;
  final double price;
  final int userId;
  final int videoMark;
  final int videoNum;
  final int firstVideoId;

  bool get isLong => videoMark == 1;
  bool get isShort => videoMark == 2;
  bool get isEmpty => collectionId == 0;

  BloggerVideoCollectionModel.empty() : this.fromJson({});

  // 详情页使用, 自定义
  BloggerVideoCollectionModel.custom({
    required this.collectionId,
    required this.collectionName,
    required this.price,
    required this.videoMark,
  })  : collectionType = 0,
        coverImg = '',
        introduction = '',
        isEnd = false,
        isRecommend = false,
        isUnlock = false,
        mark = 0,
        userId = 0,
        videoNum = 0,
        firstVideoId = 0;

  BloggerVideoCollectionModel.fromJson(Map<String, dynamic> json)
      : collectionId = json.asInt('collectionId'),
        collectionName = json.asString('collectionName'),
        collectionType = json.asInt('collectionType'),
        coverImg = json.asString('coverImg'),
        introduction = json.asString('introduction'),
        isEnd = json.asBool('isEnd'),
        isRecommend = true, // json.asBool('isRecommend'),
        isUnlock = json.asBool('isUnlock'),
        mark = json.asInt('mark'),
        price = json.asDouble('price'),
        userId = json.asInt('userId'),
        videoMark = json.asInt('videoMark'),
        videoNum = json.asInt('videoNum'),
        firstVideoId = json.asInt('firstVideoId');

  static dynamic toBean(dynamic json) =>
      BloggerVideoCollectionModel.fromJson(json);
}

class BloggerCollectionVideoListResp {
  final bool isBuy;
  final String collectionName;
  final int videoMark;
  final double price;
  final List<VideoBaseModel> list;

  BloggerCollectionVideoListResp.fromJson(Map<String, dynamic> json)
      : isBuy = json.asBool('isBuy'),
        collectionName = json.asString('collectionName'),
        videoMark = json.asInt('videoMark'),
        price = json.asDouble('price'),
        list = json.asList<VideoBaseModel>('list', VideoBaseModel.toBean) ?? [];
}
