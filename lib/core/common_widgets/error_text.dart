import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pop_course/config/theme/color_manager.dart';

import '../../config/theme/styles_manager.dart';

class ErrorText extends StatelessWidget {
  final String error;

  const ErrorText({super.key, required this.error});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        error,
        style: getMediumStyle(color: ColorManager.error, fontSize: 14.sp),
      ),
    );
  }
}
