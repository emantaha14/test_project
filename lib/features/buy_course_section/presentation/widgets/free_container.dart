import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../config/constants/strings_manager.dart';
import '../../../../config/theme/color_manager.dart';
import '../../../../config/theme/styles_manager.dart';

class FreeContainer extends StatelessWidget {
  final double width;
  final double height;

  const FreeContainer({super.key, required this.width, required this.height});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(5.22.r),
        color: ColorManager.green,
      ),
      child: Center(
        child: Text(
          AppStrings.free,
          style:
              getSemiBoldStyle(color: ColorManager.white, fontSize: 10.44.sp),
        ),
      ),
    );
  }
}
