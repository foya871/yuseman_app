import 'package:yuseman_app/theme/color.dart';

import '../../../assets/styles.dart';
import 'abstract_dialog.dart';
import '../../easy_button.dart';
import '../../../utils/extension.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BaseConfirmDialog<T> extends AbstractDialog<T> {
  ///
  final String? titleText;
  final TextStyle? titleStyle;
  final Widget? titleWidget;

  ///
  final String? descText;
  final TextStyle? descStyle;
  final Widget? descWidget;

  ///
  final String? cancelText;
  final TextStyle? cancelStyle;
  final Color? cancelBgColor;
  final VoidCallback? onCancel;
  final bool autoBackOnCancel;

  ///
  final String? confirmText;
  final TextStyle? confirmStyle;
  final Color? confirmBgColor;
  final VoidCallback? onConfirm;
  final bool autoBackOnConfirm;

  BaseConfirmDialog({
    super.barrierDismissible,
    super.barrierColor,
    super.blur = true,
    this.titleText,
    this.titleStyle,
    this.titleWidget,
    this.descText,
    this.descStyle,
    this.descWidget,
    this.cancelText,
    this.cancelStyle,
    this.cancelBgColor,
    this.onCancel,
    this.autoBackOnCancel = true,
    this.confirmText,
    this.confirmStyle,
    this.onConfirm,
    this.confirmBgColor,
    this.autoBackOnConfirm = true,
  }) : super(
          backgroundColor: COLOR.white,
          borderRadius: Styles.borderRaidus.l,
        );

  Widget? _buildTitle() {
    if (titleWidget != null) {
      return titleWidget!;
    }
    if (titleText == null || titleText!.isEmpty) {
      return null;
    }
    final defaultStyle = TextStyle(
      fontSize: 18.w,
      color: COLOR.black,
      fontWeight: FontWeight.bold,
    );
    return Text(titleText!, style: titleStyle ?? defaultStyle);
  }

  Widget? _buildDesc() {
    if (descWidget != null) {
      return descWidget!;
    }
    if (descText == null || descText!.isEmpty) {
      return null;
    }
    final defaultStyle = TextStyle(
      fontSize: 15.w,
      color: COLOR.color_666666,
    );
    return Text(descText!, style: descStyle ?? defaultStyle);
  }

  Widget? _buildCancel() {
    if (cancelText == null || cancelText!.isEmpty) {
      return null;
    }
    final defaultStyle = TextStyle(
      fontSize: 15.w,
      color: COLOR.color_8e8e93,
    );
    return EasyButton(
      cancelText!,
      width: 117.5.w,
      height: 37.w,
      textStyle: cancelStyle ?? defaultStyle,
      backgroundColor: cancelBgColor ?? COLOR.color_F2F2F2,
      borderRadius: Styles.borderRaidus.xxl,
      onTap: () {
        if (autoBackOnCancel) {
          Get.back();
        }
        onCancel?.call();
      },
    );
  }

  Widget? _buildConfirm() {
    if (confirmText == null || confirmText!.isEmpty) {
      return null;
    }
    final defaultStyle = TextStyle(
      fontSize: 15.w,
      color: COLOR.white,
    );
    return EasyButton(
      confirmText!,
      width: 117.w,
      height: 37.w,
      textStyle: confirmStyle ?? defaultStyle,
      backgroundColor: COLOR.color_5c1bc2,
      borderRadius: Styles.borderRaidus.xxl,
      onTap: () {
        if (autoBackOnConfirm) {
          Get.back();
        }
        onConfirm?.call();
      },
    );
  }

  @override
  Widget build() {
    final title = _buildTitle();
    final desc = _buildDesc();
    final cancel = _buildCancel();
    final confirm = _buildConfirm();
    final children = <Widget>[];
    if (title != null) {
      children.add(title);
    }
    if (desc != null) {
      children.add(desc.marginHorizontal(15.w));
    }

    final rowChildren = <Widget>[];
    if (cancel != null) rowChildren.add(cancel);
    if (confirm != null) rowChildren.add(confirm);
    if (rowChildren.isNotEmpty) {
      final mainAlignment = rowChildren.length == 2
          ? MainAxisAlignment.spaceBetween
          : MainAxisAlignment.center;
      children.add(
        Row(mainAxisAlignment: mainAlignment, children: rowChildren)
            .marginHorizontal(15.w),
      );
    }

    return Container(
      width: 275.w,
      padding: EdgeInsets.only(top: 20.w, bottom: 20.w),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: children.joinHeight(15.w),
      ),
    );
  }
}
