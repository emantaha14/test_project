import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:pop_course/core/app/app.dart';
import 'package:pop_course/features/buy_course_section/data/models/full_course_by_id_model.dart';
import 'package:pop_course/features/buy_course_section/presentation/widgets/free_container.dart';
import 'package:pop_course/features/cart_section/presentation/cubit/add_to_cart/add_to_cart_cubit.dart';
import '../../../config/constants/assets_manager.dart';
import '../../../config/theme/color_manager.dart';
import '../../../config/theme/styles_manager.dart';
import '../../../core/common_widgets/default_sized_box.dart';
import 'lesson_container.dart';

class CourseContentTitle extends StatefulWidget {
  final int chapterIndex;
  final Chapter chapter;
  final Data courseData;

  const CourseContentTitle(
      {super.key,
      required this.chapterIndex,
      required this.chapter,
      required this.courseData});

  @override
  CourseContentTitleState createState() => CourseContentTitleState();
}

class CourseContentTitleState extends State<CourseContentTitle> {
  bool showCourses = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        InkWell(
          onTap: () {
            setState(() {
              showCourses = !showCourses;
            });
          },
          child: Container(
            decoration: BoxDecoration(
              borderRadius: widget.chapterIndex == 0
                  ? BorderRadius.only(
                      topLeft: Radius.circular(9.r),
                      topRight: Radius.circular(9.r))
                  : widget.chapterIndex == 4
                      ? BorderRadius.only(
                          bottomLeft: Radius.circular(9.r),
                          bottomRight: Radius.circular(9.r))
                      : BorderRadius.zero,
              color: showCourses ? ColorManager.primary : Colors.grey[100],
            ),
            height: 100.h, // Fixed height
            padding: EdgeInsets.symmetric(horizontal: 15.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Text(
                      //   'Chapter ${widget.index + 1}:',
                      //   style: getSemiBoldStyle(
                      //     color: showCourses
                      //         ? ColorManager.white
                      //         : ColorManager.black.withOpacity(0.62),
                      //     fontSize: 16.61.sp,
                      //   ),
                      // ),
                      // SizedBox(height: 5.h),
                      Text(
                        widget.chapter.title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: getSemiBoldStyle(
                          color: showCourses
                              ? ColorManager.white
                              : ColorManager.black.withOpacity(0.62),
                          fontSize: 14.sp,
                        ),
                      ),
                    ],
                  ),
                ),
                DefaultSizedBox.horizontal(25.w),
                Icon(
                  showCourses
                      ? Icons.keyboard_arrow_up_rounded
                      : Icons.keyboard_arrow_down_rounded,
                  color: showCourses
                      ? ColorManager.white.withOpacity(0.6)
                      : ColorManager.black.withOpacity(0.64),
                  size: 30.r,
                ),
                DefaultSizedBox.horizontal(35.w),
                widget.chapter.price == "0.00"
                    ? FreeContainer(
                        width: 47.81.w,
                        height: 23.14.h,
                      )
                    : widget.chapter.owned ||
                            widget.chapter.price == null ||
                            widget.chapter.price == ''
                        ? const SizedBox.shrink()
                        // : widget.chapter.price != null
                        //     ? Column(
                        //         mainAxisAlignment: MainAxisAlignment.center,
                        //         children: [
                        //           InkWell(
                        //             onTap: () {
                        //               context.read<AddToCartCubit>().addToCart(
                        //                   chapterId: widget.chapter.id);
                        //             },
                        //             child: SvgPicture.asset(
                        //               ImageAssets.cartIcon,
                        //               color: showCourses
                        //                   ? ColorManager.white
                        //                   : ColorManager.primary,
                        //             ),
                        //           ),
                        //           DefaultSizedBox.horizontal(5.w),
                        //           Text(
                        //             '\$${widget.chapter.price}',
                        //             style: getMediumStyle(
                        //               color: showCourses
                        //                   ? ColorManager.white
                        //                   : ColorManager.primary,
                        //               fontSize: 16.61.sp,
                        //             ),
                        //           ),
                        //         ],
                        //       )
                        //     :
                        : const SizedBox.shrink(),
              ],
            ),
          ),
        ),
        if (showCourses)
          ListView.builder(
            padding: EdgeInsets.symmetric(vertical: 5.h),
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: widget.chapter.lessons.length,
            itemBuilder: (context, index) {
              return Column(
                children: [
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 8.0.h),
                    child: LessonContainer(
                      courseData: widget.courseData,
                      lesson: widget.chapter.lessons[index],
                      lessonIndex: index,
                      chapterIndex: widget.chapterIndex,
                    ),
                  ),
                  if (index != widget.chapter.lessons.length - 1)
                    Divider(
                      color: ColorManager.black.withOpacity(0.26),
                      thickness: 1.h,
                    ),
                ],
              );
            },
          )
      ],
    );
  }
}
