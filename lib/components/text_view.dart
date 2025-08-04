import 'package:flutter/material.dart';

class TextView extends StatelessWidget {
  final String textContent; // 要显示的文本内容
  final TextStyle? textStyle; // 文本样式
  final double? textSize; // 文本字体大小
  final Color? textColor; // 文本颜色
  final TextDecoration? textDecoration; // 文本装饰
  final Color? decorationColor; // 装饰颜色
  final double? decorationThickness;
  final FontWeight? fontWeight; // 字体粗细
  final double? strutStyleTextSize; // 影响行间距和基线对齐
  final FontWeight? strutStyleFontWeight; // 影响基线对齐
  final double? textHeight; // 行高
  final TextLeadingDistribution? leadingDistribution; // 行高分布
  final double? textWordSpacing; // 单词间距
  final List<Shadow>? shadows; // 文本阴影
  final StrutStyle? strutStyle; // Strut 样式
  final TextAlign? textAlign; // 文本对齐方式
  final TextDirection? textDirection; // 文本方向
  final Locale? locale; // 区域设置
  final bool? softWrap; // 是否自动换行
  final TextOverflow? overflow; // 文本溢出处理方式
  final int? maxLines; // 最大行数
  final TextScaler? textScaler; // 文本缩放因子
  final bool? forceStrutHeight; // 是否强制使用 Strut 样式的高度

  const TextView(
    this.textContent, {
    this.textStyle,
    this.textSize,
    this.textColor,
    this.textDecoration,
    this.decorationColor,
    this.decorationThickness,
    this.fontWeight,
    this.strutStyleTextSize,
    this.strutStyleFontWeight,
    this.textHeight,
    this.leadingDistribution,
    this.textWordSpacing,
    this.shadows,
    this.strutStyle,
    this.textAlign,
    this.textDirection,
    this.locale,
    this.softWrap,
    this.overflow,
    this.maxLines,
    this.textScaler,
    this.forceStrutHeight,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      textContent,
      textAlign: textAlign ?? TextAlign.center,
      textDirection: textDirection,
      locale: locale,
      softWrap: softWrap ?? true,
      overflow: overflow,
      maxLines: maxLines,
      textScaler: textScaler,
      style: textStyle ??
          TextStyle(
            fontSize: textSize,
            color: textColor,
            decoration: textDecoration ?? TextDecoration.none,
            decorationColor: decorationColor,
            fontWeight: fontWeight,
            height: textHeight,
            leadingDistribution: leadingDistribution,
            wordSpacing: textWordSpacing,
            shadows: shadows,
            decorationThickness: decorationThickness,
          ),
      strutStyle: strutStyle ??
          StrutStyle(
            fontSize: strutStyleTextSize,
            fontWeight: strutStyleFontWeight,
            height: textHeight,
            forceStrutHeight: forceStrutHeight ?? false,
          ),
    );
  }
}
