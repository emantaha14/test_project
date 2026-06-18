import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pop_course/config/theme/styles_manager.dart';
import '../../../config/theme/color_manager.dart';

class UniversityContainer extends StatelessWidget {
  final int index;
  final bool isSelected;
  final VoidCallback onTap;

  const UniversityContainer({
    super.key,
    required this.index,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 152.w,
      height: 42.h,
      decoration: BoxDecoration(
        color: isSelected ? ColorManager.primary : const Color(0xffC6E9FF),
        borderRadius: BorderRadius.circular(21.r),
      ),
      child: TextButton(
        onPressed: onTap,
        style: TextButton.styleFrom(
          backgroundColor: Colors.transparent,
          padding: EdgeInsets.zero,
        ),
        child: Text(
          'Sharja University',
          style: getSemiBoldStyle(color: isSelected ? ColorManager.white : ColorManager.darkPrimary, fontSize: 14.sp),
        ),
      ),
    );
  }
}
