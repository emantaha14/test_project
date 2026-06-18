import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pop_course/config/theme/color_manager.dart';
import 'package:pop_course/config/theme/styles_manager.dart';
import 'package:pop_course/core/common_widgets/default_sized_box.dart';
import 'package:pop_course/features/my_courses_section/data/models/my_courses_model.dart';

import '../../../config/constants/assets_manager.dart';
import '../../../config/constants/values_manager.dart';

class ProgressContainer extends StatelessWidget {
  final MyCoursesData myCourseData;

  const ProgressContainer({super.key, required this.myCourseData});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 368.w,
      height: 101.h,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18.r),
          border: Border.all(color: ColorManager.darGrey)),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 18.w),
        child: Row(
          children: [
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(18.r),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(18.r),
                child: Image.network(
                  myCourseData.imageUrl,
                  width: 72.w,
                  height: 69.h,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            DefaultSizedBox.horizontal(13.w),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  myCourseData.name,
                  style: getSemiBoldStyle(
                      color: ColorManager.black, fontSize: 15.sp),
                ),
                Text(
                  '${myCourseData.finishedLessons}/${myCourseData.lessonsNum} lessons',
                  style: getSemiBoldStyle(
                      color: ColorManager.searchHintColor, fontSize: 14.sp),
                ),
              ],
            ),
            const Spacer(),
            Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  height: 48.h,
                  width: 48.w,
                  child: CircularProgressIndicator(
                    color: ColorManager.primary,
                    value: myCourseData.totalProgress.toDouble() / 100,
                    strokeWidth: 4.3,
                    backgroundColor: ColorManager.darGrey,
                  ),
                ),
                Text(
                  '${myCourseData.totalProgress}%',
                  style: getSemiBoldStyle(
                    color: ColorManager.black,
                    fontSize: 12.sp,
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
