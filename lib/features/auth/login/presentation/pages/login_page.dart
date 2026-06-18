import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pop_course/config/constants/assets_manager.dart';
import 'package:pop_course/config/theme/color_manager.dart';
import 'package:pop_course/config/theme/font_manager.dart';
import 'package:pop_course/config/theme/styles_manager.dart';
import 'package:pop_course/core/app/app_prefs.dart';
import 'package:pop_course/core/common_widgets/default_sized_box.dart';
import 'package:pop_course/core/helper/app_regx.dart';
import 'package:pop_course/core/helper/constants.dart';
import 'package:pop_course/features/auth/login/presentation/cubit/login_cubit/login_cubit.dart';
import 'package:pop_course/features/auth/widgets/default_divider.dart';
import 'package:pop_course/features/auth/widgets/default_row.dart';
import 'package:pop_course/features/auth/widgets/error_text.dart';
import '../../../../../config/constants/strings_manager.dart';
import '../../../../../config/routing/routes_manager.dart';
import '../../../../../core/app/di.dart';
import '../../../../../core/common_widgets/default_loading_widget.dart';
import '../../../signup/presentation/pages/verify_email_page.dart';
import '../../../widgets/default_text_field.dart';
import '../../../widgets/text_field_title.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final FocusNode _emailFocusNode = FocusNode();
  final FocusNode _passFocusNode = FocusNode();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passController = TextEditingController();
  final GlobalKey<FormState> _emailForm = GlobalKey();
  final GlobalKey<FormState> _passForm = GlobalKey();

  bool isButtonPressed = false;
  bool _isPasswordVisible = true;
  final AppPrefs _appPrefs = sl<AppPrefs>();

  void validateForm() {
    setState(() {
      _passForm.currentState!.validate();
      _emailForm.currentState!.validate();
    });
  }

  void _togglePasswordVisibility() {
    setState(() {
      _isPasswordVisible = !_isPasswordVisible;
    });
  }

  @override
  void initState() {
    super.initState();
    _emailFocusNode.addListener(() {
      setState(() {});
    });
    _passFocusNode.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    _emailFocusNode.dispose();
    _passFocusNode.dispose();
    _emailController.dispose();
    _passController.dispose();
    super.dispose();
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
                    ImageAssets.loginAppbar,
                    width: 428.w,
                    height: 364.h,
                  ),
                  Positioned(
                    top: 60.h,
                    left: 107.w,
                    child: Column(
                      children: [
                        Image.asset(
                          ImageAssets.splashLogo,
                          width: 121.61.w,
                          height: 118.27.h,
                        ),
                        Image.asset(
                          ImageAssets.splashLogoText,
                          width: 216.72.w,
                          height: 54.06.h,
                        ),
                      ],
                    ),
                  ),
                  Positioned(
                    top: 300.h,
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                          horizontal: 28.w, vertical: 24.h),
                      child: Text(
                        AppStrings.signIn,
                        style: Theme.of(context).textTheme.headlineMedium,
                      ),
                    ),
                  ),
                ],
              ),
              DefaultSizedBox.vertical(20.h),
              const DefaultDivider(),
              DefaultSizedBox.vertical(24.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 11.w),
                child: const TextFieldTitle(
                  text: AppStrings.emailTitle,
                ),
              ),
              DefaultSizedBox.vertical(10.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 10.w),
                child: DefaultTextField(
                  controller: _emailController,
                  formKey: _emailForm,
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
              DefaultSizedBox.vertical(12.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 11.w),
                child: const TextFieldTitle(
                  text: AppStrings.passTitle,
                ),
              ),
              const DefaultSizedBox.vertical(8),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 10.w),
                child: DefaultTextField(
                  controller: _passController,
                  formKey: _passForm,
                  focusNode: _passFocusNode,
                  prefixIcon: Icons.lock,
                  hintText: AppStrings.passHintText,
                  isButtonPressed: isButtonPressed,
                  validator: (String? email) {
                    if (email == null || email.isEmpty) {
                      return 'password is required';
                    }
                    return null;
                  },
                  isPassword: true,
                  isPasswordVisible: _isPasswordVisible,
                  onToggleVisibility: _togglePasswordVisibility,
                ),
              ),
              DefaultSizedBox.vertical(18.h),
              BlocConsumer<LoginCubit, LoginState>(
                builder: (context, state) {
                  if (state is LoginSuccessState) {
                    _appPrefs.setToken(state.loginResponse.token).then(
                      (value) {
                        _appPrefs.getToken();
                      },
                    );
                  } else if (state is LoginErrorState) {
                    return Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: 48.w,
                      ),
                      child: ErrorText(text: state.failure.error),
                    );
                  }
                  return Container();
                },
                listener: (BuildContext context, LoginState state) {
                  if (state is LoginSuccessState) {
                    UserInformation().updateUserInformation(
                      id: state.loginResponse.id,
                      fullName: state.loginResponse.fullName,
                      email: state.loginResponse.email,
                      facultyId: state.loginResponse.facultyId,
                      phoneNumber: state.loginResponse.phoneNumber,
                      role: state.loginResponse.role,
                    );
                    if (state.loginResponse.verified == false) {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                VerifyEmailPage(email: _emailController.text),
                          ));
                    } else if (state.loginResponse.facultyId == null) {
                      Navigator.pushNamed(context, Routes.educationRoute);
                    } else {
                      Navigator.pushNamed(context, Routes.homeRoute);
                    }
                  }
                },
              ),
              DefaultSizedBox.vertical(20.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 28.w),
                child: Align(
                  alignment: AlignmentDirectional.topEnd,
                  child: TextButton(
                    onPressed: () {
                      Navigator.pushNamed(context, Routes.forgotPassRoute);
                    },
                    child: Text(
                      AppStrings.forgotPass,
                      style: getSemiBoldStyle(
                          color: ColorManager.primary,
                          fontSize: FontSizeManager.s17),
                    ),
                  ),
                ),
              ),
              DefaultSizedBox.vertical(40.h),
              Center(
                child: SizedBox(
                  height: 70.h,
                  width: 360.w,
                  child: BlocBuilder<LoginCubit, LoginState>(
                    builder: (context, state) {
                      return ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: ColorManager.primary,
                          disabledBackgroundColor:
                              ColorManager.primary.withOpacity(0.5),
                        ),
                        onPressed: state is LoginLoadingState
                            ? null
                            : () {
                                isButtonPressed = true;
                                validateForm();
                                if (_emailForm.currentState!.validate() &&
                                    _passForm.currentState!.validate()) {
                                  context.read<LoginCubit>().login(
                                      email: _emailController.text,
                                      password: _passController.text);
                                }
                              },
                        child: state is LoginLoadingState
                            ? SizedBox(
                                width: 24.w,
                                height: 24.w,
                                child: const CircularProgressIndicator(
                                  color: Colors.white,
                                  strokeWidth: 3,
                                ),
                              )
                            : Text(
                                AppStrings.login,
                                style: TextStyle(
                                    color: ColorManager.white, fontSize: 24.sp),
                              ),
                      );
                    },
                  ),
                ),
              ),
              DefaultSizedBox.vertical(34.h),
              DefaultRow(
                text: AppStrings.newToUs,
                buttonText: AppStrings.signUp,
                onPressed: () {
                  Navigator.pushNamed(context, Routes.signUpRoute);
                },
              ),
              DefaultSizedBox.vertical(34.h),
            ],
          ),
        ),
      ),
    );
  }
}
