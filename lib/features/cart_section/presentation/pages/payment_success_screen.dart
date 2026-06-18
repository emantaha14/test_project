import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../config/constants/assets_manager.dart';
import '../../../../config/routing/routes_manager.dart';
import '../../../../config/theme/color_manager.dart';
import '../../../../config/theme/styles_manager.dart';
import '../../../../core/common_widgets/custom_toast.dart';
import '../../../../core/common_widgets/default_sized_box.dart';

/// Shown after the payment gateway redirects to a success callback.
/// Confirms the completed order and surfaces the order details.
class PaymentSuccessScreen extends StatelessWidget {
  final String orderId;
  final String? total;

  const PaymentSuccessScreen({
    super.key,
    required this.orderId,
    this.total,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 31.w),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Stack(
                clipBehavior: Clip.none,
                alignment: Alignment.topCenter,
                children: [
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.only(top: 55.h),
                    decoration: BoxDecoration(
                      color: ColorManager.idGreen,
                      borderRadius: BorderRadius.circular(16.88.r),
                    ),
                    child: Column(
                      children: [
                        Text(
                          'Payment Successful!',
                          style: getBoldStyle(
                            fontSize: 24,
                            color: ColorManager.black.withOpacity(0.74),
                          ),
                        ),
                        DefaultSizedBox.vertical(6.h),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 16.w),
                          child: Text(
                            'Your payment was completed and your\norder is confirmed.',
                            textAlign: TextAlign.center,
                            style: getSemiBoldStyle(
                              fontSize: 18.sp,
                              color: ColorManager.black.withOpacity(0.58),
                            ),
                          ),
                        ),
                        DefaultSizedBox.vertical(40.h),
                        _buildInfoFooter(context),
                      ],
                    ),
                  ),
                  Positioned(
                    top: -20,
                    child: SvgPicture.asset(
                      ImageAssets.checkIcon,
                      height: 70.h,
                      width: 70.w,
                    ),
                  ),
                ],
              ),
              DefaultSizedBox.vertical(56.h),
              SizedBox(
                width: double.infinity,
                height: 65.h,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: ColorManager.primary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                  ),
                  onPressed: () {
                    // Reset to a fresh home screen, clearing the payment/cart
                    // routes so the user lands on home (not splash/login).
                    Navigator.of(context).pushNamedAndRemoveUntil(
                        Routes.homeRoute, (route) => false);
                  },
                  child: Text(
                    'Continue',
                    style: getSemiBoldStyle(
                        color: ColorManager.white, fontSize: 21.sp),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoFooter(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: 14.h, horizontal: 16.w),
      decoration: BoxDecoration(
        color: ColorManager.idSGreen,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(16.88.r),
          bottomRight: Radius.circular(16.88.r),
        ),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Order ID',
                style: getBoldStyle(
                  fontSize: 18.sp,
                  color: ColorManager.black.withOpacity(0.68),
                ),
              ),
              DefaultSizedBox.horizontal(20.w),
              Flexible(
                child: Text(
                  orderId,
                  overflow: TextOverflow.ellipsis,
                  style: getSemiBoldStyle(
                    fontSize: 18.sp,
                    color: ColorManager.black.withOpacity(0.68),
                  ),
                ),
              ),
              DefaultSizedBox.horizontal(12.w),
              GestureDetector(
                onTap: () {
                  Clipboard.setData(ClipboardData(text: orderId));
                  showToast('Order ID copied to clipboard');
                },
                child: SvgPicture.asset(ImageAssets.copyIcon),
              ),
            ],
          ),
          if (total != null && total!.isNotEmpty) ...[
            DefaultSizedBox.vertical(10.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Amount Paid',
                  style: getBoldStyle(
                    fontSize: 18.sp,
                    color: ColorManager.black.withOpacity(0.68),
                  ),
                ),
                DefaultSizedBox.horizontal(20.w),
                Text(
                  'AED$total',
                  style: getSemiBoldStyle(
                    fontSize: 18.sp,
                    color: ColorManager.black.withOpacity(0.68),
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
