import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pop_course/features/home/presentation/cubit/edit_profile/edit_page_cubit.dart';
import '../../../config/constants/strings_manager.dart';
import '../../../config/theme/color_manager.dart';
import '../../../config/theme/styles_manager.dart';
import '../../../core/common_widgets/default_sized_box.dart';

class ButtonsVisibility extends StatelessWidget {
  final bool visibilityCondition;
  final void Function()? saveOnPressed;
  final void Function()? cancelOnPressed;
  final Widget buttonContent;

  const ButtonsVisibility(
      {super.key,
      required this.visibilityCondition,
      required this.saveOnPressed,
      required this.cancelOnPressed,
      required this.buttonContent});

  @override
  Widget build(BuildContext context) {
    return Visibility(
      visible: visibilityCondition,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            height: 44.h,
            width: 150.w,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: ColorManager.primary,
                disabledBackgroundColor:
                    ColorManager.primary.withOpacity(0.5),
              ),
              onPressed: saveOnPressed,
              child: buttonContent,
            ),
          ),
          DefaultSizedBox.horizontal(14.w),
          Container(
            height: 44.h,
            width: 150.w,
            decoration: BoxDecoration(
              border: Border.all(color: ColorManager.primary),
              borderRadius: BorderRadius.circular(16.r),
            ),
            child: BlocBuilder<EditProfileCubit, EditPageState>(
              builder: (context, state) {
                return ElevatedButton(
                  style: ButtonStyle(
                    backgroundColor:
                        WidgetStateProperty.all(ColorManager.white),
                  ),
                  onPressed: cancelOnPressed,
                  child: Text(
                    AppStrings.cancel,
                    style: getRegularStyle(
                        color: ColorManager.primary, fontSize: 15.sp),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
