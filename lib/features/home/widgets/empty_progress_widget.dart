import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:pop_course/config/constants/assets_manager.dart';
import 'package:pop_course/config/constants/strings_manager.dart';
import 'package:pop_course/config/theme/color_manager.dart';
import 'package:pop_course/config/theme/styles_manager.dart';
import 'package:pop_course/core/common_widgets/default_sized_box.dart';
import 'package:pop_course/features/view_all_courses_section/presentation/pages/view_all_courses_page.dart';

class EmptyProgressWidget extends StatelessWidget {
  const EmptyProgressWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18.r),
        border: Border.all(color: ColorManager.black.withOpacity(0.08)),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 26.w, vertical: 24.h),
        child: Row(
          children: [
            SvgPicture.asset(ImageAssets.emptyProgressAsset),
            DefaultSizedBox.horizontal(18.w),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    AppStrings.emptyProgressText,
                    style: getMediumStyle(
                      color: ColorManager.black,
                      fontSize: 17.sp,
                    ),
                    softWrap: true,
                  ),
                  DefaultSizedBox.vertical(8.h),
                  InkWell(
                    onTap: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const ViewAllCoursesPage(),
                          ));
                    },
                    child: Text(
                      AppStrings.exploreNow,
                      style: getSemiBoldStyle(
                        color: ColorManager.primary,
                        fontSize: 15.sp,
                      ),
                    ),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
