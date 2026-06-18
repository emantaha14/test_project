import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:pop_course/config/theme/styles_manager.dart';
import 'package:pop_course/core/common_widgets/default_sized_box.dart';
import '../../../../config/constants/assets_manager.dart';
import '../../../../config/constants/strings_manager.dart';
import '../../../../config/theme/color_manager.dart';

class MyCoursesContainer extends StatelessWidget {
  final List<dynamic> myCourses;
  final int index;

  const MyCoursesContainer(
      {super.key, required this.myCourses, required this.index});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 382.w,
      height: 190.h,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10.73),
        image: DecorationImage(
          image: NetworkImage(myCourses[index].imageUrl),
          fit: BoxFit.cover,
        ),
      ),
      child: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              color: ColorManager.primary.withOpacity(0.7),
              borderRadius: BorderRadius.circular(10.73),
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 27.w, vertical: 27.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  myCourses[index].name,
                  style: getSemiBoldStyle(
                    color: ColorManager.white,
                    fontSize: 22.43.sp,
                  ),
                ),
                DefaultSizedBox.vertical(19.59.h),
                Row(
                  children: [
                    SizedBox(
                      width: 264.w,
                      child: LinearProgressIndicator(
                        value: (myCourses[index].totalProgress) / 100,
                        color: ColorManager.linearIndicatorColor,
                        backgroundColor: ColorManager.linearIndicatorBackColor,
                        minHeight: 8.h,
                      ),
                    ),
                    const Spacer(),
                    Text(
                      '${myCourses[index].totalProgress.toString()}%',
                      style: getMediumStyle(
                        color: ColorManager.white,
                        fontSize: 15.5.sp,
                      ),
                    ),
                  ],
                ),
                DefaultSizedBox.vertical(26.47.h),
                Row(
                  children: [
                    SvgPicture.asset(ImageAssets.lessonIcon),
                    DefaultSizedBox.horizontal(8.w),
                    RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: myCourses[index].finishedLessons.toString(),
                            style: getSemiBoldStyle(
                              color: ColorManager.white,
                              fontSize: 15.5.sp,
                            ),
                          ),
                          TextSpan(
                            text: '/${myCourses[index].lessonsNum.toString()}',
                            style: getSemiBoldStyle(
                              color: ColorManager.white.withOpacity(.83),
                              fontSize: 12.sp,
                            ),
                          ),
                        ],
                      ),
                    ),
                    DefaultSizedBox.horizontal(8.w),
                    Text(
                      AppStrings.lessons,
                      style: getMediumStyle(
                        color: ColorManager.white,
                        fontSize: 17.88.sp,
                      ),
                    ),
                    const Spacer(),
                    SvgPicture.asset(ImageAssets.quizIcon),
                    DefaultSizedBox.horizontal(8.w),
                    RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: myCourses[index].finishedQuizzez.toString(),
                            style: getSemiBoldStyle(
                              color: ColorManager.white,
                              fontSize: 15.5.sp,
                            ),
                          ),
                          TextSpan(
                            text:
                                '/${myCourses[index].quizesNumber.toString()}',
                            style: getSemiBoldStyle(
                              color: ColorManager.white.withOpacity(.83),
                              fontSize: 12.sp,
                            ),
                          ),
                        ],
                      ),
                    ),
                    DefaultSizedBox.horizontal(8.w),
                    Text(
                      AppStrings.quizzes,
                      style: getMediumStyle(
                        color: ColorManager.white,
                        fontSize: 17.88.sp,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
