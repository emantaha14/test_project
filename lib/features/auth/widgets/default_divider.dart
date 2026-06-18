import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../config/theme/color_manager.dart';

class DefaultDivider extends StatelessWidget {
  const DefaultDivider({super.key});

  @override
  Widget build(BuildContext context) {
    return Divider(
      color: ColorManager.primary,
      height: 3,
      thickness: 3,
      indent: 29.w,
      endIndent: 340.w,
    );
  }
}

