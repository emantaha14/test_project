import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pop_course/core/common_widgets/default_loading_widget.dart';
import 'package:pop_course/core/common_widgets/default_sized_box.dart';
import 'package:pop_course/features/home/widgets/course_container.dart';
import 'package:pop_course/features/view_all_courses_section/presentation/cubit/all_courses_cubit.dart';
import 'package:pop_course/features/view_all_courses_section/presentation/cubit/search_all_courses/search_all_courses_cubit.dart';
import '../../../../config/constants/assets_manager.dart';
import '../../../../config/constants/strings_manager.dart';
import '../../../../config/theme/color_manager.dart';
import '../../../../config/theme/styles_manager.dart';
import '../../../../core/common_widgets/search_results_shimmer.dart';
import '../../../home/widgets/search_bar_widget.dart';

class ViewAllCoursesPage extends StatelessWidget {
  const ViewAllCoursesPage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              DefaultSizedBox.vertical(30.h),
              Padding(
                padding: EdgeInsets.only(
                    left: 30.w, right: 45.w, top: 30.h, bottom: 30.h),
                child: Row(
                  children: [
                    IconButton(
                        onPressed: () {
                          Navigator.maybePop(context);
                        },
                        icon: const Icon(Icons.arrow_back_ios_new)),
                    Text(
                      AppStrings.allCourses,
                      style: getSemiBoldStyle(
                          color: ColorManager.black, fontSize: 18.sp),
                    ),
                    const Spacer(),
                    // InkWell(
                    //   onTap: () {},
                    //   child: Container(
                    //     width: 139.w,
                    //     height: 36.h,
                    //     decoration: BoxDecoration(
                    //       borderRadius: BorderRadius.circular(14.44.r),
                    //       border: Border.all(
                    //         width: 0.85,
                    //         color: ColorManager.primary,
                    //       ),
                    //     ),
                    //     child: Center(
                    //       child: Text(
                    //         AppStrings.requestCourse,
                    //         style: getLightStyle(
                    //             color: ColorManager.primary, fontSize: 15.sp),
                    //       ),
                    //     ),
                    //   ),
                    // )
                  ],
                ),
              ),
              Center(
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 40.w),
                  width: double.infinity,
                  height: 69.h,
                  child: CustomTextField(
                    labelText: AppStrings.searchYourCourse,
                    onChanged: (String value) {
                      if (value.isEmpty) {
                        context.read<SearchAllCoursesCubit>().resetSearch();
                      }
                    },
                    onSubmitted: (String value) {
                      if (value.isEmpty) {
                        context.read<SearchAllCoursesCubit>().resetSearch();
                      } else {
                        context
                            .read<SearchAllCoursesCubit>()
                            .searchAllCourses(allCoursesSearchQuery: value);
                      }
                    },
                    // suffixIcon: Image.asset(ImageAssets.filterIcon),
                  ),
                ),
              ),
              DefaultSizedBox.vertical(32.h),
              BlocBuilder<SearchAllCoursesCubit, SearchAllCoursesState>(
                builder: (context, state) {
                  if (state is SearchAllCoursesSuccessState) {
                    return ListView.builder(
                      shrinkWrap: true,
                      physics: const BouncingScrollPhysics(),
                      itemCount: state
                          .allCoursesSearchResponse.allCoursesSearchData.length,
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: EdgeInsets.symmetric(
                              vertical: 8.w, horizontal: 40.w),
                          child: CourseContainer(
                            course: state.allCoursesSearchResponse
                                .allCoursesSearchData[index],
                            width: double.infinity,
                            height: 257.h,
                          ),
                        );
                      },
                    );
                  } else if (state is SearchAllCoursesLoadingState) {
                    return const DefaultSearchResultsShimmer();
                  }
                  return BlocBuilder<AllCoursesCubit, AllCoursesState>(
                    builder: (context, state) {
                      if (state is AllCoursesSuccessState) {
                        return SizedBox(
                          width: 348.w,
                          child: ListView.builder(
                            shrinkWrap: true,
                            physics: const BouncingScrollPhysics(),
                            itemCount: state.allCoursesModel.data.length,
                            itemBuilder: (context, index) {
                              return Padding(
                                padding: EdgeInsets.symmetric(vertical: 8.w),
                                child: CourseContainer(
                                  course: state.allCoursesModel.data[index],
                                  width: 348.w,
                                  height: 257.h,
                                ),
                              );
                            },
                          ),
                        );
                      } else if (state is AllCoursesErrorState) {
                        Center(
                          child: Text(
                            state.failure.error,
                            style: getMediumStyle(
                                color: ColorManager.error, fontSize: 18.sp),
                          ),
                        );
                      } else if (state is AllCoursesLoadingState) {
                        return const DefaultLoadingWidget();
                      }
                      return Container();
                    },
                  );
                },
              ),
              DefaultSizedBox.vertical(30.h),
            ],
          ),
        ),
      ),
    );
  }
}
