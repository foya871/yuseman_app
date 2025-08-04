import 'package:json2dart_safe/json2dart.dart';

class UserProxyDataModel{
  int? brokerageMonth;
  int? inviteUserMonthNum;
  int? inviteUserNum;
  int? promoteBalanceTotal;

  UserProxyDataModel({this.brokerageMonth,this.inviteUserMonthNum,this.inviteUserNum,this.promoteBalanceTotal,});

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('brokerageMonth',this.brokerageMonth)
      ..put('inviteUserMonthNum',this.inviteUserMonthNum)
      ..put('inviteUserNum',this.inviteUserNum)
      ..put('promoteBalanceTotal',this.promoteBalanceTotal);
  }

  UserProxyDataModel.fromJson(Map<String, dynamic> json) {
    this.brokerageMonth=json.asInt('brokerageMonth');
    this.inviteUserMonthNum=json.asInt('inviteUserMonthNum');
    this.inviteUserNum=json.asInt('inviteUserNum');
    this.promoteBalanceTotal=json.asInt('promoteBalanceTotal');
  }

  static UserProxyDataModel toBean(Map<String, dynamic> json) => UserProxyDataModel.fromJson(json);
}