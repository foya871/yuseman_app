import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class EasyBezierIndicator extends Decoration {
  final Color? color;
  final double width; // 曲线的x方向宽度
  final double yOffset; // 贝赛尔控制点y偏移
  final double strokeWidth; // 线的粗细
  final Gradient? gradient;

  EasyBezierIndicator({
    this.color,
    this.gradient,
    double? width,
    double? yOffset,
    double? strokeWidth,
  })  : width = width ?? 10.w,
        yOffset = yOffset ?? 4.w,
        strokeWidth = strokeWidth ?? 2.w;

  @override
  BoxPainter createBoxPainter([VoidCallback? onChanged]) {
    return _Painter(color, width, yOffset, gradient, strokeWidth);
  }
}

class _Painter extends BoxPainter {
  final Color? color;
  final double width;
  final double yOffset;
  final Gradient? gradient;
  final double strokeWidth;

  _Painter(
    this.color,
    this.width,
    this.yOffset,
    this.gradient,
    this.strokeWidth,
  );

  @override
  void paint(Canvas canvas, Offset offset, ImageConfiguration configuration) {
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;

    if (gradient != null) {
      paint.shader = gradient!.createShader(Rect.fromLTWH(
        offset.dx,
        offset.dy + configuration.size!.height,
        width,
        yOffset,
      ));
    } else {
      paint.color = color ?? Colors.black;
    }

    final indicatorWidth = width;
    final startX = offset.dx + (configuration.size!.width - indicatorWidth) / 2;
    final startY = offset.dy + configuration.size!.height;

    final path = Path()
      ..moveTo(startX, startY)
      ..quadraticBezierTo(
        startX + indicatorWidth / 2,
        startY + yOffset,
        startX + indicatorWidth,
        startY,
      );

    canvas.drawPath(path, paint);
  }
}
