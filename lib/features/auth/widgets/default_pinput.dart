import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pinput/pinput.dart';
import '../../../config/constants/values_manager.dart';
import '../../../config/theme/color_manager.dart';
import '../../../config/theme/font_manager.dart';

class DefaultPinPut extends StatelessWidget {
  final TextEditingController pinController;
  final FocusNode focusNode;
  final Function(String) onCompleted;
  final String? Function(String?)? validator;

  const DefaultPinPut(
      {super.key,
      required this.pinController,
      required this.focusNode,
      required this.onCompleted,
      required this.validator});

  @override
  Widget build(BuildContext context) {
    final defaultPinTheme = PinTheme(
      width: 49.91.w,
      height: 52.72.h,
      textStyle: TextStyle(
        fontSize: FontSizeManager.s20_66,
        fontWeight: FontWeight.bold,
        color: ColorManager.darkPrimary,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(6.41),
        color: ColorManager.white,
        border: Border.all(
            color: ColorManager.darkPrimary,
            width: 0.71),
      ),
    );

    final focusedPinTheme = defaultPinTheme.copyWith(
      height: 68.h,
      width: 64.w,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppPadding.p8),
        color: ColorManager.white,
        border: Border.all(
          color: ColorManager.primary,
          width: 1.42,
        ),
      ),
    );

    final submittedPinTheme = defaultPinTheme.copyWith(
      height: 49.91.h,
      width: 52.72.w,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: ColorManager.white,
        border: Border.all(
          color: ColorManager.primary,
          width: 1.42,
        ),
      ),
    );

    final errorPinTheme = defaultPinTheme.copyWith(
      width: 49.91.w,
      height: 52.72.h,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8.r),
        color: ColorManager.white,
        border: Border.all(
          color: ColorManager.error,
        ),
      ),
    );

    final disabledPinTheme = defaultPinTheme.copyWith(
      height: 68.h,
      width: 64.w,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8.r),
        color: ColorManager.white,
        border: Border.all(
          color: ColorManager.grey_0_66,
        ),
      ),
    );
    return Center(
      child: Pinput(
          length: 6,
          controller: pinController,
          focusNode: focusNode,
          enabled: true,
          defaultPinTheme: defaultPinTheme,
          focusedPinTheme: focusedPinTheme,
          submittedPinTheme: submittedPinTheme,
          onCompleted: onCompleted,
          errorPinTheme: errorPinTheme,
          disabledPinTheme: disabledPinTheme,
          validator: validator,
          errorTextStyle: TextStyle(color: ColorManager.error),
      ),
    );
  }
}
