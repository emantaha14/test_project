import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:pop_course/core/helper/app_regx.dart';
import 'package:pop_course/features/auth/login/presentation/cubit/forgot_pass_cubit/forgot_pass_cubit.dart';
import 'package:pop_course/features/auth/login/presentation/pages/forgot_pass_second_page.dart';
import '../../../../../config/constants/assets_manager.dart';
import '../../../../../config/constants/strings_manager.dart';
import '../../../../../config/theme/color_manager.dart';
import '../../../../../config/theme/styles_manager.dart';
import '../../../../../core/common_widgets/default_sized_box.dart';
import '../../../widgets/default_text_field.dart';
import '../../../widgets/error_text.dart';

class ForgotPasswordFirstPage extends StatefulWidget {
  const ForgotPasswordFirstPage({super.key});

  @override
  State<ForgotPasswordFirstPage> createState() =>
      _ForgotPasswordFirstPageState();
}

class _ForgotPasswordFirstPageState extends State<ForgotPasswordFirstPage> {
  final TextEditingController _emailController = TextEditingController();
  final GlobalKey<FormState> _emailFormKey = GlobalKey();
  final FocusNode _emailFocusNode = FocusNode();

  bool isButtonPressed = false;

  void _emailValidateForm() {
    _emailFormKey.currentState!.validate();
  }

  @override
  void initState() {
    super.initState();
    _emailFocusNode.addListener(() {
      setState(() {});
    });
  }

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
                            Navigator.maybePop(context);
                          },
                        ),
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
                  AppStrings.emailHintText,
                  style: getBoldStyle(
                      color: ColorManager.primary, fontSize: 24.sp),
                ),
              ),
              DefaultSizedBox.vertical(10.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 28.w),
                child: Text(
                  AppStrings.emailSubtitle,
                  style: getMediumStyle(
                      color: ColorManager.primary, fontSize: 16.sp),
                ),
              ),
              DefaultSizedBox.vertical(35.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 9.5.w),
                child: DefaultTextField(
                  controller: _emailController,
                  formKey: _emailFormKey,
                  focusNode: _emailFocusNode,
                  prefixIcon: Icons.email,
                  hintText: AppStrings.emailHintText,
                  isButtonPressed: isButtonPressed,
                  validator: (String? email) {
                    if (email == null ||
                        email.isEmpty ||
                        !AppRegex.isEmailValid(_emailController.text)) {
                      return 'Please enter a valid email address';
                    }
                    return null;
                  },
                  isPassword: false,
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 24.w),
                child: BlocConsumer<ForgotPassCubit, ForgotPassState>(
                  listener: (context, state) {
                    if (state is RequestResetPassSuccess) {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => ForgotPasswordSecondPage(
                                email: _emailController.text),
                          ));
                    }
                  },
                  builder: (context, state) {
                    if (state is RequestResetPassError) {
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
              Center(
                child: SizedBox(
                  height: 70.h,
                  width: 358.w,
                  child: BlocBuilder<ForgotPassCubit, ForgotPassState>(
                    builder: (context, state) {
                      return ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: ColorManager.primary,
                          disabledBackgroundColor:
                              ColorManager.primary.withOpacity(0.5),
                        ),
                        onPressed: state is RequestResetPassLoading
                            ? null
                            : () {
                                setState(() {
                                  isButtonPressed = true;
                                  _emailValidateForm();
                                  if (_emailFormKey.currentState!.validate()) {
                                    context
                                        .read<ForgotPassCubit>()
                                        .requestResetPass(
                                            email: _emailController.text);
                                  }
                                });
                              },
                        child: state is RequestResetPassLoading
                            ? SizedBox(
                                width: 24.w,
                                height: 24.w,
                                child: const CircularProgressIndicator(
                                  color: Colors.white,
                                  strokeWidth: 3,
                                ),
                              )
                            : Text(
                                AppStrings.sendCode,
                                style: TextStyle(
                                    color: ColorManager.white, fontSize: 24.sp),
                              ),
                      );
                    },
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
