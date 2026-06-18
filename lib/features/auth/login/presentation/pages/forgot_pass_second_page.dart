import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:pop_course/config/theme/styles_manager.dart';
import 'package:pop_course/core/common_widgets/default_sized_box.dart';
import 'package:pop_course/features/auth/login/presentation/pages/reset_pass_page.dart';
import 'package:pop_course/features/auth/widgets/default_elevated_button.dart';
import 'package:pop_course/features/auth/widgets/default_pinput.dart';
import '../../../../../config/constants/assets_manager.dart';
import '../../../../../config/constants/strings_manager.dart';
import '../../../../../config/theme/color_manager.dart';
import '../../../widgets/error_text.dart';
import '../cubit/forgot_pass_cubit/forgot_pass_cubit.dart';

class ForgotPasswordSecondPage extends StatefulWidget {
  final String email;

  const ForgotPasswordSecondPage({super.key, required this.email});

  @override
  State<ForgotPasswordSecondPage> createState() =>
      _ForgotPasswordSecondPageState();
}

class _ForgotPasswordSecondPageState extends State<ForgotPasswordSecondPage> {
  final _pinController = TextEditingController();
  final _focusNode = FocusNode();
  final GlobalKey<FormState> _pinFormKey = GlobalKey();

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
                            onTap: () {
                              Navigator.maybePop(context);
                            },
                            child: SvgPicture.asset(ImageAssets.backArrow)),
                        DefaultSizedBox.horizontal(14.w),
                        Text(
                          AppStrings.forgotPassTitle,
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
                  AppStrings.enterDigits,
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
                    '${AppStrings.forgotPassSendSubtitle}${widget.email}',
                    style: getMediumStyle(
                        color: ColorManager.primary, fontSize: 16.sp),
                  ),
                ),
              ),
              DefaultSizedBox.vertical(35.h),
              Form(
                key: _pinFormKey,
                child: DefaultPinPut(
                  validator: (String? pin) {
                    if (pin == null || pin.isEmpty || pin.length != 6) {
                      return 'Please enter valid code';
                    }
                    return null;
                  },
                  pinController: _pinController,
                  focusNode: _focusNode,
                  onCompleted: (pin) {},
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 24.w),
                child: BlocConsumer<ForgotPassCubit, ForgotPassState>(
                  listener: (context, state) {
                    if (state is VerifyResetPassSuccess) {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => ResetPasswordPage(
                              email: widget.email,
                              code: _pinController.text,
                            ),
                          ));
                    }
                  },
                  builder: (context, state) {
                    if (state is VerifyResetPassError) {
                      return Padding(
                        padding: EdgeInsets.symmetric(
                            horizontal: 12.w, vertical: 12.h),
                        child: ErrorText(text: state.failure.error),
                      );
                    }
                    return Container();
                  },
                ),
              ),
              DefaultSizedBox.vertical(50.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 42.w),
                child: BlocBuilder<ForgotPassCubit, ForgotPassState>(
                  builder: (context, state) {
                    return DefaultElevatedButton(
                      buttonContent: state is VerifyResetPassLoading
                          ? SizedBox(
                              width: 24.w,
                              height: 24.w,
                              child: const CircularProgressIndicator(
                                color: Colors.white,
                                strokeWidth: 3,
                              ),
                            )
                          : Text(
                              AppStrings.continuee,
                              style: TextStyle(
                                  color: ColorManager.white, fontSize: 24.sp),
                            ),
                      onPressed: state is VerifyResetPassLoading
                          ? null
                          : () {
                              if (_pinFormKey.currentState!.validate()) {
                                context.read<ForgotPassCubit>().verifyResetPass(
                                    email: widget.email,
                                    code: _pinController.text);
                              }
                            },
                    );
                  },
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
