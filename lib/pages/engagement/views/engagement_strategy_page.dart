import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_utils/src/extensions/widget_extensions.dart';
import 'package:yuseman_app/model/discount/discount_models.dart';
import 'package:yuseman_app/theme/color.dart';
import 'package:yuseman_app/utils/extension.dart';

class EngagementStrategyPage extends StatelessWidget {
  const EngagementStrategyPage({super.key});

  AppBar _buildAppBar() {
    return AppBar(
      backgroundColor: COLOR.white,
      shadowColor: const Color.fromRGBO(0, 0, 0, 0),
      iconTheme: const IconThemeData(
        color: COLOR.black,
      ),
      title: Text(
        '防骗指南',
        style: TextStyle(
          fontSize: 18.w,
          color: COLOR.black,
          fontWeight: FontWeight.w700,
        ),
      ),
      titleSpacing: 0,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR.white,
      appBar: _buildAppBar(),
      body: CustomScrollView(
        slivers: <Widget>[
          Text(
            '平台为了让大家能更好体验服务，避免上当受骗，希望大家能注意以下事项，基本能避免踩雷，都是狼友们血的教训，希望对大家有所帮助。',
            style: TextStyle(
              fontSize: 14.w,
              color: COLOR.color_333333,
              height: 1.6,
            ),
          ).sliver,
          Text(
            '一、未见面，拒绝提前支付任何费用，如车费、定金、安全保证金、预付一半费用、提前付全款才能见面等各种理由的费用（如给红包发照片，给红包发视频，定位到楼下付款，其他人代收款等不合理付款要求），切勿因为已开房或其他费用，因小失大，不停给对方打款，越陷越深！（这种的往往是扣脚大汉在跟你聊天）',
            style: TextStyle(
              fontSize: 14.w,
              color: COLOR.color_333333,
              height: 1.6,
            ),
          ).marginOnly(top: 30.w).sliver,
          Text(
            '二、预约楼凤时如果妹子自己租公寓或者小区里的房子，初步了解妹子所在地址（因为很多按摩店冒充楼凤信息招揽客人，避免浪费自己的时间，同城的话自己应该都会了解周边信息）',
            style: TextStyle(
              fontSize: 14.w,
              color: COLOR.color_333333,
              height: 1.6,
            ),
          ).marginOnly(top: 30.w).sliver,
          Text(
            '三、见面后，确认为所预约的妹子（需人照相符），付费给妹子。付费后拒绝对方任何理由离开房间，如妹子要求去商店买东西（可点外卖上门）、有急事需要离开处理等，要求妹子妹子退款或按计时、次数收费退还余下款项后，方可离开',
            style: TextStyle(
              fontSize: 14.w,
              color: COLOR.color_333333,
              height: 1.6,
            ),
          ).marginOnly(top: 30.w).sliver,
          Text(
            '四、见面后，人照不符、描述不一致的，不满意的，可以拒绝接受服务，或给车费让她走。如果是平台认证帖子，差距比较大的，请立即联系经纪人处理，或联系平台在线专属客服',
            style: TextStyle(
              fontSize: 14.w,
              color: COLOR.color_333333,
              height: 1.6,
            ),
          ).marginOnly(top: 30.w).sliver,
          Text(
            '五、到店服务的，和描述不一致，直接离开。进店后，问清楚服务项目，确定有服务，选到满意技术，再交费或服务后再交费。模糊介绍服务，未选人先交费，要求办卡才有服务的，立即离开，并联系平台反馈',
            style: TextStyle(
              fontSize: 14.w,
              color: COLOR.color_333333,
              height: 1.6,
            ),
          ).marginOnly(top: 30.w).sliver,
          Text(
            '六、拒绝支付任何以平台旗号的费用',
            style: TextStyle(
              fontSize: 14.w,
              color: COLOR.color_333333,
              height: 1.6,
            ),
          ).marginOnly(top: 30.w).sliver,
          Text(
            '七、在平台预约任何服务，请以帖子标明价格为准，超出范围，请自行决定，如有损失，自行负责',
            style: TextStyle(
              fontSize: 14.w,
              color: COLOR.color_333333,
              height: 1.6,
            ),
          ).marginOnly(top: 30.w, bottom: 30.w).sliver,
        ],
      ).marginOnly(left: 15.w, top: 5.w, right: 15.w),
    );
  }
}
