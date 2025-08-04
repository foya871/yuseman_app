import 'package:easy_refresh/easy_refresh.dart';
import 'package:yuseman_app/components/base_refresh/base_refresh_style.dart';
import 'package:flutter/material.dart';

import 'base_refresh_share_tab_controller.dart';

///
/// see: [BaseRefreshShareTabController]
///
class BaseRefreshShareTabWidget extends EasyRefresh {
  BaseRefreshShareTabWidget(
    BaseRefreshShareTabController baseController, {
    super.key,
    super.refreshOnStart = true,
    bool enableLoad = true,
    bool enableCheckNoMoreOnRefresh = false, // 是否在refresh的时候使用no_more
    bool enableScorllController = false,
    bool useRefreshLocator = false,
    Color? headerColor,
    Color? footerColor,
    required super.child,
  }) : super(
          header: useRefreshLocator
              ? BaseRefreshStyle.locatorHeaderBuilder(
                  iconColor: headerColor,
                  textColor: headerColor,
                )
              : BaseRefreshStyle.defaultHeaderBuilder(
                  iconColor: headerColor,
                  textColor: headerColor,
                ),
          footer: useRefreshLocator
              ? BaseRefreshStyle.locatorFooterBuilder(
                  iconColor: footerColor,
                  textColor: footerColor,
                )
              : BaseRefreshStyle.defaultFooterBuilder(
                  iconColor: footerColor,
                  textColor: footerColor,
                ),
          onRefresh: () => baseController.onRefresh(enableCheckNoMoreOnRefresh),
          onLoad: enableLoad ? baseController.onLoad : null,
          controller: baseController.refreshController,
          scrollController:
              enableScorllController ? baseController.scrollController : null,
          triggerAxis: Axis.vertical,
        );

  BaseRefreshShareTabWidget.builder(
    BaseRefreshShareTabController baseController, {
    super.key,
    super.refreshOnStart = true,
    bool enableLoad = true,
    bool enableCheckNoMoreOnRefresh = false, // 是否在refresh的时候使用no_more
    bool enableScorllController = false,
    bool useRefreshLocator = false,
    Color? headerColor,
    Color? footerColor,
    required super.childBuilder,
  }) : super.builder(
          header: useRefreshLocator
              ? BaseRefreshStyle.locatorHeaderBuilder(
                  iconColor: headerColor,
                  textColor: headerColor,
                )
              : BaseRefreshStyle.defaultHeaderBuilder(
                  iconColor: headerColor,
                  textColor: headerColor,
                ),
          footer: useRefreshLocator
              ? BaseRefreshStyle.locatorFooterBuilder(
                  iconColor: footerColor,
                  textColor: footerColor,
                )
              : BaseRefreshStyle.defaultFooterBuilder(
                  iconColor: footerColor,
                  textColor: footerColor,
                ),
          onRefresh: () => baseController.onRefresh(enableCheckNoMoreOnRefresh),
          onLoad: enableLoad ? baseController.onLoad : null,
          controller: baseController.refreshController,
          scrollController:
              enableScorllController ? baseController.scrollController : null,
          triggerAxis: Axis.vertical,
        );
}
