import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../config/theme/color_manager.dart';
import '../../../../../config/theme/styles_manager.dart';

class DescriptionTxt extends StatelessWidget {
  final String videoTitle;
  const DescriptionTxt({super.key, required this.videoTitle});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 25.w),
      child: Text(
        videoTitle,
        style: getSemiBoldStyle(color: ColorManager.black, fontSize: 18.sp),
      ),
    );
  }
}
