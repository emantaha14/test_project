import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pop_course/core/app/app.dart';
import 'package:pop_course/features/cart_section/presentation/cubit/add_to_cart/add_to_cart_cubit.dart';
import '../../../config/constants/strings_manager.dart';
import '../../../config/theme/color_manager.dart';
import '../../../config/theme/styles_manager.dart';
import '../../../core/common_widgets/custom_toast.dart';
import '../../../core/common_widgets/default_sized_box.dart';

class AddToCartButton extends StatelessWidget {
  final String courseId;
  final String coursePrice;
  final String courseTypePrice;
  final String selectedPricingId;

  const AddToCartButton({
    super.key,
    required this.coursePrice,
    required this.courseId,
    required this.courseTypePrice,
    required this.selectedPricingId,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (selectedPricingId.isEmpty) {
          showToast("Please select a pricing option",
              backgroundColor: ColorManager.error);
          return;
        }
        context.read<AddToCartCubit>().addToCart(packageId: selectedPricingId);
      },
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 20.w),
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        height: 58.h,
        decoration: BoxDecoration(
          color: ColorManager.primary,
          borderRadius: BorderRadius.circular(9.r),
          border: Border.all(color: ColorManager.primary, width: 1.w),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Expanded(
              child: Row(
                children: [
                  Icon(
                    Icons.add,
                    color: ColorManager.white,
                    weight: 14.w,
                  ),
                  DefaultSizedBox.horizontal(8.w),
                  Text(
                    AppStrings.addToCart,
                    style: getSemiBoldStyle(
                        color: ColorManager.white, fontSize: 19.sp),
                  ),
                ],
              ),
            ),
            RichText(
              text: TextSpan(
                children: [
                  TextSpan(
                    text: '\$${courseTypePrice.toString()}',
                    style: getSemiBoldStyle(
                        color: ColorManager.white, fontSize: 19.sp),
                  ),
                  TextSpan(
                    text: AppStrings.lifeTime,
                    style: getRegularStyle(
                        color: ColorManager.white, fontSize: 15.sp),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
