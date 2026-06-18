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

class PopularCourseContainer extends StatelessWidget {
  final double width;
  final double height;
  final dynamic course;

  const PopularCourseContainer({
    super.key,
    this.width = 203.91,
    this.height = 193.12,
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
            ));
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
            Stack(
              children: [
                SizedBox(
                  width: width,
                  height: 137.02.h,
                  child: ClipRRect(
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(18.r),
                      topRight: Radius.circular(18.r),
                    ),
                    child: GridTile(
                      footer: Container(
                        height: 51.79.h,
                        decoration: BoxDecoration(
                          color: ColorManager.black84.withOpacity(.3),
                        ),
                        padding: EdgeInsets.symmetric(
                          horizontal: 25.w,
                          vertical: 10.h,
                        ),
                        child: Row(
                          children: [
                            RichText(
                              text: TextSpan(
                                children: [
                                  TextSpan(
                                    text: AppStrings.dollarSign,
                                    style: getBoldStyle(
                                      color: ColorManager.white,
                                      fontSize: 17.26.sp,
                                    ),
                                  ),
                                  TextSpan(
                                    text: course.fullPrice.toString(),
                                    style: getBoldStyle(
                                      color: ColorManager.white,
                                      fontSize: 17.26.sp,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            DefaultSizedBox.horizontal(7.5.w),
                            Text(
                              AppStrings.lifeTime,
                              style: getMediumStyle(
                                color: ColorManager.white,
                                fontSize: 13.76.sp,
                              ),
                            ),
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
                Positioned(
                  top: 8.0,
                  right: 8.0,
                  child: Container(
                    width: 60.31.w,
                    height: 31.29.h,
                    decoration: BoxDecoration(
                      color: ColorManager.black84.withOpacity(.3),
                      borderRadius: BorderRadius.circular(8.63.r),
                    ),
                    child: Center(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "${course.lessonsNum}", // Example content
                            style: getMediumStyle(
                              color: ColorManager.white,
                              fontSize: 12.sp,
                            ),
                          ),
                          const DefaultSizedBox.horizontal(3.51),
                          SvgPicture.asset(
                            ImageAssets.notesIcon,
                            width: 21.w,
                            height: 13.h,
                            color: Colors.white,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 20.h),
            Center(
              child: Text(
                course.name,
                style: getSemiBoldStyle(
                    color: ColorManager.black, fontSize: 18.85.sp),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
