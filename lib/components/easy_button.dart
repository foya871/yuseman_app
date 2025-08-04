import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class EasyButton extends StatelessWidget {
  final String text;
  final TextStyle? textStyle;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final Color? borderColor;
  final double? borderWidth;
  final BorderRadius? borderRadius;
  final Gradient? backgroundGradient;
  final double? width;
  final double? height;
  final VoidCallback? onTap;
  final Widget? child; // 如果不为空， text和textStyle不会生效
  final EdgeInsets? padding;
  final double? minWidth;
  final List<BoxShadow>? boxShadow;
  final double elevation;

  const EasyButton(
    this.text, {
    super.key,
    this.textStyle,
    this.backgroundColor,
    this.foregroundColor,
    this.borderColor,
    this.borderWidth,
    this.borderRadius,
    this.backgroundGradient,
    this.height,
    this.width,
    this.onTap,
    this.padding,
    this.minWidth,
    this.boxShadow,
    this.elevation = .0,
  }) : child = null;

  const EasyButton.child(
    this.child, {
    super.key,
    this.backgroundColor,
    this.foregroundColor,
    this.borderColor,
    this.borderWidth,
    this.borderRadius,
    this.backgroundGradient,
    this.height,
    this.width,
    this.onTap,
    this.padding,
    this.minWidth,
    this.boxShadow,
    this.elevation = .0,
  })  : text = '',
        textStyle = null;

  @override
  Widget build(BuildContext context) {
    late final BorderSide borderSide;
    if (borderColor != null) {
      borderSide = BorderSide(color: borderColor!, width: borderWidth ?? 0.5.w);
    } else {
      borderSide = BorderSide.none;
    }
    final buttonChild = child ?? Text(text, style: textStyle);

    return Container(
      width: width,
      height: height ?? 30.w,
      decoration: BoxDecoration(
        gradient: backgroundGradient,
        borderRadius: borderRadius,
        color: backgroundColor,
        boxShadow: boxShadow,
      ),
      child: MaterialButton(
        onPressed: onTap,
        minWidth: minWidth,
        padding: padding ?? EdgeInsets.zero,
        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
        color: backgroundColor,
        shape: RoundedRectangleBorder(
          borderRadius: borderRadius ?? BorderRadius.zero,
          side: borderSide,
        ),
        elevation: elevation,
        child: buttonChild,
      ),
    );
  }
}
