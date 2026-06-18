import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:pop_course/config/constants/assets_manager.dart';
import 'package:pop_course/config/constants/strings_manager.dart';
import 'package:pop_course/config/theme/color_manager.dart';
import 'package:pop_course/core/common_widgets/default_sized_box.dart';
import 'package:pop_course/core/helper/app_regx.dart';
import 'package:pop_course/features/auth/signup/presentation/cubit/signup_cubit/signup_cubit.dart';
import 'package:pop_course/features/auth/signup/presentation/pages/verify_email_page.dart';
import 'package:pop_course/features/auth/widgets/default_text_field.dart';
import 'package:pop_course/features/auth/widgets/default_row.dart';
import 'package:pop_course/features/auth/widgets/phone_number_field.dart';
import '../../../../../config/routing/routes_manager.dart';
import '../../../../../core/helper/country_codes.dart';
import '../../../../../core/app/app_prefs.dart';
import '../../../../../core/app/di.dart';
import '../../../../../core/helper/constants.dart';
import '../../../widgets/default_divider.dart';
import '../../../widgets/error_text.dart';
import '../../../widgets/text_field_title.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final FocusNode emailFocusNode = FocusNode();
  final FocusNode passFocusNode = FocusNode();
  final FocusNode confirmPassFocusNode = FocusNode();
  final FocusNode nameFocusNode = FocusNode();
  final FocusNode phoneFocusNode = FocusNode();

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passController = TextEditingController();
  final TextEditingController confirmPassController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController nameController = TextEditingController();

  final GlobalKey<FormState> emailFormKey = GlobalKey();
  final GlobalKey<FormState> passFormKey = GlobalKey();
  final GlobalKey<FormState> confirmPassFormKey = GlobalKey();
  final GlobalKey<FormState> nameFormKey = GlobalKey();
  final GlobalKey<FormState> phoneFormKey = GlobalKey();

  bool isPasswordVisible = true;
  bool isConfirmPassVisible = true;
  bool isButtonPressed = false;
  bool isButtonEnabled = true;

  /// Country selected in the phone field; combined with the local number to
  /// build the full international number sent to the API.
  Country _selectedCountry = kDefaultCountry;
  final AppPrefs _appPrefs = sl<AppPrefs>();

  void toggleVisibility({required bool isPassword}) {
    setState(() {
      if (isPassword) {
        isPasswordVisible = !isPasswordVisible;
      } else {
        isConfirmPassVisible = !isConfirmPassVisible;
      }
    });
  }

  void validateForm() {
    nameFormKey.currentState?.validate();
    emailFormKey.currentState?.validate();
    phoneFormKey.currentState?.validate();
    passFormKey.currentState?.validate();
    confirmPassFormKey.currentState?.validate();
  }

  @override
  void initState() {
    super.initState();
    phoneFocusNode.addListener(() => setState(() {}));
    emailFocusNode.addListener(() => setState(() {}));
    nameFocusNode.addListener(() => setState(() {}));
    passFocusNode.addListener(() => setState(() {}));
    confirmPassFocusNode.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    emailFocusNode.dispose();
    passFocusNode.dispose();
    confirmPassFocusNode.dispose();
    nameFocusNode.dispose();
    phoneFocusNode.dispose();
    emailController.dispose();
    passController.dispose();
    confirmPassController.dispose();
    phoneController.dispose();
    nameController.dispose();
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
                    ImageAssets.signupAppbar,
                    width: 428.w,
                    height: 288.h,
                  ),
                  Positioned(
                    top: 28.h,
                    left: 30.h,
                    child: InkWell(
                      child: SvgPicture.asset(ImageAssets.backArrow),
                      onTap: () {
                        Navigator.of(context).maybePop();
                      },
                    ),
                  ),
                  Positioned(
                    top: 60.h,
                    left: 123.w,
                    child: Column(
                      children: [
                        Image.asset(
                          ImageAssets.splashLogo,
                          width: 87.38.w,
                          height: 84.98.h,
                        ),
                        Image.asset(
                          ImageAssets.splashLogoText,
                          width: 180.w,
                          height: 45.h,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 28.w),
                child: Text(
                  AppStrings.signUp,
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
              ),
              DefaultSizedBox.vertical(20.h),
              const DefaultDivider(),
              DefaultSizedBox.vertical(20.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 11.w),
                child: const TextFieldTitle(
                  text: AppStrings.nameTitle,
                ),
              ),
              DefaultSizedBox.vertical(10.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 8.w),
                child: DefaultTextField(
                  isPassword: false,
                  controller: nameController,
                  formKey: nameFormKey,
                  focusNode: nameFocusNode,
                  prefixIcon: Icons.person,
                  hintText: AppStrings.nameHintText,
                  isButtonPressed: isButtonPressed,
                  validator: (String? value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your name';
                    }
                    return null;
                  },
                ),
              ),
              DefaultSizedBox.vertical(14.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 11.w),
                child: const TextFieldTitle(
                  text: AppStrings.emailTitle,
                ),
              ),
              DefaultSizedBox.vertical(10.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 8.w),
                child: DefaultTextField(
                  isPassword: false,
                  controller: emailController,
                  formKey: emailFormKey,
                  focusNode: emailFocusNode,
                  prefixIcon: Icons.email,
                  hintText: AppStrings.emailHintText,
                  isButtonPressed: isButtonPressed,
                  validator: (String? value) {
                    if (value == null ||
                        value.isEmpty ||
                        !AppRegex.isEmailValid(emailController.text)) {
                      return 'Please enter a valid email address';
                    }
                    return null;
                  },
                ),
              ),
              DefaultSizedBox.vertical(14.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 11.w),
                child: const TextFieldTitle(
                  text: AppStrings.phoneTitle,
                ),
              ),
              DefaultSizedBox.vertical(10.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 8.w),
                child: PhoneNumberField(
                  controller: phoneController,
                  formKey: phoneFormKey,
                  focusNode: phoneFocusNode,
                  hintText: AppStrings.phoneHintText,
                  isButtonPressed: isButtonPressed,
                  initialCountry: _selectedCountry,
                  onCountryChanged: (country) => _selectedCountry = country,
                  validator: (String? value) {
                    if (value == null ||
                        value.isEmpty ||
                        !AppRegex.isPhoneNumberValid(phoneController.text)) {
                      return 'Please enter a valid phone number';
                    }
                    return null;
                  },
                ),
              ),
              DefaultSizedBox.vertical(14.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 11.w),
                child: const TextFieldTitle(
                  text: AppStrings.passTitle,
                ),
              ),
              DefaultSizedBox.vertical(10.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 8.w),
                child: DefaultTextField(
                  isPassword: true,
                  controller: passController,
                  formKey: passFormKey,
                  focusNode: passFocusNode,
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
                  isPasswordVisible: isPasswordVisible,
                  onToggleVisibility: () => toggleVisibility(isPassword: true),
                ),
              ),
              DefaultSizedBox.vertical(14.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 11.w),
                child: const TextFieldTitle(
                  text: AppStrings.confirmPassTitle,
                ),
              ),
              DefaultSizedBox.vertical(10.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 8.w),
                child: DefaultTextField(
                  controller: confirmPassController,
                  formKey: confirmPassFormKey,
                  focusNode: confirmPassFocusNode,
                  prefixIcon: Icons.lock,
                  hintText: AppStrings.confirmPassHintText,
                  isButtonPressed: isButtonPressed,
                  validator: (value) {
                    if (value == null ||
                        value.isEmpty ||
                        value != passController.text) {
                      return 'Passwords do not match';
                    }
                    return null;
                  },
                  isPassword: true,
                  onToggleVisibility: () => toggleVisibility(isPassword: false),
                  isPasswordVisible: isConfirmPassVisible,
                ),
              ),
              BlocConsumer<SignupCubit, SignupState>(
                builder: (context, state) {
                  if (state is SignupSuccessState) {
                    _appPrefs.setToken(state.signupResponse.token).then(
                          (value) {},
                        );
                  } else if (state is SignupErrorState) {
                    return Padding(
                      padding: EdgeInsets.symmetric(
                          horizontal: 48.w, vertical: 10.h),
                      child: ErrorText(
                        text: state.failure.error,
                      ),
                    );
                  }
                  return Container();
                },
                listener: (BuildContext context, SignupState state) {
                  if (state is SignupSuccessState) {
                    UserInformation().updateUserInformation(
                      id: state.signupResponse.id,
                      fullName: state.signupResponse.fullName,
                      email: state.signupResponse.email,
                      facultyId: state.signupResponse.facultyId,
                      phoneNumber: state.signupResponse.phoneNumber,
                      role: state.signupResponse.role,
                    );
                    isButtonEnabled = true;
                    if (state.signupResponse.verified == false) {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                VerifyEmailPage(email: emailController.text),
                          ));
                    } else if (state.signupResponse.facultyId == null) {
                      Navigator.pushNamed(context, Routes.educationRoute);
                    } else {
                      Navigator.pushNamed(context, Routes.loginRoute);
                    }
                  } else if (state is SignupErrorState) {
                    setState(() {
                      isButtonEnabled = true;
                    });
                  }
                },
              ),
              DefaultSizedBox.vertical(38.h),
              Center(
                child: SizedBox(
                  height: 70.h,
                  width: 360.w,
                  child: BlocBuilder<SignupCubit, SignupState>(
                    builder: (context, state) {
                      return ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: ColorManager.primary,
                          disabledBackgroundColor:
                              ColorManager.primary.withOpacity(0.5),
                        ),
                        onPressed: isButtonEnabled
                            ? state is SignupLoadingState
                                ? null
                                : () {
                                    setState(() {
                                      isButtonPressed = true;
                                      validateForm();
                                      if (nameFormKey.currentState!.validate() &&
                                          emailFormKey.currentState!
                                              .validate() &&
                                          phoneFormKey.currentState!
                                              .validate() &&
                                          passFormKey.currentState!
                                              .validate() &&
                                          confirmPassFormKey.currentState!
                                              .validate()) {
                                        isButtonEnabled = false;
                                        context.read<SignupCubit>().signup(
                                            fullName: nameController.text,
                                            password:
                                                confirmPassController.text,
                                            email: emailController.text,
                                            phoneNumber:
                                                '${_selectedCountry.dialCode}${phoneController.text}');
                                      }
                                    });
                                  }
                            : null,
                        child: state is SignupLoadingState
                            ? SizedBox(
                                width: 24.w,
                                height: 24.w,
                                child: const CircularProgressIndicator(
                                  color: Colors.white,
                                  strokeWidth: 3,
                                ),
                              )
                            : Text(
                                AppStrings.createAccount,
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
                text: AppStrings.alreadyMember,
                buttonText: AppStrings.signIn,
                onPressed: () {
                  Navigator.pushNamed(context, Routes.loginRoute);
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
