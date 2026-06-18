import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:pop_course/config/constants/assets_manager.dart';
import 'package:pop_course/config/theme/color_manager.dart';
import 'package:pop_course/config/theme/styles_manager.dart';
import 'package:pop_course/core/common_widgets/default_loading_widget.dart';
import 'package:pop_course/core/common_widgets/default_sized_box.dart';
import 'package:pop_course/features/auth/widgets/error_text.dart';
import 'package:pop_course/features/buy_course_section/presentation/cubit/full_course_by_id_cubit.dart';
import 'package:pop_course/features/cart_section/presentation/cubit/add_to_cart/add_to_cart_cubit.dart';
import 'package:pop_course/features/cart_section/presentation/cubit/cart/cart_cubit.dart';
import 'package:pop_course/features/home/widgets/course_chapters_widgets/chapter_container_widget.dart';
import '../../../../config/constants/strings_manager.dart';
import '../../../../core/common_widgets/custom_toast.dart';
import '../../../home/widgets/course_chapters_widgets/course_chapters_app_bar.dart';

class CourseChaptersPage extends StatefulWidget {
  final String courseId;

  const CourseChaptersPage({super.key, required this.courseId});

  @override
  State<CourseChaptersPage> createState() => _CourseChaptersPageState();
}

class _CourseChaptersPageState extends State<CourseChaptersPage> {
  @override
  void initState() {
    super.initState();
    context.read<FullCourseByIdCubit>().getFullCourseById(id: widget.courseId);
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AddToCartCubit, AddToCartState>(
      listener: (context, state) {
        if (state is AddToCartSuccessState) {
          showToast("Item added to cart successfully");
          context.read<CartCubit>().getMyCart();
        } else if (state is AddToCartErrorState) {
          showToast(state.failure.error, backgroundColor: ColorManager.error);
        } else if (state is AddToCartLoadingState) {
          showToast("Loading...", backgroundColor: ColorManager.primary);
        }
      },
      child: BlocBuilder<FullCourseByIdCubit, FullCourseByIdState>(
        builder: (context, state) {
          return Scaffold(
              appBar: state is CourseByIDSuccessState
                  ? CourseChaptersAppBar(
                      title: state.fullCourseByIdModel.data.name,
                      image: state.fullCourseByIdModel.data.imageUrl,
                    )
                  : null,
              body: state is CourseByIdLoadingState
                  ? const DefaultLoadingWidget()
                  : state is CourseByIDSuccessState
                      ? SingleChildScrollView(
                          child: Column(
                            children: [
                              DefaultSizedBox.vertical(24.h),
                              Padding(
                                padding: EdgeInsets.symmetric(horizontal: 26.w),
                                child: Row(
                                  children: [
                                    SvgPicture.string(
                                      ImageAssets.progressIcon,
                                    ),
                                    DefaultSizedBox.horizontal(9.w),
                                    Text(
                                      AppStrings.yourProgress,
                                      style: getBoldStyle(
                                          color: ColorManager.primary,
                                          fontSize: 16.91.sp),
                                    ),
                                    const Spacer(),
                                    Text(
                                      "${state.fullCourseByIdModel.data.fullProgress}%",
                                      style: getBoldStyle(
                                          color: ColorManager.primary,
                                          fontSize: 16.91.sp),
                                    ),
                                  ],
                                ),
                              ),
                              DefaultSizedBox.vertical(19.h),
                              Padding(
                                padding: EdgeInsets.symmetric(horizontal: 25.w),
                                child: LinearProgressIndicator(
                                  value: state.fullCourseByIdModel.data
                                          .fullProgress /
                                      100,
                                  minHeight: 11.8.h,
                                  color: ColorManager.primary,
                                  backgroundColor:
                                      ColorManager.linearIndicatorBackColor,
                                  borderRadius: BorderRadius.circular(2.15.r),
                                ),
                              ),
                              DefaultSizedBox.vertical(38.h),
                              ListView.builder(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                padding: EdgeInsets.zero,
                                itemBuilder: (context, index) {
                                  return ChapterContainerWidget(
                                      courseData:
                                          state.fullCourseByIdModel.data,
                                      index: index);
                                },
                                itemCount: state
                                    .fullCourseByIdModel.data.chapters.length,
                              ),
                            ],
                          ),
                        )
                      : state is CourseByIdErrorState
                          ? Center(child: ErrorText(text: state.failure.error))
                          : Container());
        },
      ),
    );
  }
}
