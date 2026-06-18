import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_svg/svg.dart';
import 'package:pop_course/config/theme/font_manager.dart';
import '../../../config/constants/assets_manager.dart';
import '../../../config/theme/color_manager.dart';
import '../../../config/theme/styles_manager.dart';
import '../../../core/common_widgets/default_sized_box.dart';
import '../../buy_course_section/data/models/full_course_by_id_model.dart';
import 'course_information_row.dart';
import 'instructor_container.dart';

class CourseAppbar extends StatelessWidget {
  final String title;
  final String image;
  final int numOfUsers;
  final FullCourseByIdModel fullCourseByIdModel;

  const CourseAppbar({
    super.key,
    required this.title,
    required this.image,
    required this.numOfUsers,
    required this.fullCourseByIdModel,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: double.infinity,
          height: 280.h,
          decoration: BoxDecoration(
            image: DecorationImage(
              image: NetworkImage(image),
              fit: BoxFit.cover,
            ),
          ),
          child: Stack(
            children: [
              Container(
                color: ColorManager.primary.withOpacity(0.7),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 27.w, vertical: 27.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        IconButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          icon: Icon(
                            Icons.arrow_back_ios_new_outlined,
                            color: ColorManager.white,
                            size: 26.r,
                          ),
                        ),
                        Expanded(
                          child: Text(
                            title,
                            style: getMediumStyle(
                              color: ColorManager.white,
                              fontSize: 20.sp,
                            ),
                          ),
                        ),
                        // Container(
                        //   height: 40.h,
                        //   width: 111.w,
                        //   decoration: BoxDecoration(
                        //     borderRadius: BorderRadius.circular(21.r),
                        //     color: Colors.black.withOpacity(0.28),
                        //   ),
                        //   child: Row(
                        //     children: [
                        //       DefaultSizedBox.horizontal(17.w),
                        //       Padding(
                        //         padding: EdgeInsets.symmetric(vertical: 8.h),
                        //         child: SvgPicture.asset(
                        //           ImageAssets.personsIcon,
                        //           width: 16.67.w,
                        //         ),
                        //       ),
                        //       DefaultSizedBox.horizontal(7.w),
                        //       Text(
                        //         '$numOfUsers users',
                        //         style: TextStyle(
                        //           fontSize: 13.26,
                        //           fontWeight: FontWeightManager.semiBold,
                        //           color: ColorManager.white,
                        //         ),
                        //       ),
                        //     ],
                        //   ),
                        // ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        Transform.translate(
          offset: Offset(0, -50.h),
          child: Container(
            margin: EdgeInsets.symmetric(horizontal: 20.w),
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12.r),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  spreadRadius: 1,
                  blurRadius: 2,
                  offset: const Offset(1, 1),
                ),
              ],
            ),
            child: Column(
              children: [
                Padding(
                  padding: EdgeInsets.only(
                    top: 27.h,
                    left: 26.w,
                    right: 29.w,
                    bottom: 27.h,
                  ),
                  child: Align(
                    alignment: AlignmentDirectional.topStart,
                    child: Text(
                      fullCourseByIdModel.data.name,
                      style: getBoldStyle(
                        color: ColorManager.black,
                        fontSize: 23.sp,
                      ),
                    ),
                  ),
                ),
                CourseInformationRow(
                  numOfLessons: fullCourseByIdModel.data.lessonsNum,
                  numOfQuizzes: fullCourseByIdModel.data.quizesNumber,
                  numOfHours:
                      (fullCourseByIdModel.data.durationSeconds / 60 / 60)
                          .toInt(),
                  numOfMin:
                      (fullCourseByIdModel.data.durationSeconds / 60).floor(),
                ),
                DefaultSizedBox.vertical(15.h),
                fullCourseByIdModel.data.description.isNotEmpty
                    ? Padding(
                        padding: EdgeInsets.only(left: 29.w, right: 25.w),
                        child: Align(
                          alignment: AlignmentDirectional.topStart,
                          child: Text(
                            fullCourseByIdModel.data.description,
                            style: TextStyle(
                              color: ColorManager.black.withOpacity(0.6),
                              fontSize: 16.sp,
                              fontWeight: FontWeightManager.medium,
                              height: 2.h,
                            ),
                          ),
                        ),
                      )
                    : const SizedBox.shrink(),
                fullCourseByIdModel.data.description.isNotEmpty
                    ? DefaultSizedBox.vertical(22.h)
                    : const SizedBox.shrink(),
                InstructorContainer(
                  instructorInformation: fullCourseByIdModel.data.instructor,
                ),
                DefaultSizedBox.vertical(49.h),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
