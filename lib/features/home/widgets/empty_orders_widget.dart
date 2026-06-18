import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:pop_course/config/constants/assets_manager.dart';
import 'package:pop_course/config/constants/strings_manager.dart';
import 'package:pop_course/config/theme/color_manager.dart';
import 'package:pop_course/config/theme/styles_manager.dart';
import 'package:pop_course/core/common_widgets/default_sized_box.dart';
import 'package:pop_course/features/view_all_courses_section/presentation/pages/view_all_courses_page.dart';

class EmptyOrdersWidget extends StatelessWidget {
  const EmptyOrdersWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 15.h, horizontal: 23.w),
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: ColorManager.primary,
          borderRadius: BorderRadius.circular(11.r),
        ),
        child: Padding(
          padding:
              EdgeInsets.only(top: 16.h, bottom: 34.h, right: 40.w, left: 40.w),
          child: Column(
            children: [
              SvgPicture.asset(ImageAssets.emptyCoursesIcons),
              DefaultSizedBox.vertical(15.h),
              Text(
                AppStrings.emptyOrdersText,
                style:
                    getRegularStyle(color: ColorManager.white, fontSize: 21.sp),
              ),
              DefaultSizedBox.vertical(30.h),
              InkWell(
                onTap: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const ViewAllCoursesPage(),
                      ));
                },
                child: Text(
                  AppStrings.orderNow,
                  style: getSemiBoldStyle(
                      color: ColorManager.white, fontSize: 15.sp),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
