import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'dart:async';
import 'package:pop_course/config/constants/assets_manager.dart';
import 'package:pop_course/config/constants/constants_manager.dart';
import 'package:pop_course/core/app/app_prefs.dart';
import 'package:pop_course/core/common_widgets/default_sized_box.dart';
import 'package:pop_course/core/helper/constants.dart';
import 'package:pop_course/features/onboarding/presentation/pages/main_onboarding_page.dart';
import 'package:pop_course/features/splash/presentation/cubit/user_info_cubit.dart';
import '../../../../config/constants/values_manager.dart';
import '../../../../config/routing/routes_manager.dart';
import '../../../../core/app/di.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  SplashPageState createState() => SplashPageState();
}

class SplashPageState extends State<SplashPage> with TickerProviderStateMixin {
  late AnimationController _logoController;
  late AnimationController _textController;
  late Animation<double> _logoSizeAnimation;
  late Animation<double> _appNameOpacityAnimation;
  late Animation<Offset> _appNameSlideAnimation;

  final AppPrefs _appPrefs = sl<AppPrefs>();

  @override
  void initState() {
    super.initState();
    _initializeAnimations();
    _startDelay();
  }

  void _initializeAnimations() {
    _logoController = AnimationController(
      duration: const Duration(milliseconds: AppConstants.logoAppearTime),
      vsync: this,
    );

    _textController = AnimationController(
      duration: const Duration(milliseconds: AppConstants.textAppearTime),
      vsync: this,
    );

    _logoSizeAnimation = TweenSequence<double>([
      TweenSequenceItem(
        tween: Tween<double>(begin: 0, end: 168.63)
            .chain(CurveTween(curve: Curves.decelerate)),
        weight: AppConstants.moveWeight,
      ),
      TweenSequenceItem(
        tween: ConstantTween<double>(168.63),
        weight: AppConstants.pauseWeight,
      ),
      TweenSequenceItem(
        tween: Tween<double>(begin: 168.63, end: 121.61)
            .chain(CurveTween(curve: Curves.decelerate)),
        weight: AppConstants.moveWeight,
      ),
    ]).animate(_logoController);

    _appNameOpacityAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _textController,
        curve: Curves.easeIn,
      ),
    );

    _appNameSlideAnimation = Tween<Offset>(
      begin: const Offset(AppConstants.zero, AppConstants.beginOffset),
      end: const Offset(AppConstants.zero, AppConstants.endOffset),
    ).animate(
      CurvedAnimation(
        parent: _textController,
        curve: Curves.easeIn,
      ),
    );

    _logoController.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        _textController.forward();
      }
    });

    Future.delayed(
      const Duration(milliseconds: AppConstants.emptyScreenTime),
      () {
        _logoController.forward();
      },
    );
  }

  Future<void> _startDelay() async {
    await Future.delayed(const Duration(seconds: AppConstants.splashDelay));
    _goNext();
  }

  _goNext() async {
    String? token = _appPrefs.getToken();
    _appPrefs.isOnboardingScreenViewed().then(
      (isOnboardingScreenViewed) {
        if (isOnboardingScreenViewed) {
          if (_appPrefs.isLoggedOut()) {
            Navigator.pushReplacementNamed(context, Routes.loginRoute);
            return;
          } else if (token != null && token.isNotEmpty) {
            context.read<UserInfoCubit>().getUserInfo();
          } else {
            Navigator.pushReplacementNamed(context, Routes.loginRoute);
          }
        } else {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (context) => const OnboardingPage(),
            ),
          );
        }
      },
    );
  }

  @override
  void dispose() {
    _logoController.dispose();
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: BlocConsumer<UserInfoCubit, UserInfoState>(
        builder: (context, state) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                AnimatedBuilder(
                  animation: _logoSizeAnimation,
                  builder: (context, child) {
                    return SizedBox(
                      width: _logoSizeAnimation.value,
                      height: _logoSizeAnimation.value,
                      child: Image.asset(ImageAssets.splashLogo),
                    );
                  },
                ),
                DefaultSizedBox.vertical(10.h),
                AnimatedBuilder(
                  animation: _appNameOpacityAnimation,
                  builder: (context, child) {
                    return SlideTransition(
                      position: _appNameSlideAnimation,
                      child: Opacity(
                        opacity: _appNameOpacityAnimation.value,
                        child: Image.asset(
                          ImageAssets.splashLogoText,
                          width: 216.72.w,
                          height: 54.06.h,
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          );
        },
        listener: (context, state) {
          if (state is UserInfoSuccess) {
            _appPrefs.clearLogoutFlag();
            UserInformation().updateUserInformation(
              id: state.userInfo.id,
              fullName: state.userInfo.fullName,
              email: state.userInfo.email,
              facultyId: state.userInfo.facultyId,
              phoneNumber: state.userInfo.phoneNumber,
              role: state.userInfo.role,
            );
            Navigator.pushReplacementNamed(context, Routes.homeRoute);
          } else if (state is UserInfoError) {
            Navigator.pushReplacementNamed(context, Routes.loginRoute);
          }
        },
      ),
    );
  }
}
