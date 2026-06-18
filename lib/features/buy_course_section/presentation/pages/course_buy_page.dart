import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:pop_course/config/constants/assets_manager.dart';
import 'package:pop_course/config/theme/styles_manager.dart';
import 'package:pop_course/core/common_widgets/custom_toast.dart';
import 'package:pop_course/core/common_widgets/default_sized_box.dart';
import 'package:pop_course/features/buy_course_section/presentation/cubit/full_course_by_id_cubit.dart';
import 'package:pop_course/features/cart_section/presentation/cubit/add_to_cart/add_to_cart_cubit.dart';
import 'package:pop_course/features/cart_section/presentation/pages/cart_page.dart';
import 'package:pop_course/features/home/widgets/course_appbar.dart';
import '../../../../config/constants/strings_manager.dart';
import '../../../../config/theme/color_manager.dart';
import '../../../auth/widgets/default_drop_down_button.dart';
import '../../../cart_section/presentation/cubit/cart/cart_cubit.dart';
import '../../../cart_section/presentation/cubit/cart/cart_state.dart';
import '../../../home/widgets/add_to_cart_button.dart';
import '../../../home/widgets/course_content_title.dart';

class CourseBuyPage extends StatefulWidget {
  final String? courseId;

  const CourseBuyPage({super.key, this.courseId});

  @override
  State<CourseBuyPage> createState() => _CourseBuyPageState();
}

class _CourseBuyPageState extends State<CourseBuyPage> {
  @override
  void initState() {
    context
        .read<FullCourseByIdCubit>()
        .getFullCourseById(id: widget.courseId ?? '');
    super.initState();
  }

  int selectedMainIndex = -1;
  int selectedSubIndex = -1;
  String courseTypePrice = "0";
  String selectedPricingId = "";
  bool _defaultSelectionInitialized = false;

