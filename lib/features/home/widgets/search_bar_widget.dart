import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:pop_course/config/theme/styles_manager.dart';
import '../../../config/constants/assets_manager.dart';
import '../../../config/constants/values_manager.dart';
import '../../../config/theme/color_manager.dart';

class CustomTextField extends StatelessWidget {
  final String labelText;
  final ValueChanged<String>? onChanged;
  final Widget? suffixIcon;
  final void Function(String)? onSubmitted;

  const CustomTextField({
    super.key,
    required this.labelText,
    required this.onChanged,
    this.suffixIcon,
    this.onSubmitted,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      cursorColor: ColorManager.darkPrimary,
      onChanged: onChanged,
      style: getLightStyle(color: ColorManager.darkPrimary, fontSize: 15.63.sp),
      decoration: InputDecoration(
          hintText: labelText,
          hintStyle: getLightStyle(
              color: ColorManager.searchHintColor, fontSize: 15.63.sp),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(20.84.r),
          ),
          filled: true,
          fillColor: ColorManager.white,
          enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(20.84.r),
              borderSide:
                  BorderSide(color: ColorManager.primary.withOpacity(0.35))),
          focusedBorder: OutlineInputBorder(
            borderSide:
                BorderSide(color: ColorManager.primary.withOpacity(0.35)),
            borderRadius: BorderRadius.circular(20.84.r),
          ),
          contentPadding: EdgeInsets.symmetric(
              vertical: AppPadding.p24.h, horizontal: AppPadding.p16),
          prefixIcon: Padding(
            padding: EdgeInsets.only(left: 10.w),
            child: SvgPicture.asset(
              ImageAssets.searchIcon,
              width: 21.w,
              height: 21.h,
              fit: BoxFit.scaleDown,
            ),
          ),
          suffixIcon: suffixIcon,
          focusColor: ColorManager.white,
          hoverColor: ColorManager.white,
          suffixIconColor: ColorManager.error),
      onSubmitted: onSubmitted,
    );
  }
}
