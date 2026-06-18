import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:pop_course/config/routing/routes_manager.dart';
import 'package:pop_course/config/theme/styles_manager.dart';
import 'package:pop_course/core/common_widgets/default_sized_box.dart';
import 'package:pop_course/core/helper/app_regx.dart';
import 'package:pop_course/features/auth/widgets/default_elevated_button.dart';
import 'package:pop_course/features/auth/widgets/default_text_field.dart';
import 'package:pop_course/features/auth/widgets/error_text.dart';
import 'package:pop_course/features/auth/widgets/text_field_title.dart';
import '../../../../../config/constants/assets_manager.dart';
import '../../../../../config/constants/strings_manager.dart';
import '../../../../../config/theme/color_manager.dart';
import '../cubit/forgot_pass_cubit/forgot_pass_cubit.dart';

class ResetPasswordPage extends StatefulWidget {
  final String email;
  final String code;

  const ResetPasswordPage({super.key, required this.email, required this.code});

  @override
  State<ResetPasswordPage> createState() => _ResetPasswordPageState();
}

class _ResetPasswordPageState extends State<ResetPasswordPage> {
  final FocusNode _passFocusNode = FocusNode();
  final FocusNode _confirmPassFocusNode = FocusNode();
  final TextEditingController _passController = TextEditingController();
  final TextEditingController _confirmPassController = TextEditingController();
  final GlobalKey<FormState> _passFormKey = GlobalKey();
  final GlobalKey<FormState> _confirmPassKey = GlobalKey();

  bool _isPasswordVisible = true;
  bool _isConfirmPassVisible = true;
  bool isButtonPressed = false;

  void _toggleVisibility({required bool isPassword}) {
    setState(() {
      if (isPassword) {
        _isPasswordVisible = !_isPasswordVisible;
      } else {
        _isConfirmPassVisible = !_isConfirmPassVisible;
      }
    });
  }

  void _validateForm() {
    setState(() {
      _passFormKey.currentState!.validate();
      _confirmPassKey.currentState!.validate();
    });
  }

  @override
  void initState() {
    super.initState();
    _passFocusNode.addListener(() => setState(() {}));
    _confirmPassFocusNode.addListener(() => setState(() {}));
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
                            onTap: () {
                              Navigator.maybePop(context);
                            },
                            child: SvgPicture.asset(ImageAssets.backArrow)),
                        DefaultSizedBox.horizontal(12.w),
                        Text(
                          AppStrings.resetPass,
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
                  AppStrings.setNewPass,
                  style: getBoldStyle(
                      color: ColorManager.primary, fontSize: 24.sp),
                ),
              ),
              DefaultSizedBox.vertical(10.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 28.w),
                child: Text(
                  AppStrings.resetPassSubtitle,
                  style: getMediumStyle(
                      color: ColorManager.primary, fontSize: 16.sp),
                ),
              ),
              DefaultSizedBox.vertical(35.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 13.w),
                child: const TextFieldTitle(text: AppStrings.newPass),
              ),
              DefaultSizedBox.vertical(10.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 11.w),
                child: DefaultTextField(
                  controller: _passController,
                  formKey: _passFormKey,
                  focusNode: _passFocusNode,
                  prefixIcon: Icons.lock,
                  hintText: AppStrings.passHintText,
                  isButtonPressed: isButtonPressed,
                  validator: (String? password) {
                    if (password == null || password.isEmpty) {
                      return 'Password is required';
                    }
                    if (!AppRegex.isPasswordValid(password)) {
                      return 'Password must contain:\n'
                          '- At least 8 characters\n'
                          '- At least one uppercase letter\n'
                          '- At least one lowercase letter\n'
                          '- At least one number\n'
                          '- At least one special character (@\$!%*?&)';
                    }
                    return null;
                  },
                  isPassword: true,
                  onToggleVisibility: () => _toggleVisibility(isPassword: true),
                  isPasswordVisible: _isPasswordVisible,
                ),
              ),
              DefaultSizedBox.vertical(18.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 13.w),
                child: const TextFieldTitle(text: AppStrings.confirmPassTitle),
              ),
              DefaultSizedBox.vertical(10.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 11.w),
                child: DefaultTextField(
                  controller: _confirmPassController,
                  formKey: _confirmPassKey,
                  focusNode: _confirmPassFocusNode,
                  prefixIcon: Icons.lock,
                  hintText: AppStrings.passHintText,
                  isButtonPressed: isButtonPressed,
                  validator: (String? password) {
                    if (password == null ||
                        password.isEmpty ||
                        password != _passController.text) {
                      return 'Passwords do not match';
                    }
                    return null;
                  },
                  isPassword: true,
                  onToggleVisibility: () =>
                      _toggleVisibility(isPassword: false),
                  isPasswordVisible: _isConfirmPassVisible,
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 24.w),
                child: BlocConsumer<ForgotPassCubit, ForgotPassState>(
                  listener: (context, state) {
                    if (state is ConfirmResetPassSuccess) {
                      Navigator.pushNamed(context, Routes.loginRoute);
                    }
                  },
                  builder: (context, state) {
                    if (state is ConfirmResetPassError) {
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
              BlocBuilder<ForgotPassCubit, ForgotPassState>(
                builder: (context, state) {
                  return DefaultElevatedButton(
                    buttonContent: state is ConfirmResetPassLoading
                        ? SizedBox(
                            width: 24.w,
                            height: 24.w,
                            child: const CircularProgressIndicator(
                              color: Colors.white,
                              strokeWidth: 3,
                            ),
                          )
                        : Text(
                            AppStrings.confirm,
                            style: TextStyle(
                                color: ColorManager.white, fontSize: 24.sp),
                          ),
                    onPressed: state is ConfirmResetPassLoading
                        ? null
                        : () {
                            _validateForm();
                            if (_passFormKey.currentState!.validate() &&
                                _confirmPassKey.currentState!.validate()) {
                              context.read<ForgotPassCubit>().confirmResetPass(
                                  email: widget.email,
                                  code: widget.code,
                                  password: _confirmPassController.text);
                            }
                          },
                  );
                },
              )
            ],
          ),
        ),
      ),
    );
  }
}
