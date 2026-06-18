import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:pop_course/config/theme/color_manager.dart';
import 'package:pop_course/core/app/app_prefs.dart';
import 'package:pop_course/core/common_widgets/default_sized_box.dart';
import 'package:pop_course/core/helper/app_regx.dart';
import 'package:pop_course/core/helper/constants.dart';
import 'package:pop_course/features/auth/widgets/default_text_field.dart';
import 'package:pop_course/features/auth/widgets/error_text.dart';
import 'package:pop_course/features/auth/widgets/text_field_title.dart';
import 'package:pop_course/features/home/presentation/cubit/edit_profile/edit_page_cubit.dart';
import 'package:pop_course/features/home/widgets/edit_title_container.dart';
import '../../../../config/constants/strings_manager.dart';
import '../../../../config/theme/styles_manager.dart';
import '../../../../core/app/di.dart';
import '../../widgets/account_appbar.dart';
import '../../widgets/buttons_visibility.dart';

class EditProfilePage extends StatefulWidget {
  const EditProfilePage({super.key});

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  final FocusNode emailFocusNode = FocusNode();
  final FocusNode passFocusNode = FocusNode();
  final FocusNode confirmPassFocusNode = FocusNode();
  final FocusNode oldPassFocusNode = FocusNode();
  final FocusNode nameFocusNode = FocusNode();
  final FocusNode phoneFocusNode = FocusNode();

  TextEditingController emailController = TextEditingController();

  TextEditingController passController = TextEditingController();
  TextEditingController confirmPassController = TextEditingController();
  TextEditingController oldPassController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController nameController = TextEditingController();

  final GlobalKey<FormState> emailFormKey = GlobalKey();
  final GlobalKey<FormState> passFormKey = GlobalKey();
  final GlobalKey<FormState> confirmPassFormKey = GlobalKey();
  final GlobalKey<FormState> oldPassFormKey = GlobalKey();
  final GlobalKey<FormState> nameFormKey = GlobalKey();
  final GlobalKey<FormState> phoneFormKey = GlobalKey();

  bool isPasswordVisible = true;
  bool isConfirmPassVisible = true;
  bool isOldPassVisible = true;
  bool isGeneralButPressed = false;
  bool isPasswordButPressed = false;
  bool isTextEntered = false;
  bool isPasswordInfoEntered = false;

  void toggleVisibility({required int pass}) {
    setState(() {
      if (pass == 0) {
        isPasswordVisible = !isPasswordVisible;
      } else if (pass == 1) {
        isConfirmPassVisible = !isConfirmPassVisible;
      } else {
        isOldPassVisible = !isOldPassVisible;
      }
    });
  }

  void checkIfGeneralInfoEntered() {
    setState(() {
      isTextEntered = emailController.text.isNotEmpty ||
          phoneController.text.isNotEmpty ||
          nameController.text.isNotEmpty;
    });
  }

  void checkIfPasswordInfoEntered() {
    setState(() {
      isPasswordInfoEntered = passController.text.isNotEmpty ||
          confirmPassController.text.isNotEmpty ||
          oldPassController.text.isNotEmpty;
    });
  }

  final AppPrefs _appPrefs = AppPrefs(sl());

  @override
  void initState() {
    super.initState();
    phoneFocusNode.addListener(() => setState(() {}));
    emailFocusNode.addListener(() => setState(() {}));
    nameFocusNode.addListener(() => setState(() {}));
    passFocusNode.addListener(() => setState(() {}));
    confirmPassFocusNode.addListener(() => setState(() {}));
    oldPassFocusNode.addListener(() => setState(() {}));
    emailController.addListener(checkIfGeneralInfoEntered);
    passController.addListener(checkIfPasswordInfoEntered);
    confirmPassController.addListener(checkIfPasswordInfoEntered);
    oldPassController.addListener(checkIfPasswordInfoEntered);
    phoneController.addListener(checkIfGeneralInfoEntered);
    nameController.addListener(checkIfGeneralInfoEntered);
    nameController.text = UserInformation().fullName ?? '';
    phoneController.text = UserInformation().phoneNumber ?? '';
    emailController.text = UserInformation().email ?? '';
  }

