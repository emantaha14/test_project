import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:pop_course/config/theme/styles_manager.dart';
import 'package:pop_course/core/common_widgets/default_sized_box.dart';
import '../../../config/constants/assets_manager.dart';
import '../../../config/theme/color_manager.dart';


class AccInfoContainer extends StatelessWidget {
  const AccInfoContainer(
      {super.key,
      required this.border,
      required this.icon,
      required this.title,
      this.color = const Color(0xff0E3E88), this.onTab});

  final int border;
  final Widget icon;
  final String title;
  final Color color;
  final void Function()? onTab;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTab,
      child: Container(
        width: 375.w,
        height: 64.h,
        decoration: BoxDecoration(
            color: ColorManager.lightWhite,
            borderRadius: border == 0
                ? BorderRadius.only(
                    topRight: Radius.circular(15.r),
                    topLeft: Radius.circular(15.r))
                : border == 1
                    ? BorderRadius.zero
                    : BorderRadius.only(
                        bottomLeft: Radius.circular(15.r),
                        bottomRight: Radius.circular(15.r))),
        child: Padding(
          padding:  EdgeInsets.symmetric(horizontal: 25.w),
          child: Row(
            children: [
              icon,
              DefaultSizedBox.horizontal(14.w),
              Text(title, style: getRegularStyle(color: color, fontSize: 17.sp),),
              const Spacer(),
              SvgPicture.asset(ImageAssets.iosArrow, color: color,),
            ],
          ),
        ),
      ),
    );
  }
}
