import 'package:json2dart_safe/json2dart.dart';

class SubscribeConfigModel {
  int? monthTicketDays;
  int? monthTicketPrice;
  int? seasonTicketDays;
  int? seasonTicketPrice;
  int? userId;
  int? yearTicketDays;
  int? yearTicketPrice;

  SubscribeConfigModel({
    this.monthTicketDays,
    this.monthTicketPrice,
    this.seasonTicketDays,
    this.seasonTicketPrice,
    this.userId,
    this.yearTicketDays,
    this.yearTicketPrice,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('monthTicketDays', this.monthTicketDays)
      ..put('monthTicketPrice', this.monthTicketPrice)
      ..put('seasonTicketDays', this.seasonTicketDays)
      ..put('seasonTicketPrice', this.seasonTicketPrice)
      ..put('userId', this.userId)
      ..put('yearTicketDays', this.yearTicketDays)
      ..put('yearTicketPrice', this.yearTicketPrice);
  }

  SubscribeConfigModel.fromJson(Map<String, dynamic> json) {
    this.monthTicketDays = json.asInt('monthTicketDays');
    this.monthTicketPrice = json.asInt('monthTicketPrice');
    this.seasonTicketDays = json.asInt('seasonTicketDays');
    this.seasonTicketPrice = json.asInt('seasonTicketPrice');
    this.userId = json.asInt('userId');
    this.yearTicketDays = json.asInt('yearTicketDays');
    this.yearTicketPrice = json.asInt('yearTicketPrice');
  }

  static SubscribeConfigModel toBean(Map<String, dynamic> json) =>
      SubscribeConfigModel.fromJson(json);
}
