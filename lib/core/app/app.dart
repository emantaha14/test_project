import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pop_course/features/auth/login/presentation/cubit/forgot_pass_cubit/forgot_pass_cubit.dart';
import 'package:pop_course/features/auth/signup/presentation/cubit/all_colleges_cubit/all_colleges_cubit.dart';
import 'package:pop_course/features/auth/signup/presentation/cubit/signup_cubit/signup_cubit.dart';
import 'package:pop_course/features/auth/signup/presentation/cubit/verify_email_cubit/verify_email_cubit.dart';
import 'package:pop_course/features/cart_section/presentation/cubit/add_to_cart/add_to_cart_cubit.dart';
import 'package:pop_course/features/home/presentation/cubit/edit_profile/edit_page_cubit.dart';
import 'package:pop_course/features/home/presentation/cubit/explore_courses/explore_courses_cubit.dart';
import 'package:pop_course/features/home/presentation/cubit/index_cubit.dart';
import 'package:pop_course/features/home/presentation/cubit/page_index_cubit.dart';
import 'package:pop_course/features/lesson_by_id/presentation/cubit/lesson_by_id/lesson_by_id_cubit.dart';
import 'package:pop_course/features/lesson_by_id/presentation/cubit/mark_as_finished/mark_finished_cubit.dart';
import 'package:pop_course/features/my_courses_section/presentation/cubit/my_courses_cubit.dart';
import 'package:pop_course/features/my_courses_section/presentation/cubit/search_my_courses/search_my_courses_cubit.dart';
import 'package:pop_course/features/splash/presentation/cubit/user_info_cubit.dart';
import 'package:pop_course/features/view_all_courses_section/presentation/cubit/all_courses_cubit.dart';
import 'package:pop_course/features/view_all_courses_section/presentation/cubit/popular_courses_cubit.dart';
import 'package:vdocipher_flutter/vdocipher_flutter.dart';
import '../../config/routing/routes_manager.dart';
import '../../config/theme/theme_manager.dart';
import '../../features/auth/login/presentation/cubit/login_cubit/login_cubit.dart';
import '../../features/buy_course_section/presentation/cubit/full_course_by_id_cubit.dart';
import '../../features/cart_section/presentation/cubit/cart/cart_cubit.dart';
import '../../features/cart_section/presentation/cubit/whats_app/whats_app_cubit.dart';
import '../../features/view_all_courses_section/presentation/cubit/search_all_courses/search_all_courses_cubit.dart';
import 'di.dart' as di;
import 'di.dart';

class MyApp extends StatefulWidget {
  const MyApp._internal();

  static const MyApp _instance = MyApp._internal();

  factory MyApp() => _instance;

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => IndexCubit()),
        BlocProvider(create: (context) => di.sl<LoginCubit>()),
        BlocProvider(create: (context) => di.sl<SignupCubit>()),
        BlocProvider(create: (context) => di.sl<VerifyEmailCubit>()),
        BlocProvider(create: (context) => di.sl<AllCollegesCubit>()),
        BlocProvider(create: (context) => di.sl<UserInfoCubit>()),
        BlocProvider(create: (context) => di.sl<ForgotPassCubit>()),
        BlocProvider(
          create: (context) => PageIndexCubit(),
        ),
        BlocProvider(create: (context) => di.sl<EditProfileCubit>()),
        BlocProvider(
          create: (context) => di.sl<AllCoursesCubit>()..getAllCourses(),
        ),
        BlocProvider(
          create: (context) =>
              di.sl<PopularCoursesCubit>()..getPopularCourses(),
        ),
        BlocProvider(
          create: (context) => di.sl<MyCoursesCubit>()..getMyCourses(),
        ),
        BlocProvider(
          create: (context) => sl<SearchAllCoursesCubit>(),
        ),
        BlocProvider(
          create: (context) => sl<FullCourseByIdCubit>(),
        ),
        BlocProvider(
          create: (context) => sl<LessonByIdCubit>(),
        ),
        BlocProvider(
          create: (context) => sl<MarkFinishedCubit>(),
        ),
        BlocProvider(
          create: (context) => sl<AddToCartCubit>(),
        ),
        BlocProvider(
          create: (context) => sl<CartCubit>()..getMyCart(),
        ),
        BlocProvider(
          create: (context) =>
              ExploreCoursesCubit(allCoursesSearchUseCase: sl()),
        ),
        BlocProvider(
          create: (context) =>
              SearchMyCoursesCubit(allCoursesSearchUseCase: sl()),
        ),
        BlocProvider(
          create: (context) => WhatsAppCubit(whatsAppRepoImpl: sl()),
        )
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        onGenerateRoute: RouteGenerator.getRoute,
        initialRoute: Routes.splashRoute,
        navigatorObservers: [
          VdoPlayerController.navigatorObserver('/player/(.*)')
        ],
        theme: getApplicationTheme(),
      ),
    );
  }
}
