import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pop_course/config/theme/font_manager.dart';
import 'package:pop_course/config/theme/styles_manager.dart';
import 'package:pop_course/core/common_widgets/default_sized_box.dart';
import 'package:pop_course/features/view_all_courses_section/presentation/cubit/all_courses_cubit.dart';

import '../../../config/constants/strings_manager.dart';
import '../../../config/theme/color_manager.dart';

class ViewAllRow extends StatelessWidget {
  final String text;
  final bool isCourses;
  final VoidCallback? onPressed;
  final double fontSize;

  const ViewAllRow({
    super.key,
    required this.text,
    this.isCourses = false,
    this.onPressed,
    required this.fontSize,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          text,
          style: getBoldStyle(
            color: ColorManager.black,
            fontSize: fontSize,
          ),
        ),
        DefaultSizedBox.horizontal(10.w),
        if (isCourses)
          SizedBox(
            width: 2,
            child: Divider(
              height: 4,
              color: ColorManager.black,
              thickness: 2,
            ),
          ),
        DefaultSizedBox.horizontal(10.w),
        if (isCourses)
          BlocBuilder<AllCoursesCubit, AllCoursesState>(
            builder: (context, state) {
              if (state is AllCoursesSuccessState) {
                return Text(
                  '${state.allCoursesModel.totalCount} courses',
                  style: getRegularStyle(
                      color: ColorManager.black, fontSize: 15.sp),
                );
              }
              return Container();
            },
          ),
        const Spacer(),
        TextButton(
          onPressed: onPressed,
          style: TextButton.styleFrom(
            padding: EdgeInsets.zero, // Remove default padding
          ),
          child: Column(
            children: [
              Text(
                AppStrings.viewAll,
                style: getSemiBoldStyle(
                  color: ColorManager.primary,
                  fontSize: FontSizeManager.s16.sp,
                ),
              ),
              SizedBox(
                width: 60.w,
                child: Divider(
                  color: ColorManager.primary,
                  height: 8.h,
                  thickness: 1.4,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
