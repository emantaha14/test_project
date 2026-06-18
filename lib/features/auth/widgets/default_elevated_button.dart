import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../config/constants/values_manager.dart';
import '../../../config/theme/color_manager.dart';

class DefaultElevatedButton extends StatelessWidget {
  final Widget buttonContent;
  final VoidCallback? onPressed;

  const DefaultElevatedButton(
      {super.key, required this.buttonContent, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        height: 70.h,
        width: 350.w,
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: ColorManager.primary,
            disabledBackgroundColor: ColorManager.primary.withOpacity(0.5),
          ),
          onPressed: onPressed,
          child: buttonContent,
        ),
      ),
    );
  }
}
