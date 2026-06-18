import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pop_course/core/app/app_prefs.dart';
import '../../config/constants/strings_manager.dart';
import '../../config/routing/routes_manager.dart';
import '../../config/theme/color_manager.dart';
import '../../config/theme/styles_manager.dart';
import '../app/di.dart';

showDialogFun(BuildContext context,
    {required String title, required String subtitle}) {
  final AppPrefs _appPrefs = sl<AppPrefs>();
  return showDialog(
    context: context,
    builder: (context) {
      return Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10.27.r),
        ),
        child: Container(
          width: 372.w,
          height: 204.26.h,
          padding: EdgeInsets.only(left: 38.w, top: 30.h),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10.27.r),
            color: ColorManager.white,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                title,
                style: getSemiBoldStyle(
                  color: ColorManager.primary,
                  fontSize: 18.sp,
                ),
              ),
              Padding(
                padding: EdgeInsets.only(top: 20.h, bottom: 30.h),
                child: Text(
                  subtitle,
                  style: getRegularStyle(
                    color: ColorManager.black,
                    fontSize: 17.sp,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              Padding(
                padding: EdgeInsets.only(right: 35.w),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    SizedBox(
                      width: 117.53.w,
                      height: 38.93.h,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.of(context).pop();
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: ColorManager.white,
                          side: BorderSide(color: ColorManager.primary),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8.r),
                          ),
                        ),
                        child: Text(
                          AppStrings.cancel,
                          style: getRegularStyle(
                            color: ColorManager.primary,
                            fontSize: 16.sp,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(
                      width: 117.53.w,
                      height: 38.93.h,
                      child: ElevatedButton(
                        onPressed: () {
                          _appPrefs.removeToken();
                          _appPrefs.setLoggedOut();
                          Navigator.pushNamedAndRemoveUntil(
                            context,
                            Routes.loginRoute,
                            (route) => false,
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: ColorManager.error,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8.r),
                          ),
                        ),
                        child: Text(
                          AppStrings.yes,
                          style: getRegularStyle(
                            color: ColorManager.white,
                            fontSize: 16.sp,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
}
