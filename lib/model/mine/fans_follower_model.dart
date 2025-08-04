class FansFollowerModel {
  bool? blogger;
  int? bu;
  int? dynNum;
  bool? isAttention;
  String? logo;
  String? nickName;
  String? personSign;
  int? userId;
  int? vipType;
  int? workNum;
  bool? attention;

  FansFollowerModel(
      {this.blogger,
      this.bu,
      this.dynNum,
      this.isAttention = false,
      this.logo,
      this.nickName,
      this.personSign,
      this.userId,
      this.vipType,
      this.workNum,
      this.attention,
      });

  FansFollowerModel.fromJson(Map<String, dynamic> json) {
    blogger = json['blogger'];
    bu = json['bu'];
    dynNum = json['dynNum'];
    isAttention = json['isAttention'];
    logo = json['logo'];
    nickName = json['nickName'];
    personSign = json['personSign'];
    userId = json['userId'];
    vipType = json['vipType'];
    workNum = json['workNum'];
    attention = json['attention'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['blogger'] = this.blogger;
    data['bu'] = this.bu;
    data['dynNum'] = this.dynNum;
    data['isAttention'] = this.isAttention;
    data['logo'] = this.logo;
    data['nickName'] = this.nickName;
    data['personSign'] = this.personSign;
    data['userId'] = this.userId;
    data['vipType'] = this.vipType;
    data['workNum'] = this.workNum;
    data['attention'] = this.attention;
    return data;
  }
}
