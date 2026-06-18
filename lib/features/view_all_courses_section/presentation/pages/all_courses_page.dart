import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pop_course/core/common_widgets/search_results_shimmer.dart';
import 'package:shimmer/shimmer.dart';
import 'package:pop_course/core/common_widgets/default_sized_box.dart';
import 'package:pop_course/features/home/widgets/course_container.dart';
import 'package:pop_course/features/home/widgets/view_all_row.dart';
import 'package:pop_course/features/home/widgets/view_cart_button.dart';
import 'package:pop_course/features/view_all_courses_section/presentation/cubit/all_courses_cubit.dart';
import 'package:pop_course/features/view_all_courses_section/presentation/cubit/popular_courses_cubit.dart';
import 'package:pop_course/features/view_all_courses_section/presentation/cubit/search_all_courses/search_all_courses_cubit.dart';
import '../../../../config/constants/strings_manager.dart';
import '../../../../config/theme/color_manager.dart';
import '../../../../config/theme/styles_manager.dart';
import 'view_all_courses_page.dart';
import '../../../home/widgets/search_bar_widget.dart';
import '../../../cart_section/presentation/pages/cart_page.dart';

class AllCoursesPage extends StatefulWidget {
  const AllCoursesPage({super.key});

  @override
  AllCoursesPageState createState() => AllCoursesPageState();
}

class AllCoursesPageState extends State<AllCoursesPage> {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          DefaultSizedBox.vertical(30.h),
          Center(
            child: SizedBox(
              width: 377.w,
              height: 69.h,
              child: CustomTextField(
                onChanged: (String value) {
                  if (value.isEmpty) {
                    context.read<SearchAllCoursesCubit>().resetSearch();
                  }
                },
                labelText: AppStrings.searchYourCourse,
                onSubmitted: (String value) {
                  if (value.isEmpty) {
                    context.read<SearchAllCoursesCubit>().resetSearch();
                  } else {
                    context
                        .read<SearchAllCoursesCubit>()
                        .searchAllCourses(allCoursesSearchQuery: value);
                  }
                },
                // suffixIcon: InkWell(
                //     onTap: () {},
                //     child: SvgPicture.asset(
                //       fit: BoxFit.scaleDown,
                //       ImageAssets.filterIcon,
                //       width: 21.w,
                //       height: 21.h,
                //     )),
              ),
            ),
          ),
          DefaultSizedBox.vertical(14.h),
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
                      padding:
                          EdgeInsets.symmetric(vertical: 8.w, horizontal: 40.w),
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
              return _buildDefaultView();
            },
          ),
        ],
      ),
    );
  }

  Widget _buildDefaultView() {
    return Column(
      children: [
        Center(
          child: SizedBox(
            height: 69.h,
            width: 371.w,
            child: ElevatedButton(
              style: ButtonStyle(
                shape: WidgetStateProperty.all(
                  RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15.74.r),
                  ),
                ),
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const CartPage(),
                  ),
                );
              },
              child: const ViewCartButton(
                isCartPage: false,
              ),
            ),
          ),
        ),
        DefaultSizedBox.vertical(14.h),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 37.w),
          child: ViewAllRow(
            text: AppStrings.popularCourses,
            fontSize: 18.sp,
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const ViewAllCoursesPage(),
                ),
              );
            },
          ),
        ),
        BlocBuilder<PopularCoursesCubit, PopularCoursesState>(
          builder: (context, state) {
            if (state is PopularCoursesSuccessState) {
              return SizedBox(
                height: 240.h,
                child: ListView.builder(
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  physics: const BouncingScrollPhysics(),
                  scrollDirection: Axis.horizontal,
                  itemCount: state.popularCoursesModel.data.length >= 10
                      ? 10
                      : state.popularCoursesModel.data.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: CourseContainer(
                        course: state.popularCoursesModel.data[index],
                      ),
                    );
                  },
                ),
              );
            } else if (state is PopularCoursesErrorState) {
              return Center(
                child: Text(
                  state.failure.error,
                  style: getMediumStyle(
                    color: ColorManager.error,
                    fontSize: 18.sp,
                  ),
                ),
              );
            } else if (state is PopularCoursesLoadingState) {
              return _buildPopularCoursesShimmer();
            }
            return Container();
          },
        ),
        DefaultSizedBox.vertical(17.h),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 37.w),
          child: ViewAllRow(
            text: AppStrings.allCourses,
            fontSize: 18.sp,
            isCourses: true,
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const ViewAllCoursesPage(),
                ),
              );
            },
          ),
        ),
        DefaultSizedBox.vertical(7.h),
        SizedBox(
          height: 240.h,
          child: BlocBuilder<AllCoursesCubit, AllCoursesState>(
            builder: (context, state) {
              if (state is AllCoursesSuccessState) {
                return ListView.builder(
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  physics: const BouncingScrollPhysics(),
                  scrollDirection: Axis.horizontal,
                  itemCount: state.allCoursesModel.data.length >= 10
                      ? 10
                      : state.allCoursesModel.data.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: CourseContainer(
                        course: state.allCoursesModel.data[index],
                      ),
                    );
                  },
                );
              } else if (state is AllCoursesErrorState) {
                return Center(
                  child: Text(
                    state.failure.error,
                    style: getMediumStyle(
                      color: ColorManager.error,
                      fontSize: 18.sp,
                    ),
                  ),
                );
              } else if (state is AllCoursesLoadingState) {
                return _buildAllCoursesShimmer();
              }
              return Container();
            },
          ),
        ),
      ],
    );
  }

  // Shimmer effect for popular courses
  Widget _buildPopularCoursesShimmer() {
    return SizedBox(
      height: 240.h,
      child: ListView.builder(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        physics: const BouncingScrollPhysics(),
        scrollDirection: Axis.horizontal,
        itemCount: 5,
        // Number of shimmer placeholders
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.all(8.0),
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

  // Shimmer effect for all courses
  Widget _buildAllCoursesShimmer() {
    return SizedBox(
      height: 240.h,
      child: ListView.builder(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        physics: const BouncingScrollPhysics(),
        scrollDirection: Axis.horizontal,
        itemCount: 5,
        // Number of shimmer placeholders
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.all(8.0),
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
}
