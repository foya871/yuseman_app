import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:yuseman_app/components/short_widget/actress/actress_portrait_cell.dart';
import 'package:yuseman_app/utils/extension.dart';
import 'package:yuseman_app/model/actress/actress_models.dart';

class ShiPinActressPortraitRow extends StatelessWidget {
  final List<ActressModel> models;

  const ShiPinActressPortraitRow(this.models, {super.key});
  @override
  Widget build(BuildContext context) {
    return Row(
      children: models
          .map(
            (e) => ActressPortraitCell(e),
          )
          .toList()
          .joinWidth(10.w),
    );
  }
}
