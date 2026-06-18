import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pop_course/config/theme/color_manager.dart';
import 'package:pop_course/config/theme/styles_manager.dart';
import 'package:pop_course/core/common_widgets/default_sized_box.dart';

class CoursesTypeTitle extends StatelessWidget {
  final String courseType;

  const CoursesTypeTitle({super.key, required this.courseType});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          courseType,
          style: getLightStyle(color: ColorManager.black, fontSize: 15.sp),
        ),
        DefaultSizedBox.horizontal(15.w),
        Expanded(
          child: Divider(
            thickness: 1.h,
            color: Colors.grey[400],
            height: 1.h,
          ),
        ),
      ],
    );
  }
}
