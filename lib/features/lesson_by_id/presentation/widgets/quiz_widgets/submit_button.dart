import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import '../../../../../config/constants/assets_manager.dart';
import '../../../../../config/theme/color_manager.dart';
import '../../../../../core/common_widgets/default_sized_box.dart';

class SubmitButton extends StatelessWidget {
  final void Function()? onPressed;
  final Widget buttonContent;

  const SubmitButton(
      {super.key, required this.onPressed, required this.buttonContent});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 51.h,
      width: double.infinity,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: ColorManager.primary,
          disabledBackgroundColor: ColorManager.primary.withOpacity(0.5),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8.56.r),
          ),
        ),
        onPressed: onPressed,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            DefaultSizedBox.horizontal(26.w),
            SvgPicture.asset(ImageAssets.submitIcon)
          ],
        ),
      ),
    );
  }
}
