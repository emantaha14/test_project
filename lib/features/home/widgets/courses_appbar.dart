import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../config/constants/strings_manager.dart';
import '../../../config/theme/color_manager.dart';
import '../../../config/theme/styles_manager.dart';

class CoursesAppBar extends StatelessWidget implements PreferredSizeWidget {
  final TabController tabController;

  const CoursesAppBar({super.key, required this.tabController});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      bottom: TabBar(
        controller: tabController,
        dividerColor: ColorManager.white,
        indicatorColor: ColorManager.primary,
        indicatorSize: TabBarIndicatorSize.tab,
        labelStyle:
            getSemiBoldStyle(color: ColorManager.primary, fontSize: 20.sp),
        overlayColor: WidgetStateProperty.all(Colors.transparent),
        unselectedLabelStyle:
            getMediumStyle(color: ColorManager.black, fontSize: 20.sp),
        indicatorWeight: 4.sp,
        tabs: <Widget>[
          Padding(
            padding: EdgeInsets.only(bottom: 20.h),
            child: const Tab(
              text: AppStrings.myCourses,
            ),
          ),
          Padding(
            padding: EdgeInsets.only(bottom: 20.h),
            child: const Tab(
              text: AppStrings.allCourses,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(100.h);
}