  @override
  void dispose() {
    emailFocusNode.dispose();
    passFocusNode.dispose();
    confirmPassFocusNode.dispose();
    oldPassFocusNode.dispose();
    nameFocusNode.dispose();
    phoneFocusNode.dispose();
    emailController.dispose();
    passController.dispose();
    confirmPassController.dispose();
    oldPassController.dispose();
    phoneController.dispose();
    nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      behavior: HitTestBehavior.opaque,
      child: Scaffold(
        body: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const AccountAppbar(
                  title: AppStrings.editProfile,
                ),
                const EditTitleContainer(title: AppStrings.generalInfo),
                DefaultSizedBox.vertical(35.h),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 24.w),
                  child: const TextFieldTitle(text: AppStrings.nameTitle),
                ),
                DefaultSizedBox.vertical(10.h),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 19.w),
                  child: DefaultTextField(
                    controller: nameController,
                    formKey: nameFormKey,
                    focusNode: nameFocusNode,
                    prefixIcon: Icons.person,
                    hintText: AppStrings.nameHintText,
                    isButtonPressed: isGeneralButPressed,
                    validator: (String? name) {
                      if (name!.length < 3 && name.isNotEmpty) {
                        return 'Please enter your name';
                      }
                      return null;
                    },
                    isPassword: false,
                  ),
                ),
                DefaultSizedBox.vertical(15.h),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 24.w),
                  child: const TextFieldTitle(text: AppStrings.phoneTitle),
                ),
                DefaultSizedBox.vertical(10.h),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 19.w),
                  child: DefaultTextField(
                    controller: phoneController,
                    formKey: phoneFormKey,
                    focusNode: phoneFocusNode,
                    prefixIcon: Icons.phone,
                    hintText: AppStrings.phoneHintText,
                    isButtonPressed: isGeneralButPressed,
                    validator: (String? phone) {
                      if (!AppRegex.isPhoneNumberValid(phone!) &&
                          phone.isNotEmpty) {
                        return 'The mobile number is invalid';
                      }
                      return null;
                    },
                    keyboardType: TextInputType.phone,
                    isPassword: false,
                  ),
                ),
                DefaultSizedBox.vertical(15.h),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 24.w),
                  child: const TextFieldTitle(text: AppStrings.emailTitle),
                ),
                DefaultSizedBox.vertical(10.h),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 19.w),
                  child: DefaultTextField(
                    controller: emailController,
                    formKey: emailFormKey,
                    focusNode: emailFocusNode,
                    prefixIcon: Icons.email,
                    hintText: AppStrings.emailHintText,
                    isButtonPressed: isGeneralButPressed,
                    validator: (String? email) {
                      if (!AppRegex.isEmailValid(email!) && email.isNotEmpty) {
                        return 'The email is invalid';
                      }
                      return null;
                    },
                    isPassword: false,
                  ),
                ),
                BlocConsumer<EditProfileCubit, EditPageState>(
                  builder: (context, state) {
                    if (state is ChangeDataSuccess) {
                      if (state.changeDataResponse.requireVerify) {
                        // _appPrefs.removeToken();
                      }
                    } else if (state is ChangeDataError) {
                      return Padding(
                        padding: EdgeInsets.symmetric(
                            horizontal: 55.w, vertical: 10.h),
                        child: ErrorText(text: state.failure.error),
                      );
                    }
                    return Container();
                  },
                  listener: (context, state) {
                    if (state is ChangeDataSuccess) {
                      Fluttertoast.showToast(
                          msg: 'Data changed Successfully',
                          toastLength: Toast.LENGTH_LONG,
                          gravity: ToastGravity.BOTTOM,
                          timeInSecForIosWeb: 5,
                          backgroundColor: ColorManager.green,
                          textColor: Colors.white,
                          fontSize: 16.sp);
                    }
                  },
                ),
                DefaultSizedBox.vertical(33.h),
                BlocBuilder<EditProfileCubit, EditPageState>(
                  builder: (context, state) {
                    return ButtonsVisibility(
                      visibilityCondition: isTextEntered,
                      buttonContent: state is ChangeDataLoadingState
                          ? SizedBox(
                              width: 24.w,
                              height: 24.w,
                              child: const CircularProgressIndicator(
                                color: Colors.white,
                                strokeWidth: 3,
                              ),
                            )
                          : Text(
                              AppStrings.save,
                              style: getRegularStyle(
                                  color: ColorManager.white, fontSize: 15.sp),
                            ),
                      saveOnPressed: state is ChangeDataLoadingState
                          ? null
                          : () {
                              setState(() {
                                isGeneralButPressed = true;
                                String? fullName;
                                String? email;
                                String? phoneNumber;

                                if (nameController.text.isNotEmpty) {
                                  if (nameFormKey.currentState!.validate()) {
                                    fullName = nameController.text;
                                  }
                                }

                                if (emailController.text.isNotEmpty) {
                                  if (emailFormKey.currentState!.validate()) {
                                    email = emailController.text;
                                  }
                                }

                                if (phoneController.text.isNotEmpty) {
                                  if (phoneFormKey.currentState!.validate()) {
                                    phoneNumber = phoneController.text;
                                  }
                                }

                                if (nameFormKey.currentState!.validate() ||
                                    emailFormKey.currentState!.validate() ||
                                    phoneFormKey.currentState!.validate()) {
                                  context.read<EditProfileCubit>().changeData(
                                        fullName: fullName,
                                        email: email,
                                        phoneNumber: phoneNumber,
                                      );
                                }
                              });
                            },
                      cancelOnPressed: () {
                        setState(() {
                          isTextEntered = false;
                        });
                      },
                    );
                  },
                ),
                DefaultSizedBox.vertical(25.h),
                const EditTitleContainer(title: AppStrings.changePass),
                DefaultSizedBox.vertical(35.h),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 24.w),
                  child: const TextFieldTitle(text: AppStrings.newPass),
                ),
                DefaultSizedBox.vertical(10.h),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 19.w),
                  child: DefaultTextField(
                    controller: passController,
                    formKey: passFormKey,
                    focusNode: passFocusNode,
                    prefixIcon: Icons.lock,
                    hintText: AppStrings.passHintText,
                    isButtonPressed: isPasswordButPressed,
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
                    isPasswordVisible: isPasswordVisible,
                    onToggleVisibility: () => toggleVisibility(pass: 0),
                  ),
                ),
                DefaultSizedBox.vertical(15.h),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 24.w),
                  child:
                      const TextFieldTitle(text: AppStrings.confirmPassTitle),
                ),
                DefaultSizedBox.vertical(10.h),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 19.w),
                  child: DefaultTextField(
                    controller: confirmPassController,
                    formKey: confirmPassFormKey,
                    focusNode: confirmPassFocusNode,
                    prefixIcon: Icons.lock,
                    hintText: AppStrings.confirmPassHintText,
                    isButtonPressed: isPasswordButPressed,
                    validator: (String? pass) {
                      if (pass != passController.text && pass!.isNotEmpty) {
                        return 'Passwords do not match';
                      }
                      return null;
                    },
                    isPassword: true,
                    isPasswordVisible: isConfirmPassVisible,
                    onToggleVisibility: () => toggleVisibility(pass: 1),
                  ),
                ),
                DefaultSizedBox.vertical(15.h),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 24.w),
                  child: const TextFieldTitle(text: AppStrings.oldPass),
                ),
                DefaultSizedBox.vertical(10.h),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 19.w),
                  child: DefaultTextField(
                    controller: oldPassController,
                    formKey: oldPassFormKey,
                    focusNode: oldPassFocusNode,
                    prefixIcon: Icons.lock,
                    hintText: AppStrings.oldPassHintTxt,
                    isButtonPressed: isPasswordButPressed,
                    validator: (String? pass) {
                      if (!AppRegex.isPasswordValid(pass!) && pass.isNotEmpty) {
                        return 'Password is invalid';
                      }
                      return null;
                    },
                    isPassword: true,
                    isPasswordVisible: isOldPassVisible,
                    onToggleVisibility: () => toggleVisibility(pass: 2),
                  ),
                ),
                BlocConsumer<EditProfileCubit, EditPageState>(
                  builder: (context, state) {
                    if (state is ChangePasswordError) {
                      return Padding(
                        padding: EdgeInsets.symmetric(
                            horizontal: 55.w, vertical: 10.h),
                        child: ErrorText(text: state.failure.error),
                      );
                    }
                    return Container();
                  },
                  listener: (context, state) {
                    if (state is ChangePasswordSuccess) {
                      Fluttertoast.showToast(
                          msg: 'Password changed Successfully',
                          toastLength: Toast.LENGTH_LONG,
                          gravity: ToastGravity.BOTTOM,
                          timeInSecForIosWeb: 5,
                          backgroundColor: ColorManager.green,
                          textColor: Colors.white,
                          fontSize: 16.sp);
                    }
                  },
                ),
                DefaultSizedBox.vertical(33.h),
                BlocBuilder<EditProfileCubit, EditPageState>(
                  builder: (context, state) {
                    return ButtonsVisibility(
                      buttonContent: state is ChangePasswordLoadingState
                          ? SizedBox(
                              width: 24.w,
                              height: 24.w,
                              child: const CircularProgressIndicator(
                                color: Colors.white,
                                strokeWidth: 3,
                              ),
                            )
                          : Text(
                              AppStrings.save,
                              style: getRegularStyle(
                                  color: ColorManager.white, fontSize: 15.sp),
                            ),
                      visibilityCondition: isPasswordInfoEntered,
                      saveOnPressed: state is ChangePasswordLoadingState
                          ? null
                          : () {
                              setState(() {
                                isPasswordButPressed = true;
                                if (passFormKey.currentState!.validate() &&
                                    confirmPassFormKey.currentState!
                                        .validate() &&
                                    oldPassFormKey.currentState!.validate()) {
                                  context
                                      .read<EditProfileCubit>()
                                      .changePassword(
                                          oldPass: oldPassController.text,
                                          newPass: confirmPassController.text);
                                }
                              });
                            },
                      cancelOnPressed: () {
                        setState(() {
                          isPasswordInfoEntered = false;
                        });
                      },
                    );
                  },
                ),
                DefaultSizedBox.vertical(40.h),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
