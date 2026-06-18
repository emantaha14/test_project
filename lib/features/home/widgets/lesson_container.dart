import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:pop_course/features/buy_course_section/presentation/widgets/free_container.dart';
import 'package:pop_course/features/cart_section/presentation/cubit/add_to_cart/add_to_cart_cubit.dart';
import '../../../config/constants/assets_manager.dart';
import '../../../config/theme/color_manager.dart';
import '../../../config/theme/styles_manager.dart';
import '../../../core/common_widgets/default_sized_box.dart';
import '../../buy_course_section/data/models/full_course_by_id_model.dart';
import '../../lesson_by_id/presentation/pages/course_lesson_page.dart';

class LessonContainer extends StatelessWidget {
  final Lesson lesson;
  final Data courseData;
  final int chapterIndex;
  final int lessonIndex;

  const LessonContainer(
      {super.key,
      required this.lesson,
      required this.courseData,
      required this.chapterIndex,
      required this.lessonIndex});

  @override
  Widget build(BuildContext context) {
    bool isFinished = courseData.userLessonProgress
        .any((progress) => progress.lessonId == lesson.id && progress.finished);
    return Padding(
      padding:
          EdgeInsets.only(left: 22.w, right: 29.w, top: 20.h, bottom: 20.h),
      child: InkWell(
        onTap: lesson.owned ?? false || lesson.price == "0.00"
            ? () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => CourseLessonPage(
                      lessonId: courseData
                          .chapters[chapterIndex].lessons[lessonIndex].id,
                      lessonIndex: lessonIndex,
                      chapterIndex: chapterIndex,
                      data: courseData,
                    ),
                  ),
                );
              }
            : null,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
                width: 63.w,
                height: 63.h,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8.82.r),
                  color: ColorManager.primary.withOpacity(0.15),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8.82.r),
                  child: Stack(
                    children: [
                      Image.network(
                        lesson.imageUrl,
                        fit: BoxFit.cover,
                        width: double.infinity,
                        height: double.infinity,
                      ),
                      Align(
                        alignment: Alignment.center,
                        child: SvgPicture.asset(
                          ImageAssets.videoPlayer,
                          width: 30.24.w,
                          height: 30.24.h,
                        ),
                      ),
                    ],
                  ),
                )),
            DefaultSizedBox.horizontal(11.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    lesson.title,
                    style: getSemiBoldStyle(
                        color: ColorManager.black, fontSize: 14.2.sp),
                    softWrap: true,
                    overflow: TextOverflow.visible,
                  ),
                  DefaultSizedBox.vertical(11.h),
                  Row(
                    children: [
                      SvgPicture.asset(
                        ImageAssets.videoIcon,
                        color: ColorManager.black.withOpacity(0.7),
                      ),
                      DefaultSizedBox.horizontal(10.w),
                      Text(
                        '${(lesson.durationSeconds ~/ 120) < 10 ? '0${lesson.durationSeconds ~/ 120}' : lesson.durationSeconds ~/ 120}:${lesson.durationSeconds ~/ 60 < 10 ? '0${lesson.durationSeconds ~/ 60}' : lesson.durationSeconds ~/ 60}:${lesson.durationSeconds}',
                        style: getRegularStyle(
                            color: ColorManager.black.withOpacity(0.71),
                            fontSize: 14.2.sp),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            DefaultSizedBox.horizontal(10.w),
            lesson.price == "0.00"
                ? FreeContainer(
                    width: 50.w,
                    height: 30.h,
                  )
                : lesson.owned ?? false || isFinished
                    ? const SizedBox.shrink()
                    // : lesson.price != null
                    //     ? Column(
                    //         children: [
                    //           InkWell(
                    //             onTap: () {
                    //               context
                    //                   .read<AddToCartCubit>()
                    //                   .addToCart(lessonId: lesson.id);
                    //             },
                    //             child: SvgPicture.asset(
                    //               ImageAssets.cartIcon,
                    //               color: ColorManager.primary,
                    //             ),
                    //           ),
                    //           DefaultSizedBox.horizontal(5.w),
                    //           Text(
                    //             '\$${lesson.price}',
                    //             style: getMediumStyle(
                    //               color: ColorManager.primary,
                    //               fontSize: 16.61.sp,
                    //             ),
                    //           ),
                    //         ],
                    //       )
                        : const SizedBox.shrink(),
          ],
        ),
      ),
    );
  }
}
