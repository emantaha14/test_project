import 'package:flutter/material.dart';
import 'package:pop_course/features/auth/login/presentation/pages/forgot_pass_first_page.dart';
import 'package:pop_course/features/auth/login/presentation/pages/login_page.dart';
import 'package:pop_course/features/auth/login/presentation/pages/reset_pass_page.dart';
import 'package:pop_course/features/auth/signup/presentation/pages/education_page.dart';
import 'package:pop_course/features/auth/signup/presentation/pages/signup_page.dart';
import 'package:pop_course/features/auth/signup/presentation/pages/verify_email_page.dart';
import 'package:pop_course/features/view_all_courses_section/presentation/pages/all_courses_page.dart';
import 'package:pop_course/features/home/presentation/pages/home_page.dart';
import 'package:pop_course/features/my_courses_section/presentation/pages/my_courses_page.dart';
import 'package:pop_course/features/onboarding/presentation/pages/main_onboarding_page.dart';
import 'package:pop_course/features/splash/presentation/pages/splash_page.dart';
import '../../features/home/presentation/pages/courses_page.dart';
import '../constants/strings_manager.dart';

class Routes {
  static const String splashRoute = '/';
  static const String onboardingRoute = '/onboarding';
  static const String loginRoute = '/login';
  static const String educationRoute = '/educationRoute';
  static const String signUpRoute = '/signup';
  static const String forgotPassRoute = '/forgotPass';
  static const String editProfileRoute = '/editProfile';
  static const String yourOrderRoute = '/yourOrder';
  static const String collegeYearsRoute = '/collegeYears';
  static const String yearCoursesRoute = '/yearCourses';
  static const String allCoursesRoute = '/allCourses';
  static const String myCoursesRoute = '/myCourses';
  static const String homeRoute = '/home';
  static const String coursePageRoute = '/coursePage';
}

class RouteGenerator {
  static Route<dynamic> getRoute(RouteSettings settings) {
    switch (settings.name) {
      case Routes.splashRoute:
        return MaterialPageRoute(builder: (context) => const SplashPage());
      case Routes.onboardingRoute:
        return MaterialPageRoute(builder: (_) => const OnboardingPage());
      case Routes.loginRoute:
        return MaterialPageRoute(builder: (_) => const LoginPage());
      case Routes.educationRoute:
        return MaterialPageRoute(builder: (_) => const EducationPage());
      case Routes.signUpRoute:
        return MaterialPageRoute(builder: (_) => const SignUpPage());
      case Routes.forgotPassRoute:
        return MaterialPageRoute(
            builder: (_) => const ForgotPasswordFirstPage());
      case Routes.homeRoute:
        return MaterialPageRoute(builder: (_) => const HomePage());
      case Routes.myCoursesRoute:
        return MaterialPageRoute(builder: (_) => const MyCoursesPage());
      case Routes.allCoursesRoute:
        return MaterialPageRoute(builder: (_) => const AllCoursesPage());
      default:
        return unDefinedRoute();
    }
  }

  static Route<dynamic> unDefinedRoute() {
    return MaterialPageRoute(
      builder: (_) => Scaffold(
        appBar: AppBar(
          title: const Text(AppStrings.noRouteFound),
        ),
        body: const Center(
          child: Text(AppStrings.noRouteFound),
        ),
      ),
    );
  }
}
