import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../config/constants/strings_manager.dart';
import '../../../../../config/theme/color_manager.dart';
import '../../../../../config/theme/styles_manager.dart';

class VideoDescription extends StatelessWidget {
  final String description;

  const VideoDescription({super.key, required this.description});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 25.w),
      child: Text(
        description.isEmpty ? AppStrings.emptyDescription : description,
        style: getRegularStyle(
                color: ColorManager.black.withOpacity(0.8), fontSize: 16.sp)
            .copyWith(height: 2.3.h),
      ),
    );
  }
}
