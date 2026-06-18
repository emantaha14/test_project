import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pop_course/features/cart_section/presentation/cubit/cart/cart_cubit.dart';

import '../../../config/constants/strings_manager.dart';
import '../../../config/theme/color_manager.dart';
import '../../../config/theme/styles_manager.dart';
import '../../../core/common_widgets/default_sized_box.dart';
import '../../cart_section/data/models/cart_model.dart';
import '../../cart_section/presentation/cubit/cart/cart_state.dart';

class PriceColumn extends StatelessWidget {
  const PriceColumn({super.key});

  /// Parses an API money string (e.g. "12.50") into a double, returning 0 when
  /// it is null or not a number so the discount row can be hidden safely.
  double _asAmount(String? value) =>
      double.tryParse(value?.trim() ?? '') ?? 0;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(left: 32.w, right: 21.w),
      child: BlocBuilder<CartCubit, CartState>(
        builder: (context, state) {
          if (state is! CartSuccessState) return const SizedBox.shrink();

          final CartData? data = state.myCartModel.data;
          final discountAmount = _asAmount(data?.totalDiscountAmount);

          return Column(
            children: [
              _row(label: AppStrings.subtotal, value: '\$${data?.subTotal}'),
              DefaultSizedBox.vertical(15.h),
              _row(label: AppStrings.fees, value: '\$${data?.fees}'),
              // Only surface the discount when the API actually applied one;
              // a zero/absent discount keeps the row hidden as required.
              if (discountAmount > 0) ...[
                DefaultSizedBox.vertical(15.h),
                _row(
                  label: AppStrings.discount,
                  value: '-\$${data?.totalDiscountAmount}',
                ),
              ],
              DefaultSizedBox.vertical(15.h),
              SizedBox(
                width: 373.75.w,
                child: Divider(
                  thickness: 1,
                  color: Colors.black.withOpacity(0.24),
                  height: 0,
                ),
              ),
              DefaultSizedBox.vertical(15.h),
              _row(
                label: AppStrings.total,
                value: '\$${data?.total}',
                bold: true,
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _row({
    required String label,
    required String value,
    bool bold = false,
  }) {
    final labelStyle = bold
        ? getSemiBoldStyle(
            color: ColorManager.black.withOpacity(0.78), fontSize: 18.sp)
        : getRegularStyle(
            color: ColorManager.black.withOpacity(0.78), fontSize: 18.sp);
    final valueStyle = bold
        ? getSemiBoldStyle(color: ColorManager.primary, fontSize: 18.sp)
        : getRegularStyle(color: ColorManager.primary, fontSize: 18.sp);

    return Row(
      children: [
        Text(label, style: labelStyle),
        const Spacer(),
        Text(value, style: valueStyle),
      ],
    );
  }
}
