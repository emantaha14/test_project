import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pop_course/features/buy_course_section/data/models/full_course_by_id_model.dart';
import '../../../config/theme/color_manager.dart';
import '../../../config/theme/styles_manager.dart';
import '../../../core/common_widgets/default_sized_box.dart';

class InstructorContainer extends StatelessWidget {
  final Instructor instructorInformation;

  const InstructorContainer({super.key, required this.instructorInformation});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 26.w),
      child: Row(
        children: [
          SizedBox(
            width: 50.w,
            height: 50.h,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(41.77.r),
              child: Image.network(
                instructorInformation.imageUrl,
                fit: BoxFit.fill,
              ),
            ),
          ),
          DefaultSizedBox.horizontal(10.17.w),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Dr. ${instructorInformation.fullName}',
                style: getMediumStyle(
                    color: ColorManager.black, fontSize: 14.74.sp),
              ),
              Text(
                '${instructorInformation.coursesCount ?? 0} courses',
                style: getLightStyle(
                    color: ColorManager.black.withOpacity(0.76),
                    fontSize: 12.21.sp),
              ),
            ],
          ),
          const Spacer(),
          // InkWell(
          //   onTap: () {},
          //   child: Container(
          //       height: 36.12.h,
          //       width: 102.84.w,
          //       decoration: BoxDecoration(
          //         borderRadius: BorderRadius.circular(14.r),
          //         border: Border.all(color: ColorManager.primary, width: 1.2.w),
          //       ),
          //       child: Center(
          //           child: Text(
          //         AppStrings.viewProfile,
          //         style: getRegularStyle(
          //             color: ColorManager.primary, fontSize: 13.26.sp),
          //       ))),
          // ),
        ],
      ),
    );
  }
}
