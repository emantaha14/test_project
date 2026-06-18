import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pop_course/config/theme/color_manager.dart';
import 'package:pop_course/config/theme/styles_manager.dart';
import 'package:pop_course/features/my_courses_section/presentation/cubit/my_courses_cubit.dart';
import 'package:pop_course/features/my_courses_section/presentation/cubit/search_my_courses/search_my_courses_cubit.dart';
import 'package:pop_course/features/my_courses_section/presentation/cubit/search_my_courses/search_my_courses_state.dart';
import 'package:pop_course/features/my_courses_section/presentation/widgets/my_courses_container.dart';

import '../../../../config/constants/strings_manager.dart';
import '../../../../core/common_widgets/default_sized_box.dart';
import '../../../../core/common_widgets/search_results_shimmer.dart';
import '../../../home/widgets/course_container.dart';
import '../../../home/widgets/search_bar_widget.dart';
import '../../../buy_course_section/presentation/pages/course_chapters_page.dart';
import '../widgets/empty_courses.dart';

class MyCoursesPage extends StatefulWidget {
  const MyCoursesPage({super.key});

  @override
  State<MyCoursesPage> createState() => _MyCoursesPageState();
}

class _MyCoursesPageState extends State<MyCoursesPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          DefaultSizedBox.vertical(30.h),
          SizedBox(
            width: 377.w,
            height: 69.h,
            child: CustomTextField(
              labelText: AppStrings.searchYourCourse,
              onChanged: (String value) {
                if (value.isEmpty) {
                  context.read<SearchMyCoursesCubit>().resetSearch();
                }
              },
              onSubmitted: (String value) {
                if (value.isEmpty) {
                  context.read<SearchMyCoursesCubit>().resetSearch();
                } else {
                  context
                      .read<SearchMyCoursesCubit>()
                      .searchMyCourses(allCoursesSearchQuery: value);
                }
              },
            ),
          ),
          DefaultSizedBox.vertical(25.h),
          BlocBuilder<SearchMyCoursesCubit, SearchMyCoursesState>(
            builder: (context, state) {
              if (state is SearchMyCoursesSuccessState) {
                return Expanded(
                  child: ListView.builder(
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
                  ),
                );
              } else if (state is SearchMyCoursesLoadingState) {
                return const Expanded(child: DefaultSearchResultsShimmer());
              }
              return BlocBuilder<MyCoursesCubit, MyCoursesState>(
                builder: (context, state) {
                  if (state is MyCoursesSuccessState) {
                    if (state.myCourses.myCoursesData.isEmpty) {
                      return const EmptyCourses();
                    }
                    return Expanded(
                      child: ListView.builder(
                        physics: const BouncingScrollPhysics(),
                        itemCount: state.myCourses.myCoursesData.length,
                        itemBuilder: (context, index) {
                          return Padding(
                            padding: EdgeInsets.symmetric(
                                horizontal: 23.w, vertical: 12.5.h),
                            child: InkWell(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => CourseChaptersPage(
                                      courseId: state
                                          .myCourses.myCoursesData[index].id,
                                    ),
                                    fullscreenDialog: true,
                                  ),
                                );
                              },
                              child: MyCoursesContainer(
                                index: index,
                                myCourses: state.myCourses.myCoursesData,
                              ),
                            ),
                          );
                        },
                      ),
                    );
                  } else if (state is MyCoursesLoadingState) {
                    return const Expanded(child: DefaultSearchResultsShimmer());
                  } else if (state is MyCoursesErrorState) {
                    Center(
                      child: Text(
                        state.failure.error,
                        style: getMediumStyle(
                            color: ColorManager.error, fontSize: 18.sp),
                      ),
                    );
                  }
                  return Container();
                },
              );
            },
          )
        ],
      ),
    );
  }
}
