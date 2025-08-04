enum CoverImgAxis { horizontal, vertical, horizontalFirst, verticalFirst }

abstract class AxisCover {
  String get hCover;
  String get vCover;
  String get hFirstCover => hCover.isNotEmpty ? hCover : vCover;
  String get vFirstCover => vCover.isNotEmpty ? vCover : hCover;
  String coverByAxis(CoverImgAxis axis) {
    return switch (axis) {
      CoverImgAxis.horizontal => hCover,
      CoverImgAxis.vertical => vCover,
      CoverImgAxis.horizontalFirst => hFirstCover,
      CoverImgAxis.verticalFirst => vFirstCover,
    };
  }
}
