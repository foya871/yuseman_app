import 'package:json2dart_safe/json2dart.dart';

class NovelChapter {
  int? chapterId;
  int? chapterNum;
  String? chapterTitle;
  int? feeType;
  int? price;

  NovelChapter({
    this.chapterId,
    this.chapterNum,
    this.chapterTitle,
    this.feeType,
    this.price,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('chapterId', this.chapterId)
      ..put('chapterNum', this.chapterNum)
      ..put('feeType', this.feeType)
      ..put('price', this.price)
      ..put('chapterTitle', this.chapterTitle);
  }

  NovelChapter.fromJson(Map<String, dynamic> json) {
    this.chapterId = json.asInt('chapterId');
    this.chapterNum = json.asInt('chapterNum');
    this.chapterTitle = json.asString('chapterTitle');
    this.feeType = json.asInt('feeType');
    this.price = json.asInt('price');
  }
}
