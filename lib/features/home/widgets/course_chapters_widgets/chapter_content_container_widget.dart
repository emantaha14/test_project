import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:pop_course/core/app/app.dart';
import 'package:pop_course/features/cart_section/presentation/cubit/add_to_cart/add_to_cart_cubit.dart';
import '../../../../config/constants/assets_manager.dart';
import '../../../../config/constants/strings_manager.dart';
import '../../../../config/theme/color_manager.dart';
import '../../../../config/theme/styles_manager.dart';
import '../../../../core/common_widgets/default_sized_box.dart';
import '../../../buy_course_section/data/models/full_course_by_id_model.dart';
import '../../../lesson_by_id/presentation/pages/course_lesson_page.dart';

class ChapterContentContainerWidget extends StatelessWidget {
  final Data courseData;
  final int chapterIndex;
  final int lessonIndex;

  const ChapterContentContainerWidget(
      {super.key,
      required this.courseData,
      required this.chapterIndex,
      required this.lessonIndex});

  @override
  Widget build(BuildContext context) {
    final lesson = courseData.chapters[chapterIndex].lessons[lessonIndex];
    bool isFinished = courseData.userLessonProgress
        .any((progress) => progress.lessonId == lesson.id && progress.finished);
    return Container(
      color: ColorManager.white,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 29.w, vertical: 18.h),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Expanded(
              child: InkWell(
                onTap: lesson.owned ?? false || lesson.price == "0.00"
                    ? () {
                        Navigator.push(

                          
                          context,
                          MaterialPageRoute(
                            builder: (context) => CourseLessonPage(
                              lessonId: courseData.chapters[chapterIndex]
                                  .lessons[lessonIndex].id,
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
                  children: [
                    isFinished
                        ? SvgPicture.asset(ImageAssets.roundedRightCheck)
                        : lesson.owned ?? false
                            ? const SizedBox.shrink()
                            : lesson.price == null
                                ? Padding(
                                    padding:
                                        EdgeInsets.symmetric(horizontal: 3.5.w),
                                    child:
                                        SvgPicture.asset(ImageAssets.lockIcon),
                                  )
                                : SvgPicture.asset(
                                    ImageAssets.lessonVideoPlayerIcon),
                    DefaultSizedBox.horizontal(14.w),
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                      clipBehavior: Clip.hardEdge,
                      child: Opacity(
                        opacity: lesson.owned ?? false || isFinished
                            ? 1
                            : lesson.price == null
                                ? 0.7
                                : 1,
                        child: Image.network(
                          lesson.imageUrl,
                          width: 37.2.w,
                          height: 37.2.h,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    DefaultSizedBox.horizontal(14.w),
                    Text(
                      lesson.title,
                      style: getSemiBoldStyle(
                          color: isFinished
                              ? ColorManager.darkGreen
                              : lesson.owned ?? false
                                  ? ColorManager.primary
                                  : lesson.price == null
                                      ? ColorManager.black.withOpacity(0.61)
                                      : ColorManager.black,
                          fontSize: 15.9.sp),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ),
            lesson.price == "0.00"
                ? Container(
                    width: 46.w,
                    height: 25.h,
                    decoration: BoxDecoration(
                      color: ColorManager.lightGreen,
                      borderRadius: BorderRadius.circular(5.72.r),
                    ),
                    child: Center(
                        child: Text(
                      AppStrings.free,
                      style: getSemiBoldStyle(
                          color: ColorManager.white, fontSize: 12.sp),
                    )),
                  )
                : lesson.owned ?? false || isFinished
                    ? const SizedBox.shrink()
                    : lesson.price != null
                        ? Column(
                            children: [
                              InkWell(
                                  onTap: () {
                                    // context.read<AddToCartCubit>().addToCart(
                                    //     lessonId: courseData
                                    //         .chapters[chapterIndex]
                                    //         .lessons[lessonIndex]
                                    //         .id);
                                  },
                                  child:
                                      SvgPicture.asset(ImageAssets.cartIcon)),
                              DefaultSizedBox.horizontal(10.w),
                              Text(
                                '\$${lesson.price}',
                                style: getSemiBoldStyle(
                                    color: ColorManager.primary,
                                    fontSize: 18.sp),
                              ),
                            ],
                          )
                        : const SizedBox.shrink(),
          ],
        ),
      ),
    );
  }
}
