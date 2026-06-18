import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:pop_course/config/theme/font_manager.dart';
import 'package:pop_course/config/theme/styles_manager.dart';
import 'package:pop_course/core/common_widgets/default_sized_box.dart';
import 'package:pop_course/features/auth/signup/presentation/cubit/all_colleges_cubit/all_colleges_cubit.dart';
import 'package:pop_course/features/auth/widgets/default_drop_down_button.dart';
import 'package:pop_course/features/auth/widgets/default_elevated_button.dart';
import 'package:pop_course/features/auth/widgets/error_text.dart';
import 'package:pop_course/features/auth/widgets/text_field_title.dart';
import '../../../../../config/constants/assets_manager.dart';
import '../../../../../config/constants/strings_manager.dart';
import '../../../../../config/routing/routes_manager.dart';
import '../../../../../config/theme/color_manager.dart';

class EducationPage extends StatefulWidget {
  const EducationPage({super.key});

  @override
  State<EducationPage> createState() => _EducationPageState();
}

class _EducationPageState extends State<EducationPage> {
  String? selectedUniversity;
  String? selectedFaculty;

  @override
  void initState() {
    super.initState();
    context.read<AllCollegesCubit>().getAllColleges();
  }

  List<String> colleges = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                Image.asset(
                  ImageAssets.forgotPassAppbar,
                  width: 428.w,
                  height: 188.h,
                ),
                Positioned(
                  top: 40.h,
                  left: 30.h,
                  child: Row(
                    children: [
                      InkWell(
                        child: SvgPicture.asset(ImageAssets.backArrow),
                        onTap: () {
                          Navigator.of(context).pop();
                        },
                      ),
                      DefaultSizedBox.horizontal(14.w),
                      Text(
                        AppStrings.education,
                        style: Theme.of(context).textTheme.headlineMedium,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            DefaultSizedBox.vertical(53.h),
            BlocConsumer<AllCollegesCubit, AllCollegesState>(
              listener: (context, state) {
                if (state is SetFacultySuccess) {
                  Navigator.pushNamed(context, Routes.homeRoute);
                }
              },
              builder: (context, state) {
                if (state is AllCollegesSuccess) {
                  colleges = state.allCollegesModel.colleges
                      .map((e) => e.name)
                      .toList();
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 30.w),
                        child: Center(
                          child: Text(
                            AppStrings.educationDetails,
                            style: getBoldStyle(
                                color: ColorManager.primary, fontSize: 24.sp),
                          ),
                        ),
                      ),
                      DefaultSizedBox.vertical(50.h),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 8.0.w),
                        child:
                            const TextFieldTitle(text: AppStrings.university),
                      ),
                      DefaultSizedBox.vertical(10.h),
                      DefaultDropDownButton(
                          icon: SvgPicture.asset(ImageAssets.facultyIcon),
                          selectedValue: selectedUniversity,
                          items: colleges
                              .map((String item) => DropdownMenuItem<String>(
                                    value: item,
                                    child: Text(
                                      item,
                                      style: const TextStyle(
                                        fontSize: FontSizeManager.s14,
                                      ),
                                    ),
                                  ))
                              .toList(),
                          onChanged: (String? value) {
                            setState(() {
                              selectedUniversity = value;
                            });
                          },
                          menuText: AppStrings.chooseUniversity),
                      DefaultSizedBox.vertical(15.h),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 8.w),
                        child: const TextFieldTitle(text: AppStrings.faculty),
                      ),
                      DefaultSizedBox.vertical(8.h),
                      DefaultDropDownButton(
                        icon: SvgPicture.asset(ImageAssets.universityIcon),
                        selectedValue: selectedFaculty,
                        items: state.allCollegesModel.colleges
                            .where(
                                (college) => college.name == selectedUniversity)
                            .expand((college) => college.faculties
                                .map((faculty) => DropdownMenuItem<String>(
                                      value: faculty.id,
                                      child: Text(faculty.name),
                                    )))
                            .toList(),
                        onChanged: (String? value) {
                          setState(() {
                            selectedFaculty = value;
                          });
                        },
                        menuText: AppStrings.chooseFaculty,
                      ),
                      DefaultSizedBox.vertical(70.h),
                      DefaultElevatedButton(
                        buttonContent: Text(
                          AppStrings.done,
                          style: TextStyle(
                              color: ColorManager.white, fontSize: 24.sp),
                        ),
                        onPressed: () {
                          context
                              .read<AllCollegesCubit>()
                              .setFaculty(id: selectedFaculty ?? '');
                        },
                      ),
                    ],
                  );
                } else if (state is ErrorState) {
                  return Expanded(
                    child: Center(
                      child: ErrorText(text: state.failure.error),
                    ),
                  );
                } else if (state is GetAllCollegesLoadingState) {
                  return Expanded(
                    child: Center(
                      child: CircularProgressIndicator(
                        color: ColorManager.primary,
                      ),
                    ),
                  );
                } else if (state is SetFacultyLoadingState) {
                  return Expanded(
                    child: Center(
                      child: CircularProgressIndicator(
                        color: ColorManager.primary,
                      ),
                    ),
                  );
                }
                return Container();
              },
            )
          ],
        ),
      ),
    );
  }
}
