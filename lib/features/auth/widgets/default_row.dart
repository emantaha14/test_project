import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../config/theme/color_manager.dart';
import '../../../config/theme/font_manager.dart';
import '../../../config/theme/styles_manager.dart';

class DefaultRow extends StatelessWidget {
  final String text;
  final String buttonText;
  final VoidCallback? onPressed;
  final Color? color;

  const DefaultRow({
    super.key,
    required this.text,
    required this.buttonText,
    required this.onPressed,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          text,
          style: getRegularStyle(
              color: ColorManager.grey_0_66, fontSize: 18.sp),
        ),
        TextButton(
            onPressed: onPressed,
            child: Text(
              buttonText,
              style: getBoldStyle(
                  color: color ?? ColorManager.primary,
                  fontSize: 18.sp),
            ))
      ],
    );
  }
}