  /// Auto-selects the first available pricing option once the course data
  /// loads so that [selectedPricingId] is never empty when the user taps
  /// "Add to Cart" (e.g. single-option categories whose price shows without
  /// the radio being tapped).
  void _initDefaultSelection(Map<String, List<dynamic>> groupedOptions) {
    if (_defaultSelectionInitialized || groupedOptions.isEmpty) return;
    _defaultSelectionInitialized = true;

    final firstCategory = groupedOptions.values.first;
    if (firstCategory.isEmpty) return;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      setState(() {
        selectedMainIndex = 0;
        selectedSubIndex = 0;
        courseTypePrice = firstCategory[0].price?.toString() ?? "0";
        selectedPricingId = firstCategory[0].id ?? "";
      });
    });
  }

  Map<String, List<dynamic>> _groupPricingOptions(
      List<dynamic> pricingOptions) {
    Map<String, List<dynamic>> groupedOptions = {
      'FULL_COURSE': [],
      'HALF_COURSE': [],
      'QUARTER_COURSE': [],
      'INDIVIDUAL_CHAPTER': [],
    };

    for (var option in pricingOptions) {
      String type = option.type ?? '';
      if (groupedOptions.containsKey(type)) {
        groupedOptions[type]!.add(option);
      }
    }

    groupedOptions.removeWhere((key, value) => value.isEmpty);
    return groupedOptions;
  }

  String _getCategoryDisplayName(String type) {
    switch (type) {
      case 'FULL_COURSE':
        return 'Full Course';
      case 'HALF_COURSE':
        return 'Half Course';
      case 'QUARTER_COURSE':
        return 'Quarter Course';
      case 'INDIVIDUAL_CHAPTER':
        return 'Individual Chapter';
      default:
        return type;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: BlocListener<AddToCartCubit, AddToCartState>(
          listener: (context, state) {
            if (state is AddToCartSuccessState) {
              context.read<CartCubit>().getMyCart();
              showToast("Item added to cart successfully");
            } else if (state is AddToCartErrorState) {
              showToast(state.failure.error,
                  backgroundColor: ColorManager.error);
            } else if (state is AddToCartLoadingState) {
              showToast("Loading...", backgroundColor: ColorManager.primary);
            }
          },
          child: BlocBuilder<FullCourseByIdCubit, FullCourseByIdState>(
            builder: (context, state) {
              if (state is CourseByIDSuccessState) {
                final groupedOptions = _groupPricingOptions(
                    state.fullCourseByIdModel.data.pricingOptions ?? []);

                _initDefaultSelection(groupedOptions);

                return SingleChildScrollView(
                  child: Column(
                    children: [
                      CourseAppbar(
                        image: state.fullCourseByIdModel.data.imageUrl,
                        title: state.fullCourseByIdModel.data.name,
                        numOfUsers:
                            state.fullCourseByIdModel.data.enrollmentsCount ??
                                0,
                        fullCourseByIdModel: state.fullCourseByIdModel,
                      ),
                      state.fullCourseByIdModel.data.fullyOwned
                          ? const SizedBox.shrink()
                          : groupedOptions.isNotEmpty
                              ? Container(
                                  padding: EdgeInsets.only(bottom: 56.h),
                                  margin:
                                      EdgeInsets.symmetric(horizontal: 20.w),
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                        color: Colors.grey.withOpacity(0.45),
                                        width: 1.w),
                                    borderRadius: BorderRadius.circular(12.r),
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Padding(
                                        padding: EdgeInsets.only(
                                            left: 23.w, top: 18.h),
                                        child: Text(
                                          'Customize Your Learning',
                                          style: getSemiBoldStyle(
                                            color: Colors.black,
                                            fontSize: 18.sp,
                                          ),
                                        ),
                                      ),
                                      DefaultSizedBox.vertical(28.h),
                                      _buildPricingOptionsWidget(
                                          groupedOptions),
                                      DefaultSizedBox.vertical(28.h),
                                      AddToCartButton(
                                        courseId: widget.courseId ?? "",
                                        coursePrice: state
                                            .fullCourseByIdModel.data.fullPrice,
                                        courseTypePrice: courseTypePrice,
                                        selectedPricingId: selectedPricingId,
                                      ),
                                    ],
                                  ),
                                )
                              : const SizedBox.shrink(),
                      Padding(
                        padding: EdgeInsets.only(
                            left: 32.w, top: 28.h, bottom: 28.h),
                        child: Row(
                          children: [
                            SvgPicture.asset(ImageAssets.videoContentIcon),
                            DefaultSizedBox.horizontal(10.w),
                            Text(
                              AppStrings.courseContent,
                              style: getSemiBoldStyle(
                                  color: ColorManager.primary,
                                  fontSize: 21.37.sp),
                            )
                          ],
                        ),
                      ),
                      Container(
                        width: 373.w,
                        decoration: BoxDecoration(
                          color: Colors.grey[100],
                          border: Border.all(
                            color: Colors.grey,
                            width: 1.0,
                          ),
                          borderRadius: BorderRadius.circular(9.r),
                        ),
                        child: ListView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount:
                              state.fullCourseByIdModel.data.chapters.length,
                          itemBuilder: (context, index) {
                            return Column(
                              children: [
                                Padding(
                                  padding: EdgeInsets.zero,
                                  child: CourseContentTitle(
                                      courseData:
                                          state.fullCourseByIdModel.data,
                                      chapterIndex: index,
                                      chapter: state.fullCourseByIdModel.data
                                          .chapters[index]),
                                ),
                                if (index !=
                                    state.fullCourseByIdModel.data.chapters
                                            .length -
                                        1)
                                  Divider(
                                    color: ColorManager.black.withOpacity(0.26),
                                    thickness: 1.h,
                                    height: 1.h,
                                  ),
                              ],
                            );
                          },
                        ),
                      ),
                      DefaultSizedBox.vertical(120.h)
                    ],
                  ),
                );
              } else if (state is CourseByIdErrorState) {
                return Center(
                  child: Text(
                    state.failure.error,
                    style: getMediumStyle(
                        color: ColorManager.error, fontSize: 18.sp),
                  ),
                );
              } else if (state is CourseByIdLoadingState) {
                return Center(
                  child: CircularProgressIndicator(color: ColorManager.primary),
                );
              }
              return Container();
            },
          ),
        ),
      ),
      floatingActionButton: BlocBuilder<CartCubit, CartState>(
        builder: (context, state) {
          int cartCount = 0;
          if (state is CartSuccessState) {
            cartCount = state.myCartModel.data?.items?.length ?? 0;
          }

          return Stack(
            clipBehavior: Clip.none,
            children: [
              SizedBox(
                child: FloatingActionButton(
                  backgroundColor: ColorManager.primary,
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const CartPage()),
                    );
                  },
                  shape: const CircleBorder(),
                  child: SvgPicture.asset(
                    ImageAssets.cartIcon,
                    color: Colors.white,
                  ),
                ),
              ),
              Positioned(
                right: -1,
                top: -3,
                child: Container(
                  width: 21.66.w,
                  height: 21.66.h,
                  decoration: const BoxDecoration(
                    color: Colors.red,
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Text(
                      cartCount.toString(),
                      style: getMediumStyle(
                        color: Colors.white,
                        fontSize: 12.53.sp,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildPricingOptionsWidget(Map<String, List<dynamic>> groupedOptions) {
    List<String> categoryKeys = groupedOptions.keys.toList();

    return Column(
      children: List.generate(categoryKeys.length, (mainIndex) {
        String categoryType = categoryKeys[mainIndex];
        List<dynamic> categoryOptions = groupedOptions[categoryType]!;
        bool isSelected = selectedMainIndex == mainIndex;

        String displayedPrice = "";
        if (categoryOptions.length == 1) {
          displayedPrice = categoryOptions[0].price?.toString() ?? "";
        } else if (selectedSubIndex >= 0 && isSelected) {
          displayedPrice =
              categoryOptions[selectedSubIndex].price?.toString() ?? "";
        } else {
          displayedPrice = categoryOptions[0].price?.toString() ?? "";
        }

        return Container(
          margin: EdgeInsets.symmetric(vertical: 8.h, horizontal: 20.w),
          padding: EdgeInsets.symmetric(vertical: 12.w),
          decoration: BoxDecoration(
            border: Border.all(
              color: Colors.grey.withOpacity(0.45),
              width: 1.w,
            ),
            borderRadius: BorderRadius.circular(12.r),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 12.w),
                child: Row(
                  children: [
                    Radio<int>(
                      value: mainIndex,
                      groupValue: selectedMainIndex,
                      activeColor: Colors.black,
                      onChanged: (_) {
                        setState(() {
                          selectedMainIndex = mainIndex;
                          selectedSubIndex =
                              categoryOptions.length == 1 ? 0 : -1;
                          courseTypePrice = categoryOptions.length == 1
                              ? categoryOptions[0].price?.toString() ?? "0"
                              : "0";
                          selectedPricingId = categoryOptions.length == 1
                              ? categoryOptions[0].id ?? ""
                              : "";
                        });
                      },
                    ),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _getCategoryDisplayName(categoryType),
                            style: getSemiBoldStyle(
                                color: Colors.black, fontSize: 16.sp),
                          ),
                          SizedBox(height: 4.h),
                          Text(
                            categoryOptions.length == 1
                                ? categoryOptions[0].description ?? ""
                                : "Choose the ${_getCategoryDisplayName(categoryType).toLowerCase()}",
                            style: getMediumStyle(
                                color: Colors.grey[600]!, fontSize: 13.sp),
                          ),
                        ],
                      ),
                    ),
                    Text(
                      "AED$displayedPrice",
                      style: getSemiBoldStyle(
                          color: Colors.black, fontSize: 18.sp),
                    ),
                  ],
                ),
              ),
              if (isSelected && categoryOptions.length > 1) ...[
                SizedBox(height: 12.h),
                const Divider(thickness: 1),
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: DefaultDropDownButton(
                    listTextStyle: getMediumStyle(
                      color: Colors.black.withOpacity(0.75),
                      fontSize: 12.sp,
                    ),
                    menuTextStyle: getSemiBoldStyle(
                        color: Colors.black.withOpacity(0.75), fontSize: 12.sp),
                    height: 36.h,
                    borderRadius: 4.r,
                    padding: 10.w,
                    selectedValue: selectedSubIndex >= 0
                        ? categoryOptions[selectedSubIndex].id
                        : null,
                    menuText:
                        "Select which ${_getCategoryDisplayName(categoryType).toLowerCase()}",
                    items: categoryOptions.map((option) {
                      return DropdownMenuItem<String>(
                        value: option.id,
                        child: Text(option.description ?? option.name ?? ""),
                      );
                    }).toList(),
                    onChanged: (value) {
                      setState(() {
                        final newIndex = categoryOptions
                            .indexWhere((element) => element.id == value);
                        if (newIndex != -1) {
                          selectedSubIndex = newIndex;
                          courseTypePrice =
                              categoryOptions[newIndex].price?.toString() ??
                                  "0";
                          selectedPricingId =
                              categoryOptions[newIndex].id ?? "";
                        }
                      });
                    },
                  ),
                ),
              ],
            ],
          ),
        );
      }),
    );
  }
}
