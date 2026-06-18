import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_svg/svg.dart';
import 'package:pop_course/config/theme/styles_manager.dart';
import 'package:pop_course/core/common_widgets/default_sized_box.dart';
import 'package:pop_course/features/buy_course_section/presentation/pages/course_buy_page.dart';
import '../../../config/constants/assets_manager.dart';
import '../../../config/constants/strings_manager.dart';
import '../../../config/theme/color_manager.dart';

class CourseContainer extends StatelessWidget {
  final double width;
  final double height;
  final dynamic course;

  const CourseContainer({
    super.key,
    this.width = 238,
    this.height = 240,
    this.course,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => CourseBuyPage(
              courseId: course.id,
            ),
          ),
        );
      },
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: ColorManager.white,
          borderRadius: BorderRadius.circular(18.r),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.5),
              spreadRadius: 2,
              blurRadius: 7,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: width,
              height: 127.22.h,
              child: ClipRRect(
                borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(18.r),
                    topRight: Radius.circular(18.r)),
                child: GridTile(
                  footer: Container(
                    height: 127.22.h * 0.4,
                    decoration: BoxDecoration(
                      color: ColorManager.black84.withOpacity(.3),
                    ),
                    padding:
                        EdgeInsets.symmetric(horizontal: 25.w, vertical: 10.h),
                    child: Row(
                      children: [
                        RichText(
                          text: TextSpan(
                            children: [
                              TextSpan(
                                  text: course.fullPrice.toString(),
                                  style: getBoldStyle(
                                      color: ColorManager.white,
                                      fontSize: 21.4.sp)),
                              TextSpan(
                                  text: AppStrings.dollarSign,
                                  style: getBoldStyle(
                                      color: ColorManager.white,
                                      fontSize: 19.sp)),
                            ],
                          ),
                        ),
                        DefaultSizedBox.horizontal(10.w),
                        Text(AppStrings.lifeTime,
                            style: getMediumStyle(
                                color: ColorManager.white, fontSize: 12.75.sp)),
                      ],
                    ),
                  ),
                  child: Image.network(
                    course.imageUrl,
                    fit: BoxFit.cover,
                    width: double.infinity,
                    height: double.infinity,
                  ),
                ),
              ),
            ),
            SizedBox(height: 12.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 22.w),
              child: Text(
                course.name,
                style: getSemiBoldStyle(
                    color: ColorManager.black, fontSize: 18.85.sp),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            DefaultSizedBox.vertical(20.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Row(
                children: [
                  SvgPicture.asset(ImageAssets.notesIcon),
                  SizedBox(width: 5.w),
                  Text(
                    '${course.lessonsNum.toString()} ${AppStrings.lessons}',
                    style: getRegularStyle(
                        color: ColorManager.black54, fontSize: 14.sp),
                  ),
                  const Spacer(),
                  SvgPicture.asset(ImageAssets.questionIcon),
                  SizedBox(width: 5.w),
                  Text(
                    '${course.quizesNumber.toString()} ${AppStrings.quizzes}',
                    style: getRegularStyle(
                        color: ColorManager.black54, fontSize: 14.sp),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
