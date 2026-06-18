import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:pop_course/config/theme/styles_manager.dart';
import 'package:pop_course/core/common_widgets/default_sized_box.dart';
import 'package:pop_course/features/auth/signup/presentation/cubit/verify_email_cubit/verify_email_cubit.dart';
import 'package:pop_course/features/auth/widgets/default_elevated_button.dart';
import 'package:pop_course/features/auth/widgets/default_pinput.dart';
import 'package:pop_course/features/auth/widgets/default_row.dart';
import 'package:pop_course/features/auth/widgets/error_text.dart';
import '../../../../../config/constants/assets_manager.dart';
import '../../../../../config/constants/strings_manager.dart';
import '../../../../../config/routing/routes_manager.dart';
import '../../../../../config/theme/color_manager.dart';
import '../../../widgets/verify_timer.dart';

class VerifyEmailPage extends StatefulWidget {
  final String email;

  const VerifyEmailPage({super.key, required this.email});

  @override
  State<VerifyEmailPage> createState() => _VerifyEmailPageState();
}

class _VerifyEmailPageState extends State<VerifyEmailPage> {
  final _pinController = TextEditingController();
  final _focusNode = FocusNode();
  final GlobalKey<FormState> _pinFormKey = GlobalKey();
  bool isResendPressed = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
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
                            Navigator.of(context).maybePop();
                          },
                        ),
                        DefaultSizedBox.horizontal(14.w),
                        Text(
                          AppStrings.verify,
                          style: Theme.of(context).textTheme.headlineMedium,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              DefaultSizedBox.vertical(53.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 28.w),
                child: Text(
                  AppStrings.enterVerificationCode,
                  style: getBoldStyle(
                      color: ColorManager.primary, fontSize: 24.sp),
                ),
              ),
              DefaultSizedBox.vertical(10.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 28.w),
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    '${AppStrings.verifySubtitle}${widget.email}',
                    style: getMediumStyle(
                      color: ColorManager.primary,
                      fontSize: 16.sp,
                    ),
                  ),
                ),
              ),
              DefaultSizedBox.vertical(35.h),
              Form(
                key: _pinFormKey,
                child: DefaultPinPut(
                  pinController: _pinController,
                  focusNode: _focusNode,
                  onCompleted: (pin) {},
                  validator: (String? pin) {
                    if (pin == null || pin.isEmpty || pin.length != 6) {
                      return 'Please enter valid code';
                    }
                    return null;
                  },
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 35.w, vertical: 6.h),
                child: BlocConsumer<VerifyEmailCubit, VerifyEmailState>(
                  builder: (context, state) {
                    if (state is VerifyEmailError) {
                      return Padding(
                        padding: EdgeInsets.symmetric(
                            horizontal: 5.w, vertical: 10.h),
                        child: ErrorText(
                          text: state.failure.error,
                        ),
                      );
                    }
                    return Container();
                  },
                  listener: (context, state) {
                    if (state is VerifyEmailSuccess) {
                      Navigator.pushNamed(context, Routes.educationRoute);
                    }
                  },
                ),
              ),
              DefaultSizedBox.vertical(45.h),
              BlocBuilder<VerifyEmailCubit, VerifyEmailState>(
                builder: (context, state) {
                  return DefaultElevatedButton(
                    buttonContent: state is VerifyEmailLoading
                        ? SizedBox(
                            width: 24.w,
                            height: 24.w,
                            child: const CircularProgressIndicator(
                              color: Colors.white,
                              strokeWidth: 3,
                            ),
                          )
                        : Text(
                            AppStrings.verifyEmail,
                            style: TextStyle(
                                color: ColorManager.white, fontSize: 24.sp),
                          ),
                    onPressed: state is VerifyEmailLoading
                        ? null
                        : () {
                            if (_pinFormKey.currentState!.validate()) {
                              context
                                  .read<VerifyEmailCubit>()
                                  .verifyEmail(verifyCode: _pinController.text);
                            }
                          },
                  );
                },
              ),
              DefaultSizedBox.vertical(21.h),
              DefaultRow(
                text: AppStrings.notReceivingCode,
                buttonText: AppStrings.resend,
                onPressed: isResendPressed
                    ? null
                    : () {
                        setState(() {
                          isResendPressed = true;
                        });
                        context.read<VerifyEmailCubit>().resendVerifyEmail();
                      },
                color: isResendPressed
                    ? ColorManager.primary.withOpacity(0.25)
                    : ColorManager.primary,
              ),
              BlocBuilder<VerifyEmailCubit, VerifyEmailState>(
                builder: (context, state) {
                  if (state is ResendVerifyEmailSuccess) {
                    return Center(
                      child: SendCodeCountdown(
                        initialDuration: const Duration(minutes: 5),
                        onTimerComplete: () {
                          isResendPressed = false;
                          setState(() {});
                        },
                      ),
                    );
                  } else if (state is ResendVerifyEmailError) {
                    return Center(
                        child: ErrorText(
                      text: state.failure.error,
                    ));
                  }
                  return Container();
                },
              )
            ],
          ),
        ),
      ),
    );
  }
}
