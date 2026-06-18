import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../config/theme/color_manager.dart';
import '../../../config/theme/styles_manager.dart';

class EditTitleContainer extends StatelessWidget {
  final String title;
  const EditTitleContainer({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 68.h,
      width: double.infinity,
      color: ColorManager.primary.withOpacity(0.04),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 43.w, vertical: 20.h),
        child: Text(
          title,
          style: getBoldStyle(
            color: ColorManager.primary,
            fontSize: 18.23.sp,
          ),
        ),
      ),
    );
  }
}
