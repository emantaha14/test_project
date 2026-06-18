import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import '../../../config/constants/assets_manager.dart';
import '../../../config/theme/color_manager.dart';
import '../../../config/theme/styles_manager.dart';

class CourseInformationRow extends StatelessWidget {
  final int numOfLessons;
  final int numOfQuizzes;
  final int numOfHours;
  final int numOfMin;

  const CourseInformationRow(
      {super.key,
      required this.numOfHours,
      required this.numOfLessons,
      required this.numOfQuizzes,
      required this.numOfMin});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SvgPicture.asset(ImageAssets.notesIcon),
        Padding(
          padding: EdgeInsets.only(left: 8.w, right: 26.w),
          child: Text(
            '${numOfLessons.toString()} lessons',
            style: getRegularStyle(
                color: ColorManager.black.withOpacity(0.45),
                fontSize: 16.22.sp),
          ),
        ),
        SvgPicture.asset(ImageAssets.questionIcon),
        Padding(
          padding: EdgeInsets.only(left: 8.w, right: 26.w),
          child: Text(
            '${numOfQuizzes.toString()} quizzes',
            style: getRegularStyle(
                color: ColorManager.black.withOpacity(0.45),
                fontSize: 16.22.sp),
          ),
        ),
        SvgPicture.asset(ImageAssets.videoIcon),
        Padding(
          padding: EdgeInsets.only(
            left: 8.w,
          ),
          child: Text(
            '${numOfHours.toString()}h ${numOfMin.toString()}min',
            style: getRegularStyle(
                color: ColorManager.black.withOpacity(0.45),
                fontSize: 16.22.sp),
          ),
        ),
      ],
    );
  }
}
