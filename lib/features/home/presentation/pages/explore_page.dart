import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pop_course/features/home/presentation/cubit/explore_courses/explore_courses_cubit.dart';
import 'package:pop_course/features/home/presentation/cubit/explore_courses/explore_courses_state.dart';
import 'package:shimmer/shimmer.dart';
import 'package:pop_course/config/theme/styles_manager.dart';
import 'package:pop_course/core/common_widgets/default_sized_box.dart';
import 'package:pop_course/core/helper/constants.dart';
import 'package:pop_course/features/auth/widgets/error_text.dart';
import 'package:pop_course/features/home/presentation/cubit/page_index_cubit.dart';
import 'package:pop_course/features/my_courses_section/presentation/cubit/my_courses_cubit.dart';
import 'package:pop_course/features/view_all_courses_section/presentation/cubit/popular_courses_cubit.dart';
import '../../../../config/constants/strings_manager.dart';
import '../../../../config/theme/color_manager.dart';
import '../../../../core/common_widgets/search_results_shimmer.dart';
import '../../../buy_course_section/presentation/pages/course_chapters_page.dart';
import '../../widgets/course_container.dart';
import '../../widgets/courses_type_title.dart';
import '../../widgets/empty_progress_widget.dart';
import '../../widgets/popular_course_container.dart';
import '../../widgets/progress_container.dart';
import '../../widgets/promos_course_container.dart';
import '../../widgets/start_learning_container.dart';
import '../../widgets/view_all_row.dart';
import '../cubit/index_cubit.dart';

class ExplorePage extends StatefulWidget {
  const ExplorePage({super.key});

  @override
  State<ExplorePage> createState() => _ExplorePageState();
}

