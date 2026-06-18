import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pop_course/config/routing/routes_manager.dart';
import 'package:pop_course/config/theme/color_manager.dart';
import 'package:pop_course/core/app/app_prefs.dart';
import 'package:pop_course/core/common_widgets/default_sized_box.dart';
import 'package:pop_course/features/onboarding/presentation/pages/onboarding_page1.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import '../../../../config/constants/constants_manager.dart';
import '../../../../config/constants/strings_manager.dart';
import '../../../../config/constants/values_manager.dart';
import '../../../../core/app/di.dart';
import 'onboarding_page2.dart';
import 'onboarding_page3.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  final PageController _pageController =
      PageController(initialPage: AppConstants.zero.toInt());
  final AppPrefs _appPrefs = sl<AppPrefs>();

  final List<Widget> _pages = [
    const OnboardingPage1(),
    const OnboardingPage2(),
    const OnboardingPage3(),
  ];
  int _currentIndex = 0;


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
                colors: [
                  ColorManager.primaryMinLight,
                  ColorManager.primaryMidLight,
                  ColorManager.primaryMaxLight,
                  ColorManager.primaryMidLight,
                  ColorManager.primaryMinLight,
                ],
                stops: const [0.0, 0.3, 0.5, 0.7, 1.0],
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                DefaultSizedBox.vertical(
                  50.h,
                ),
                SizedBox(
                  height: 628.h,
                  child: PageView.builder(
                    itemCount: _pages.length,
                    controller: _pageController,
                    itemBuilder: (context, index) {
                      return _pages[index];
                    },
                    onPageChanged: (index) {
                      setState(() {
                        _currentIndex = index;
                      });
                    },
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 30.w,),
                  child: SmoothPageIndicator(
                    controller: _pageController,
                    count: _pages.length,
                    effect: ExpandingDotsEffect(
                        activeDotColor: ColorManager.white,
                        expansionFactor: AppConstants.dotExpansionFactor,
                        dotHeight: AppConstants.dotHeight.h,
                        dotColor: ColorManager.white
                            .withOpacity(AppConstants.dotColorOpacity)),
                  ),
                ),
                DefaultSizedBox.vertical(60.h),
                Center(
                  child: SizedBox(
                    width:315.w,
                    height: 75.h,
                    child: ElevatedButton(
                      onPressed: _onPressed,
                      child: Text(
                        _currentIndex == _pages.length - 1
                            ? AppStrings.getStarted
                            : AppStrings.next,
                        style: TextStyle(color: ColorManager.white),
                      ),
                    ),
                  ),
                ),
              ],
            )),
      ),
    );
  }

  _onPressed() async {
    if (_currentIndex == _pages.length - 1) {
      _appPrefs.setOnboardingScreenViewed();
      Navigator.pushReplacementNamed(context, Routes.loginRoute);
    } else {
      _pageController.nextPage(
          duration: const Duration(
              milliseconds: AppConstants.onboardingNextPageDuration),
          curve: Curves.easeInSine);
    }
  }
}
