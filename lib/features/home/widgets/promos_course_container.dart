import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_svg/svg.dart';
import 'dart:async';
import 'package:pop_course/config/theme/styles_manager.dart';
import 'package:pop_course/core/common_widgets/default_sized_box.dart';
import 'package:pop_course/features/buy_course_section/presentation/pages/course_buy_page.dart';
import '../../../config/constants/assets_manager.dart';
import '../../../config/constants/strings_manager.dart';
import '../../../config/theme/color_manager.dart';

class PromosCourseContainer extends StatefulWidget {
  final double width;
  final double height;
  final dynamic course;

  const PromosCourseContainer({
    super.key,
    this.width = 203.91,
    this.height = 193.12,
    this.course,
  });

  @override
  State<PromosCourseContainer> createState() => _PromosCourseContainerState();
}

class _PromosCourseContainerState extends State<PromosCourseContainer> {
  Timer? _timer;
  String _timeRemaining = "00:00:00";

  @override
  void initState() {
    super.initState();
    _updateTimeRemaining();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      _updateTimeRemaining();
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _updateTimeRemaining() {
    setState(() {
      _timeRemaining = getTimeRemainingUntil(
          widget.course.activeDiscount.endDate.toString());
    });
  }

  String getTimeRemainingUntil(String isoDate) {
    try {
      DateTime endDate = DateTime.parse(isoDate);
      DateTime now = DateTime.now();

      Duration difference = endDate.difference(now);

      if (difference.isNegative) {
        return "00 : 00 : 00";
      }

      int totalHours = difference.inHours;
      int minutes = difference.inMinutes.remainder(60);
      int seconds = difference.inSeconds.remainder(60);

      return '${totalHours.toString().padLeft(2, '0')} : ${minutes.toString().padLeft(2, '0')} : ${seconds.toString().padLeft(2, '0')}';
    } catch (e) {
      return "00 : 00 : 00";
    }
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => CourseBuyPage(
              courseId: widget.course.id,
            ),
          ),
        );
      },
      child: Container(
        width: widget.width,
        height: widget.height,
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
              clipBehavior: Clip.none,
              children: [
                SizedBox(
                  width: widget.width,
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
                            horizontal: 12.w,
                            vertical: 10.h,
                          ),
                          child: Row(
                            children: [
                              RichText(
                                text: TextSpan(
                                  children: [
                                    TextSpan(
                                      text: AppStrings.dollarSign,
                                      style: getSemiBoldStyle(
                                        color: ColorManager.white
                                            .withOpacity(0.67),
                                        fontSize: 12.95.sp,
                                      ).copyWith(
                                          decoration:
                                              TextDecoration.lineThrough),
                                    ),
                                    TextSpan(
                                      text: widget.course.fullPrice.toString(),
                                      style: getSemiBoldStyle(
                                        color: ColorManager.white
                                            .withOpacity(0.67),
                                        fontSize: 12.95.sp,
                                      ).copyWith(
                                          decoration:
                                              TextDecoration.lineThrough),
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(width: 7.w),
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
                                      text: widget
                                          .course.activeDiscount.newPrice
                                          .toString(),
                                      style: getBoldStyle(
                                        color: ColorManager.white,
                                        fontSize: 17.26.sp,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(width: 7.w),
                              Expanded(
                                child: Container(
                                  alignment: Alignment.centerRight,
                                  child: Text(
                                    AppStrings.lifeTime,
                                    style: getMediumStyle(
                                      color: ColorManager.white,
                                      fontSize: 13.76.sp,
                                    ),
                                    overflow: TextOverflow.ellipsis,
                                    maxLines: 1,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        child: Image.network(
                          widget.course.imageUrl,
                          fit: BoxFit.cover,
                          width: double.infinity,
                          height: double.infinity,
                        ),
                      )),
                ),
                Positioned(
                  top: 12,
                  left: -13,
                  child: Stack(
                    children: [
                      SvgPicture.asset(ImageAssets.rectangleShape),
                      Positioned.directional(
                        top: 5.42.h,
                        start: 16.72.w,
                        textDirection: TextDirection.ltr,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "Offer ends In:",
                              style: getRegularStyle(
                                color: Colors.white,
                                fontSize: 11.sp,
                              ),
                            ),
                            Text(
                              _timeRemaining,
                              style: getSemiBoldStyle(
                                color: Colors.white,
                                fontSize: 15.37.sp,
                              ),
                            ),
                            DefaultSizedBox.vertical(12.h),
                          ],
                        ),
                      ),
                    ],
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
                            "${widget.course.lessonsNum}",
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
                widget.course.name,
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
