import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:pop_course/features/buy_course_section/data/models/full_course_by_id_model.dart';
import 'package:pop_course/features/cart_section/presentation/cubit/add_to_cart/add_to_cart_cubit.dart';
import 'package:pop_course/features/home/widgets/course_chapters_widgets/chapter_content_container_widget.dart';
import '../../../../config/constants/assets_manager.dart';
import '../../../../config/constants/strings_manager.dart';
import '../../../../config/theme/color_manager.dart';
import '../../../../config/theme/styles_manager.dart';
import '../../../../core/common_widgets/default_sized_box.dart';

class ChapterContainerWidget extends StatefulWidget {
  final Data courseData;
  final int index;

  const ChapterContainerWidget(
      {super.key, required this.courseData, required this.index});

  @override
  ChapterContainerWidgetState createState() => ChapterContainerWidgetState();
}

class ChapterContainerWidgetState extends State<ChapterContainerWidget> {
  bool showContent = false;

  @override
  Widget build(BuildContext context) {
    final chapter = widget.courseData.chapters[widget.index];
    return Container(
      decoration: BoxDecoration(
          color: ColorManager.chapterBackGroundColor,
          border: Border(
            bottom: BorderSide(
              color: !showContent
                  ? Colors.grey[300] ?? Colors.transparent
                  : Colors.transparent,
              width: 1.0.w,
            ),
          )),
      child: Column(
        children: [
          InkWell(
            onTap: () {
              setState(() {
                showContent = !showContent;
              });
            },
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 40.87.w),
              child: SizedBox(
                height: 88.h,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Opacity(
                      opacity: chapter.owned
                          ? 1
                          : chapter.price == null || chapter.price == ''
                              ? 0.5
                              : 1,
                      child: SvgPicture.asset(ImageAssets.bookIcon),
                    ),
                    DefaultSizedBox.horizontal(13.35.w),
                    Expanded(
                      child: Text(
                        chapter.title,
                        style: getSemiBoldStyle(
                            color: chapter.owned
                                ? ColorManager.black.withOpacity(0.72)
                                : chapter.price == null || chapter.price == ''
                                    ? ColorManager.black.withOpacity(0.4)
                                    : ColorManager.black.withOpacity(0.72),
                            fontSize: 18.29.sp),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Icon(
                      size: 30,
                      showContent
                          ? Icons.keyboard_arrow_up_rounded
                          : Icons.keyboard_arrow_down_rounded,
                      color: ColorManager.black.withOpacity(0.6),
                    ),
                    DefaultSizedBox.horizontal(12.w),
                    chapter.price == "0.00"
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
                        : chapter.owned ||
                                chapter.price == null ||
                                chapter.price == ''
                            ? const SizedBox.shrink()
                            : chapter.price != null
                                ? Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      InkWell(
                                          onTap: () {
                                            // context
                                            //     .read<AddToCartCubit>()
                                            //     .addToCart(
                                            //         chapterId: chapter.id);
                                          },
                                          child: SvgPicture.asset(
                                              ImageAssets.cartIcon)),
                                      DefaultSizedBox.horizontal(10.w),
                                      Text(
                                        '\$${chapter.price}',
                                        style: getSemiBoldStyle(
                                            color: ColorManager.primary,
                                            fontSize: 18.sp),
                                      ),
                                    ],
                                  )
                                : const SizedBox.shrink()
                  ],
                ),
              ),
            ),
          ),
          if (showContent)
            ListView.builder(
              padding: EdgeInsets.symmetric(vertical: 5.h),
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount:
                  widget.courseData.chapters[widget.index].lessons.length,
              itemBuilder: (context, index) {
                return ChapterContentContainerWidget(
                  lessonIndex: index,
                  chapterIndex: widget.index,
                  courseData: widget.courseData,
                );
              },
            ),
        ],
      ),
    );
  }
}
