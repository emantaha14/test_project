import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pop_course/config/constants/values_manager.dart';
import '../../../../config/constants/assets_manager.dart';
import '../../../../config/constants/strings_manager.dart';
import '../../../../core/common_widgets/default_sized_box.dart';

class OnboardingPage3 extends StatelessWidget {
  const OnboardingPage3({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Center(
          child: Image.asset(
            ImageAssets.onboardingThirdImage,
            width: 316.w,
            height: 327.5.h,
          ),
        ),
        DefaultSizedBox.vertical(45.h),
        Padding(
            padding: EdgeInsets.symmetric(horizontal: 30.w),
            child: RichText(
              text: TextSpan(children: [
                TextSpan(
                  text: AppStrings.onboardingTitle3,
                  style: Theme.of(context).textTheme.displayLarge,
                ),
                TextSpan(
                  text: AppStrings.us,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                TextSpan(
                  text: AppStrings.exclamationMark,
                  style: Theme.of(context).textTheme.displayLarge,
                ),
              ]),
            )),
        DefaultSizedBox.vertical(20.h),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 30.w),
          child: Text(
            AppStrings.onboardingSubtitle3,
            style: Theme.of(context).textTheme.headlineLarge,
          ),
        ),
      ],
    );
  }
}
