import 'package:flutter/material.dart';

import 'sharp_rectangle_clipper.dart';

class SharpRectangleWidget extends StatelessWidget {
  final double sharpWidth;
  final double sharpHeight;
  final SharpRectangleAxis axis;
  final double sharpStartFraction;
  final Radius? radius;
  final Widget child;
  const SharpRectangleWidget({
    super.key,
    required this.sharpWidth,
    required this.sharpHeight,
    required this.axis,
    required this.sharpStartFraction,
    required this.child,
    this.radius,
  });

  @override
  Widget build(BuildContext context) {
    return ClipPath(
      clipper: SharpRectangleClipper(
        sharpHeight: sharpWidth,
        sharpWidth: sharpHeight,
        axis: axis,
        sharpStartFraction: sharpStartFraction,
        radius: radius,
      ),
      child: child,
    );
  }
}
