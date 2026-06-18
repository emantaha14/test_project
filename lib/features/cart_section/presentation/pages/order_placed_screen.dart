import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:pop_course/config/constants/assets_manager.dart';
import 'package:pop_course/config/theme/color_manager.dart';
import 'package:pop_course/config/theme/styles_manager.dart';
import 'package:pop_course/core/common_widgets/custom_toast.dart';
import 'package:pop_course/core/common_widgets/default_sized_box.dart';
import 'package:pop_course/features/cart_section/presentation/cubit/whats_app/whats_app_cubit.dart';
import 'package:url_launcher/url_launcher.dart';

class OrderPlacedScreen extends StatelessWidget {
  final String orderId;

  const OrderPlacedScreen({super.key, required this.orderId});

  Future<void> _launchWhatsApp(BuildContext context, whatsappLink) async {
    try {
      final Uri url = Uri.parse(whatsappLink);

      await launchUrl(url, mode: LaunchMode.externalApplication).then((_) {
        return;
      }).catchError((error) {
        print(error.toString());
        showToast('Could not open WhatsApp',
            backgroundColor: ColorManager.error);
      });
    } on PlatformException catch (e) {
      showToast('Platform error: ${e.message}',
          backgroundColor: ColorManager.error);
    } catch (e) {
      showToast('Unexpected error occurred',
          backgroundColor: ColorManager.error);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 31.w),
              child: Stack(
                clipBehavior: Clip.none,
                alignment: Alignment.topCenter,
                children: [
                  Container(
                    height: 258.h,
                    decoration: BoxDecoration(
                      color: ColorManager.idGreen,
                      borderRadius: BorderRadius.circular(16.88.r),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          children: [
                            SizedBox(height: 55.h),
                            Text(
                              'Thanks!',
                              style: getBoldStyle(
                                fontSize: 24,
                                color: ColorManager.black.withOpacity(0.74),
                              ),
                            ),
                            DefaultSizedBox.vertical(6.h),
                            Text(
                              'Your order has been placed\nsuccessfully.',
                              textAlign: TextAlign.center,
                              style: getSemiBoldStyle(
                                fontSize: 20.sp,
                                color: ColorManager.black.withOpacity(0.58),
                              ),
                            ),
                          ],
                        ),
                        Container(
                          width: double.infinity,
                          height: 71.h,
                          padding: const EdgeInsets.symmetric(
                            vertical: 8.0,
                            horizontal: 16.0,
                          ),
                          decoration: BoxDecoration(
                            color: ColorManager.idSGreen,
                            borderRadius: BorderRadius.only(
                              bottomLeft: Radius.circular(16.88.r),
                              bottomRight: Radius.circular(16.88.r),
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                'Order ID',
                                style: getBoldStyle(
                                  fontSize: 20.25.sp,
                                  color: ColorManager.black.withOpacity(0.68),
                                ),
                              ),
                              DefaultSizedBox.horizontal(46.w),
                              Text(
                                orderId,
                                style: getSemiBoldStyle(
                                  fontSize: 20.25.sp,
                                  color: ColorManager.black.withOpacity(0.68),
                                ),
                              ),
                              DefaultSizedBox.horizontal(15.6.w),
                              GestureDetector(
                                onTap: () {
                                  Clipboard.setData(
                                    ClipboardData(text: orderId),
                                  );
                                  showToast('Order ID copied to clipboard');
                                },
                                child: SvgPicture.asset(ImageAssets.copyIcon),
                              ),
                            ],
                          ),
                        ),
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
            ),
            DefaultSizedBox.vertical(44.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Divider(
                height: 2.h,
                color: ColorManager.black.withOpacity(0.28),
              ),
            ),
            DefaultSizedBox.vertical(56.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 31.w),
              child: Text(
                'Contact us via WhatsApp with your Order ID to complete the purchase',
                textAlign: TextAlign.center,
                style: getMediumStyle(
                  fontSize: 19.sp,
                  color: ColorManager.black,
                ),
              ),
            ),
            DefaultSizedBox.vertical(53.h),
            BlocBuilder<WhatsAppCubit, WhatsAppState>(
              builder: (context, state) {
                return Padding(
                  padding: EdgeInsets.symmetric(horizontal: 31.w),
                  child: GestureDetector(
                    onTap: state is WhatsAppLoadingState
                        ? null
                        : () {
                            if (state is WhatsAppSuccessState) {
                              _launchWhatsApp(
                                  context,
                                  state.whatsAppModel.data
                                          ?.whatsappContactNumber ??
                                      "");
                            }
                          },
                    child: AbsorbPointer(
                      absorbing: state is WhatsAppLoadingState,
                      child: Container(
                        height: 65.h,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10.r),
                          color: state is WhatsAppLoadingState
                              ? ColorManager.primary.withOpacity(0.5)
                              : ColorManager.primary,
                        ),
                        child: Center(
                          child: state is WhatsAppLoadingState
                              ? SizedBox(
                                  width: 24.w,
                                  height: 24.w,
                                  child: const CircularProgressIndicator(
                                    color: Colors.white,
                                    strokeWidth: 3,
                                  ),
                                )
                              : Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    SvgPicture.asset(ImageAssets.whatsAppIcon),
                                    DefaultSizedBox.horizontal(22.w),
                                    Text(
                                      'Contact Us',
                                      style: getMediumStyle(
                                          color: ColorManager.white,
                                          fontSize: 21.sp),
                                    )
                                  ],
                                ),
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
            DefaultSizedBox.vertical(22.w),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 31.w),
              child: InkWell(
                onTap: () {
                  Navigator.maybePop(context);
                },
                child: Container(
                  height: 65.h,
                  width: double.infinity,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10.r),
                      color: ColorManager.white,
                      border: Border.all(color: ColorManager.primary)),
                  child: Center(
                    child: Text(
                      'Back',
                      style: getMediumStyle(
                          color: ColorManager.primary, fontSize: 21.sp),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
