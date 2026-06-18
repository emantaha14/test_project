import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pop_course/config/constants/assets_manager.dart';
import 'package:pop_course/config/constants/strings_manager.dart';
import 'package:pop_course/core/common_widgets/default_sized_box.dart';

class OnboardingPage1 extends StatelessWidget {
  const OnboardingPage1({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Center(
          child: Image.asset(
            ImageAssets.onboardingFirstImage,
            width: 351.w,
            height: 324.h,
          ),
        ),
        DefaultSizedBox.vertical(45.h),
        Padding(
            padding: EdgeInsets.symmetric(horizontal: 30.w),
            child: RichText(
              text: TextSpan(children: [
                TextSpan(
                  text: AppStrings.onboardingTitle1,
                  style: Theme.of(context).textTheme.displayLarge,
                ),
                TextSpan(
                  text: AppStrings.learning,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                TextSpan(
                  text: AppStrings.questionMark,
                  style: Theme.of(context).textTheme.displayLarge,
                ),
              ]),
            )),
        DefaultSizedBox.vertical(20.h),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 30.w),
          child: Text(
            AppStrings.onboardingSubtitle1,
            style: Theme.of(context).textTheme.headlineLarge,
          ),
        ),
      ],
    );
  }
}