class _ExplorePageState extends State<ExplorePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 30.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              DefaultSizedBox.vertical(40.h),
              RichText(
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: AppStrings.hello,
                      style: getRegularStyle(
                        color: ColorManager.darkPrimary,
                        fontSize: 25.sp,
                      ),
                    ),
                    TextSpan(
                      text: "${UserInformation().fullName?.split(' ').first}!",
                      style: getBoldStyle(
                        color: ColorManager.darkPrimary,
                        fontSize: 25.sp,
                      ),
                    ),
                  ],
                ),
              ),
              DefaultSizedBox.vertical(20.h),
              const StartLearningContainer(),
              DefaultSizedBox.vertical(25.h),
              BlocBuilder<ExploreCoursesCubit, ExploreCoursesState>(
                builder: (context, state) {
                  if (state is ExploreCoursesSuccessState) {
                    return ListView.builder(
                      shrinkWrap: true,
                      physics: const BouncingScrollPhysics(),
                      itemCount: state
                          .allCoursesSearchResponse.allCoursesSearchData.length,
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: EdgeInsets.symmetric(
                              vertical: 8.w, horizontal: 8.w),
                          child: CourseContainer(
                            course: state.allCoursesSearchResponse
                                .allCoursesSearchData[index],
                            width: double.infinity,
                            height: 257.h,
                          ),
                        );
                      },
                    );
                  } else if (state is ExploreCoursesLoadingState) {
                    return DefaultSearchResultsShimmer(
                      horizontalPadding: 8.w,
                    );
                  }
                  return Column(
                    children: [
                      ViewAllRow(
                        fontSize: 22.sp,
                        onPressed: () {
                          context.read<PageIndexCubit>().setPage(1);
                          context.read<IndexCubit>().indexEqualsOne();
                        },
                        text: AppStrings.popularCourses,
                      ),
                      DefaultSizedBox.vertical(18.h),
                      BlocBuilder<PopularCoursesCubit, PopularCoursesState>(
                        builder: (context, state) {
                          if (state is PopularCoursesSuccessState) {
                            final coursesWithDiscounts = state.popularCoursesModel.data
                                .where((course) => course.activeDiscount != null)
                                .toList();

                            final coursesWithoutDiscounts = state.popularCoursesModel.data
                                .where((course) => course.activeDiscount == null)
                                .toList();

                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                if (coursesWithDiscounts.isNotEmpty) ...[
                                  const CoursesTypeTitle(courseType: "Promos"),
                                  DefaultSizedBox.vertical(18.h),
                                  SizedBox(
                                    height: 220.h,
                                    child: ListView.builder(
                                      physics: const BouncingScrollPhysics(),
                                      scrollDirection: Axis.horizontal,
                                      itemCount: coursesWithDiscounts.length >= 10
                                          ? 10
                                          : coursesWithDiscounts.length,
                                      itemBuilder: (context, index) {
                                        return Padding(
                                          padding: EdgeInsets.symmetric(
                                            horizontal: 7.w,
                                            vertical: 6.h,
                                          ),
                                          child: PromosCourseContainer(
                                            course: coursesWithDiscounts[index],
                                          ),
                                        );
                                      },
                                    ),
                                  ),
                                  DefaultSizedBox.vertical(18.h),
                                ],

                                if (coursesWithoutDiscounts.isNotEmpty) ...[
                                  const CoursesTypeTitle(courseType: "Popular"),
                                  DefaultSizedBox.vertical(18.h),
                                  SizedBox(
                                    height: 220.h,
                                    child: ListView.builder(
                                      physics: const BouncingScrollPhysics(),
                                      scrollDirection: Axis.horizontal,
                                      itemCount: coursesWithoutDiscounts.length >= 10
                                          ? 10
                                          : coursesWithoutDiscounts.length,
                                      itemBuilder: (context, index) {
                                        return Padding(
                                          padding: EdgeInsets.symmetric(
                                            horizontal: 10.w,
                                            vertical: 6.h,
                                          ),
                                          child: PopularCourseContainer(
                                            course: coursesWithoutDiscounts[index],
                                          ),
                                        );
                                      },
                                    ),
                                  ),
                                ],
                              ],
                            );
                          } else if (state is PopularCoursesErrorState) {
                            return Center(
                              child: ErrorText(text: state.failure.error),
                            );
                          } else if (state is PopularCoursesLoadingState) {
                            return _buildPopularCoursesShimmer();
                          }
                          return Container();
                        },
                      ),
                      DefaultSizedBox.vertical(20.h),
                      ViewAllRow(
                        text: AppStrings.yourProgress,
                        fontSize: 22.sp,
                        onPressed: () {
                          context.read<PageIndexCubit>().secondPage();
                          context.read<IndexCubit>().indexEqualsZero();
                        },
                      ),
                      DefaultSizedBox.vertical(10.h),
                      BlocBuilder<MyCoursesCubit, MyCoursesState>(
                        builder: (context, state) {
                          if (state is MyCoursesSuccessState) {
                            if (state.myCourses.myCoursesData.isEmpty) {
                              return const EmptyProgressWidget();
                            }
                            return ListView.builder(
                              padding: EdgeInsets.zero,
                              shrinkWrap: true,
                              physics: const BouncingScrollPhysics(),
                              itemCount: state.myCourses.myCoursesData.length,
                              itemBuilder: (context, index) {
                                return Padding(
                                  padding: EdgeInsets.symmetric(vertical: 8.h),
                                  child: InkWell(
                                    onTap: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) =>
                                              CourseChaptersPage(
                                            courseId: state.myCourses
                                                .myCoursesData[index].id,
                                          ),
                                          fullscreenDialog: true,
                                        ),
                                      );
                                    },
                                    child: ProgressContainer(
                                      myCourseData:
                                          state.myCourses.myCoursesData[index],
                                    ),
                                  ),
                                );
                              },
                            );
                          } else if (state is MyCoursesErrorState) {
                            return Center(
                              child: ErrorText(text: state.failure.error),
                            );
                          } else if (state is MyCoursesLoadingState) {
                            return _buildMyCoursesShimmer();
                          }
                          return Container();
                        },
                      ),
                    ],
                  );
                },
              )
            ],
          ),
        ),
      ),
    );
  }

  // Shimmer effect for Popular Courses
  Widget _buildPopularCoursesShimmer() {
    return SizedBox(
      height: 240.h,
      child: ListView.builder(
        physics: const BouncingScrollPhysics(),
        scrollDirection: Axis.horizontal,
        itemCount: 5,
        itemBuilder: (context, index) {
          return Padding(
            padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
            child: Shimmer.fromColors(
              baseColor: Colors.grey[300]!,
              highlightColor: Colors.grey[100]!,
              child: Container(
                width: 238.w,
                height: 240.h,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18.r),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  // Shimmer effect for My Courses
  Widget _buildMyCoursesShimmer() {
    return ListView.builder(
      padding: EdgeInsets.zero,
      shrinkWrap: true,
      physics: const BouncingScrollPhysics(),
      itemCount: 3,
      // Number of shimmer placeholders
      itemBuilder: (context, index) {
        return Padding(
          padding: EdgeInsets.symmetric(vertical: 8.h),
          child: Shimmer.fromColors(
            baseColor: Colors.grey[300]!,
            highlightColor: Colors.grey[100]!,
            child: Container(
              width: 368.w,
              height: 101.h,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18.r),
              ),
            ),
          ),
        );
      },
    );
  }
}
