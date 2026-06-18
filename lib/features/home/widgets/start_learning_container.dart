import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pop_course/config/theme/styles_manager.dart';
import 'package:pop_course/core/common_widgets/default_sized_box.dart';
import 'package:pop_course/features/home/presentation/cubit/explore_courses/explore_courses_cubit.dart';
import 'package:pop_course/features/home/widgets/search_bar_widget.dart';
import 'package:pop_course/features/view_all_courses_section/presentation/cubit/search_all_courses/search_all_courses_cubit.dart';
import '../../../config/constants/assets_manager.dart';
import '../../../config/constants/strings_manager.dart';
import '../../../config/theme/color_manager.dart';

class StartLearningContainer extends StatelessWidget {
  const StartLearningContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 371.w,
      height: 221.97.h,
      decoration: BoxDecoration(
        color: ColorManager.searchContainerColor,
        image: const DecorationImage(
          image: AssetImage(ImageAssets.searchContainer),
          fit: BoxFit.fill,
        ),
        borderRadius: BorderRadius.circular(20.84.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.only(left: 26.05.w, top: 31.h),
            child: Text(
              AppStrings.readyToStartLearning,
              style: getSemiBoldStyle(
                  color: ColorManager.white, fontSize: 25.01.sp),
            ),
          ),
          DefaultSizedBox.vertical(5.h),
          Padding(
            padding: EdgeInsets.only(left: 26.05.w),
            child: Text(
              AppStrings.exploreVariousCourses,
              style: getRegularStyle(
                  color: ColorManager.white, fontSize: 20.84.sp),
            ),
          ),
          DefaultSizedBox.vertical(30.h),
          Center(
            child: SizedBox(
              width: 311.6.w,
              height: 57.32.h,
              child: CustomTextField(
                labelText: AppStrings.searchHintText,
                onSubmitted: (String value) {
                  if (value.isEmpty) {
                    context.read<ExploreCoursesCubit>().resetSearch();
                  } else {
                    context
                        .read<ExploreCoursesCubit>()
                        .exploreCourses(allCoursesSearchQuery: value);
                  }
                },
                onChanged: (String value) {
                  if (value.isEmpty) {
                    context.read<ExploreCoursesCubit>().resetSearch();
                  }
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
