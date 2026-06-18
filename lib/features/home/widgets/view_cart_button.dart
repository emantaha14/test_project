import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:pop_course/features/cart_section/presentation/cubit/cart/cart_cubit.dart';
import 'package:pop_course/features/cart_section/presentation/cubit/cart/cart_state.dart';
import '../../../config/constants/assets_manager.dart';
import '../../../config/constants/strings_manager.dart';
import '../../../config/theme/color_manager.dart';
import '../../../config/theme/styles_manager.dart';
import '../../../core/common_widgets/default_sized_box.dart';

class ViewCartButton extends StatelessWidget {
  final bool isCartPage;

  const ViewCartButton({super.key, required this.isCartPage});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: isCartPage ? 30.w : 0.w),
      child: Row(
        children: [
          SvgPicture.asset(
            ImageAssets.cartIcon,
            color: ColorManager.white,
          ),
          DefaultSizedBox.horizontal(6.w),
          Text(
            AppStrings.viewCart,
            style: getSemiBoldStyle(color: ColorManager.white, fontSize: 19.sp),
          ),
          const Spacer(),
          Container(
            width: 35.w,
            height: 35.h,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8.r),
              color: ColorManager.linearIndicatorBackColor.withOpacity(0.44),
            ),
            child: Center(child: BlocBuilder<CartCubit, CartState>(
              builder: (context, state) {
                if (state is CartSuccessState) {
                  return Text(
                    state.myCartModel.data?.items?.length.toString()??"",
                    style: getRegularStyle(
                        color: ColorManager.white, fontSize: 18.92.sp),
                  );
                }
                return Container();
              },
            )),
          ),
          isCartPage
              ? DefaultSizedBox.horizontal(15.w)
              : const SizedBox.shrink(),
          isCartPage
              ? Icon(
                  Icons.arrow_forward_ios,
                  color: ColorManager.white,
                  size: 18.dg,
                )
              : const SizedBox.shrink()
        ],
      ),
    );
  }
}
