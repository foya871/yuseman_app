import 'dart:math';

import '../../assets/styles.dart';
import 'package:flutter/material.dart';
import '../../utils/extension.dart';

///
///    --------------------
///    |                  |
///    |                  |
///    --------\  /--------
///             \/
///
enum SharpRectangleAxis {
  top,
  left,
  bottom,
  right,
}

class SharpRectangleClipper extends CustomClipper<Path> {
  final double sharpWidth; // 三角形 宽
  final double sharpHeight; // 三角形 高
  final SharpRectangleAxis axis; // 位于哪条边
  final double sharpStartFraction; // 开始的位置

  final Radius? radius;

  SharpRectangleClipper({
    required this.sharpWidth,
    required this.sharpHeight,
    required this.axis,
    required this.sharpStartFraction,
    this.radius,
  });

  @override
  Path getClip(Size size) {
    final width = size.width;
    final height = size.height;
    final path = Path();
    if (axis == SharpRectangleAxis.top) {
      final rectHeight = height - sharpHeight;
      final sharpLeftX = width * sharpStartFraction;
      final sharpRightX = sharpLeftX + sharpWidth;
      final sharpVertex =
          Point(sharpLeftX + (sharpRightX - sharpLeftX) / 2, .0);
      final sharpLeft = Point(sharpLeftX, sharpHeight);
      final sharpRight = Point(sharpRightX, sharpHeight);
      path.addRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(0, sharpHeight, width, rectHeight),
          radius ?? Styles.radius.zero,
        ),
      );
      path.moveToPoint(sharpLeft);
      path.lineToPoint(sharpVertex);
      path.lineToPoint(sharpRight);
    } else if (axis == SharpRectangleAxis.bottom) {
      final rectHeight = height - sharpHeight;
      final sharpLeftX = width * sharpStartFraction;
      final sharpRightX = sharpLeftX + sharpWidth;
      final sharpVertex =
          Point(sharpLeftX + (sharpRightX - sharpLeftX) / 2, height);
      final sharpLeft = Point(sharpLeftX, sharpHeight);
      final sharpRight = Point(sharpRightX, sharpHeight);
      path.addRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(0, 0, width, rectHeight),
          radius ?? Styles.radius.zero,
        ),
      );
      path.moveToPoint(sharpLeft);
      path.lineToPoint(sharpVertex);
      path.lineToPoint(sharpRight);
    } else {
      // 其他用到再写吧。。
      assert(false, '还没写...');
    }
    path.close();
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) =>
      oldClipper != this;
}
