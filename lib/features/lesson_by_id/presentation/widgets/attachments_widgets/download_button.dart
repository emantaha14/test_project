import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../config/constants/strings_manager.dart';
import '../../../../../config/theme/color_manager.dart';
import '../../../../../config/theme/styles_manager.dart';

class DownloadButton extends StatelessWidget {
  final void Function()? onPressed;
  const DownloadButton({super.key, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 44.h,
      width: double.infinity,
      child: ElevatedButton(
        style: ButtonStyle(
          shape: WidgetStatePropertyAll(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8.56.r),
            ),
          ),
        ),
        onPressed: onPressed,
        child: Text(
          AppStrings.download,
          style: getSemiBoldStyle(color: ColorManager.white, fontSize: 16.sp),
        ),
      ),
    );
  }
}
