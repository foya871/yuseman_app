import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/theme/color.dart';

import '../../../../generate/app_image_path.dart';
import '../../../assets/styles.dart';
import '../../../utils/extension.dart';
import '../../easy_button.dart';
import 'abstract_bottom_sheet.dart';

class BaseConfirmBuyBottomSheet extends AbstractBottomSheet {
  ///
  String? titleText;
  TextStyle? titleStyle;
  Widget? titleWidget;

  ///
  bool showClose;
  Widget? closeWidget;
  VoidCallback? onTapClose;
  bool autoBackOnTapClose;

  ///
  String? desc1Text;
  TextStyle? desc1Style;
  Widget? desc1Widget;

  ///
  String? desc2Text;
  TextStyle? desc2Style;
  Widget? desc2Widget;

  ///
  String? priceText;
  TextStyle? priceStyle;
  Widget? priceWidget;

  ///
  String? confirmText;
  TextStyle? confirmStyle;
  VoidCallback? onTapConfirm;
  bool autoBackOnTapConfirm;

  BaseConfirmBuyBottomSheet({
    this.titleText,
    this.titleStyle,
    this.titleWidget,
    this.closeWidget,
    this.showClose = true,
    this.onTapClose,
    this.autoBackOnTapClose = true,
    this.desc1Text,
    this.desc1Style,
    this.desc1Widget,
    this.desc2Text,
    this.desc2Style,
    this.desc2Widget,
    this.priceText,
    this.priceStyle,
    this.priceWidget,
    this.confirmText,
    this.confirmStyle,
    this.onTapConfirm,
    this.autoBackOnTapConfirm = false,
  }) : super(
          isDismissible: true,
          backgroundColor: COLOR.white,
          borderRadius: Styles.borderRaidus.s,
        );

  Widget? _buildTitle() {
    Widget? widget = titleWidget;
    if (widget == null) {
      if (titleText != null) {
        widget = Text(
          titleText!,
          style: titleStyle ??
              TextStyle(
                color: Styles.color.primaryText,
                fontSize: Styles.fontSize.m,
                fontWeight: FontWeight.bold,
              ),
        );
      }
    }
    return widget;
  }

  Widget? _buildClose() {
    if (!showClose) return null;
    return closeWidget ??
        Image.asset(
          AppImagePath.icons_close,
          width: 24.w,
          height: 24.w,
        ).onTap(() {
          if (autoBackOnTapClose) {
            Get.back();
          }
          onTapClose?.call();
        });
  }

  Widget? _buildDesc1() {
    Widget? widget = desc1Widget;
    if (widget == null) {
      if (desc1Text != null) {
        widget = Text(
          desc1Text!,
          style: desc1Style ??
              TextStyle(
                color: Styles.color.primaryText,
                fontSize: Styles.fontSize.sm,
              ),
        );
      }
    }
    return widget;
  }

  Widget? _buildDesc2() {
    Widget? widget = desc2Widget;
    if (widget == null) {
      if (desc2Text != null) {
        widget = Text(
          desc2Text!,
          style: desc2Style ??
              TextStyle(
                color: Styles.color.greyBlackText,
                fontSize: Styles.fontSize.sm,
              ),
        );
      }
    }
    return widget;
  }

  Widget? _buildPrice() {
    Widget? widget = priceWidget;
    if (widget == null) {
      if (priceText != null) {
        widget = Text(
          priceText!,
          style: priceStyle ??
              TextStyle(
                color: Styles.color.primaryText,
                fontSize: Styles.fontSize.xxl,
              ),
        );
      }
    }
    return widget;
  }

  Widget? _buildConfirm() {
    if (confirmText == null) return null;
    return EasyButton(
      confirmText!,
      width: double.infinity,
      height: 40.w,
      borderRadius: Styles.borderRaidus.xxl,
      backgroundColor: Styles.color.primary,
      textStyle: TextStyle(
        color: Styles.color.whiteText,
        fontSize: Styles.fontSize.sm,
      ),
      onTap: () {
        if (autoBackOnTapConfirm) {
          Get.back();
        }
        onTapConfirm?.call();
      },
    );
  }

  Widget _buildColumn() {
    Widget? title = _buildTitle();
    final close = _buildClose();
    final desc1 = _buildDesc1();
    final desc2 = _buildDesc2();
    final name = _buildPrice();
    final button = _buildConfirm();
    Widget? titleWidget;
    if (close == null) {
      titleWidget = title;
    } else {
      title ??= const SizedBox.shrink();
      titleWidget = Stack(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [title],
          ),
          Positioned.fill(
            child: Align(alignment: Alignment.centerRight, child: close),
          ),
        ],
      );
    }

    final children = <Widget>[];
    if (titleWidget != null) children.add(titleWidget);
    if (desc1 != null) children.add(desc1.marginTop(35.w));
    if (desc2 != null) children.add(desc2.marginTop(10.w));
    if (name != null) children.add(name.marginTop(35.w));
    final upper = Column(children: children);
    final bottom = (button ?? const SizedBox.shrink()).marginBottom(15.w);
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [upper, bottom],
    );
  }

  @override
  Widget build() {
    final height = 290.w + ScreenUtil().bottomBarHeight;
    return Container(
      height: height,
      decoration: BoxDecoration(borderRadius: borderRadius),
      padding: EdgeInsets.symmetric(vertical: 15.w, horizontal: 14.w),
      alignment: Alignment.center,
      child: _buildColumn(),
    );
  }
}
