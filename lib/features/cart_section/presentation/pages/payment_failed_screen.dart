import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../config/routing/routes_manager.dart';
import '../../../../config/theme/color_manager.dart';
import '../../../../config/theme/styles_manager.dart';
import '../../../../core/common_widgets/default_sized_box.dart';

/// Shown when the payment gateway redirects to a failure / declined / cancel
/// callback, or when the user dismisses the payment WebView.
class PaymentFailedScreen extends StatelessWidget {
  /// Optional human readable failure reason from the gateway.
  final String? reason;

  /// Whether a retry is offered. The checkout screen is still on the stack,
  /// so retrying simply pops back to it.
  final bool canRetry;

  const PaymentFailedScreen({
    super.key,
    this.reason,
    this.canRetry = true,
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
              Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(vertical: 40.h, horizontal: 16.w),
                decoration: BoxDecoration(
                  color: ColorManager.lightRed,
                  borderRadius: BorderRadius.circular(16.88.r),
                ),
                child: Column(
                  children: [
                    Container(
                      width: 70.w,
                      height: 70.h,
                      decoration: BoxDecoration(
                        color: ColorManager.error,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.close_rounded,
                        color: Colors.white,
                        size: 44.r,
                      ),
                    ),
                    DefaultSizedBox.vertical(20.h),
                    Text(
                      'Payment Failed',
                      style: getBoldStyle(
                        fontSize: 24,
                        color: ColorManager.black.withOpacity(0.74),
                      ),
                    ),
                    DefaultSizedBox.vertical(8.h),
                    Text(
                      reason?.isNotEmpty == true
                          ? reason!
                          : 'Something went wrong and your payment could not be completed.',
                      textAlign: TextAlign.center,
                      style: getMediumStyle(
                        fontSize: 17.sp,
                        color: ColorManager.black.withOpacity(0.6),
                      ),
                    ),
                  ],
                ),
              ),
              DefaultSizedBox.vertical(56.h),
              if (canRetry)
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
                      // Back to the checkout screen so the user can retry.
                      Navigator.of(context).pop();
                    },
                    child: Text(
                      'Try Again',
                      style: getSemiBoldStyle(
                          color: ColorManager.white, fontSize: 21.sp),
                    ),
                  ),
                ),
              DefaultSizedBox.vertical(15.h),
              SizedBox(
                width: double.infinity,
                height: 65.h,
                child: OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(color: ColorManager.primary),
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
                    'Back to Home',
                    style: getMediumStyle(
                        color: ColorManager.primary, fontSize: 21.sp),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
