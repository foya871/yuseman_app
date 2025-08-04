import 'package:json2dart_safe/json2dart.dart';

import 'package:yuseman_app/utils/extension.dart';
import '../video_base_model.dart';

class GetDiscountModel {
  final int discountId;
  final int discountRate;
  final String endAt;
  final int remainMinutes;
  final String startAt;
  final List<VideoBaseModel> videoList;

  // 几折
  String get zhe => (discountRate / 10).toStringAsShort();

  bool get isEmpty => discountId == 0;

  GetDiscountModel.empty() : this.fromJson({});

  GetDiscountModel.fromJson(Map<String, dynamic> json)
      : discountId = json.asInt('discountId'),
        discountRate = json.asInt('discountRate'),
        endAt = json.asString('endAt'),
        remainMinutes = json.asInt('remainMinutes'),
        startAt = json.asString('startAt'),
        videoList = json.asList('videoList', VideoBaseModel.toBean) ?? [];
}
