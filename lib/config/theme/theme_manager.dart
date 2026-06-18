import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pop_course/config/theme/styles_manager.dart';
import '../constants/values_manager.dart';
import 'color_manager.dart';
import 'font_manager.dart';

ThemeData getApplicationTheme() {
  return ThemeData(
      // main colors
      scaffoldBackgroundColor: ColorManager.white,
      primaryColor: ColorManager.primary,

      // cardView theme
      cardTheme: CardThemeData(
        color: ColorManager.white,
        shadowColor: ColorManager.lightGrey,
        elevation: AppSize.elevationTheme,
      ),
      appBarTheme: AppBarTheme(
          centerTitle: false,
          color: ColorManager.primary,
          elevation: AppSize.elevationTheme,
          shadowColor: ColorManager.lightGrey,
          titleTextStyle: getRegularStyle(
            color: ColorManager.white,
            fontSize: FontSizeManager.s16,
          )),
      // button theme
      buttonTheme: ButtonThemeData(
          shape: const StadiumBorder(),
          disabledColor: ColorManager.lightGrey,
          buttonColor: ColorManager.primary,
          splashColor: ColorManager.primary),
      // elevated button theme
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          textStyle: getBoldStyle(
              color: ColorManager.white, fontSize: FontSizeManager.s24),
          backgroundColor: ColorManager.primary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(23.r),
          ),
        ),
      ),

      // text theme
      textTheme: TextTheme(
        displayLarge: getBoldStyle(
            color: ColorManager.white, fontSize:40.sp),
        headlineLarge: getSemiBoldStyle(
            color: ColorManager.white, fontSize: 21.sp),
        titleLarge: getBoldStyle(
            color: ColorManager.primary, fontSize: 40.sp),
        headlineMedium: getBoldStyle(
            color: ColorManager.primary, fontSize: 29.sp),
        titleMedium: getSemiBoldStyle(
            color: ColorManager.black54, fontSize: 14.sp),




        bodyLarge: getRegularStyle(color: ColorManager.white),
        bodySmall: getRegularStyle(color: ColorManager.lightGrey),
        labelSmall: getRegularStyle(color: ColorManager.white),
        titleSmall: getRegularStyle(
            color: ColorManager.white, fontSize: FontSizeManager.s16),
        displayMedium: getBoldStyle(
            color: ColorManager.primary, fontSize: FontSizeManager.s12),
      ),

      // input theme
      inputDecorationTheme: InputDecorationTheme(
        contentPadding:  EdgeInsets.symmetric(
        vertical: 25.h,
      ),
        hintStyle: getRegularStyle(
            color: ColorManager.lightGrey, fontSize: FontSizeManager.s15),
        labelStyle: getMediumStyle(
            color: ColorManager.lightGrey, fontSize: FontSizeManager.s15),
        errorStyle: getRegularStyle(color: ColorManager.error),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: ColorManager.darGrey, width: 2.w),
          borderRadius:  BorderRadius.all(
            Radius.circular(17.r),
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide:
              BorderSide(color: ColorManager.primary, width: 3.w),
          borderRadius:  BorderRadius.all(
            Radius.circular(17.r),
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderSide:
              BorderSide(color: ColorManager.error, width: 2.w),
          borderRadius:  BorderRadius.all(
            Radius.circular(17.r),
          ),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderSide:
              BorderSide(color: ColorManager.error, width: 2.w),
          borderRadius:  BorderRadius.all(
            Radius.circular(17.r),
          ),
        ),
      )
  );
}
