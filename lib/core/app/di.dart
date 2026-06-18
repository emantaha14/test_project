import 'package:get_it/get_it.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:pop_course/core/app/app_prefs.dart';
import 'package:pop_course/features/auth/login/data/data_sources/login_data_sources.dart';
import 'package:pop_course/features/auth/login/data/data_sources/forgot_pass_datasource.dart';
import 'package:pop_course/features/auth/login/data/repositories/login_repo_impl.dart';
import 'package:pop_course/features/auth/login/data/repositories/forgot_pass_repo_impl.dart';
import 'package:pop_course/features/auth/login/domain/repositories/login_repository.dart';
import 'package:pop_course/features/auth/login/domain/repositories/forgot_pass_repo.dart';
import 'package:pop_course/features/auth/login/domain/usecases/login_usecase.dart';
import 'package:pop_course/features/auth/login/presentation/cubit/forgot_pass_cubit/forgot_pass_cubit.dart';
import 'package:pop_course/features/auth/login/presentation/cubit/login_cubit/login_cubit.dart';
import 'package:pop_course/features/auth/signup/data/data_sources/all_colleges_data_sources.dart';
import 'package:pop_course/features/auth/signup/data/data_sources/resend_verify_email_data_sources.dart';
import 'package:pop_course/features/auth/signup/data/data_sources/set_faculty_data_sources.dart';
import 'package:pop_course/features/auth/signup/data/data_sources/signup_data_sources.dart';
import 'package:pop_course/features/auth/signup/data/data_sources/verify_email_data_sources.dart';
import 'package:pop_course/features/auth/signup/data/repositories/all_colleges_repo_impl.dart';
import 'package:pop_course/features/auth/signup/data/repositories/set_faculty_repo_impl.dart';
import 'package:pop_course/features/auth/signup/data/repositories/signup_repo_impl.dart';
import 'package:pop_course/features/auth/signup/data/repositories/verify_email_repo_impl.dart';
import 'package:pop_course/features/auth/signup/domain/repositories/all_colleges_repo.dart';
import 'package:pop_course/features/auth/signup/domain/repositories/set_faculty_repo.dart';
import 'package:pop_course/features/auth/signup/domain/repositories/signup_repository.dart';
import 'package:pop_course/features/auth/signup/domain/repositories/verify_email_repo.dart';
import 'package:pop_course/features/auth/signup/domain/usecases/all_colleges_usecase.dart';
import 'package:pop_course/features/auth/signup/domain/usecases/set_faculty_usecase.dart';
import 'package:pop_course/features/auth/signup/domain/usecases/signup_usecase.dart';
import 'package:pop_course/features/auth/signup/domain/usecases/verify_email_usecase.dart';
import 'package:pop_course/features/auth/signup/presentation/cubit/all_colleges_cubit/all_colleges_cubit.dart';
import 'package:pop_course/features/auth/signup/presentation/cubit/signup_cubit/signup_cubit.dart';
import 'package:pop_course/features/auth/signup/presentation/cubit/verify_email_cubit/verify_email_cubit.dart';
import 'package:pop_course/features/buy_course_section/data/datasources/full_course_by_id_data_source.dart';
import 'package:pop_course/features/buy_course_section/domain/usecases/popular_courses_usecase.dart';
import 'package:pop_course/features/buy_course_section/presentation/cubit/full_course_by_id_cubit.dart';
import 'package:pop_course/features/cart_section/data/datasources/add_to_cart_data_source.dart';
import 'package:pop_course/features/cart_section/data/datasources/cart_data_source.dart';
import 'package:pop_course/features/cart_section/data/datasources/remove_item_from_cart_data_source.dart';
import 'package:pop_course/features/cart_section/data/datasources/whatsapp_data_source.dart';
import 'package:pop_course/features/cart_section/data/repositories/add_to_cart_repo_impl.dart';
import 'package:pop_course/features/cart_section/data/repositories/cart_repo_impl.dart';
import 'package:pop_course/features/cart_section/data/repositories/remove_cart_from_cart_repo_impl.dart';
import 'package:pop_course/features/cart_section/data/repositories/whats_app_repo_impl.dart';
import 'package:pop_course/features/cart_section/domain/repositories/add_to_cart_repo.dart';
import 'package:pop_course/features/cart_section/domain/repositories/cart_repo.dart';
import 'package:pop_course/features/cart_section/domain/repositories/remove_item_from_cart_repo.dart';
import 'package:pop_course/features/cart_section/domain/usecases/add_to_cart_usecase.dart';
import 'package:pop_course/features/cart_section/domain/usecases/popular_courses_usecase.dart';
import 'package:pop_course/features/cart_section/domain/usecases/remove_item_from_cart_usecase.dart';
import 'package:pop_course/features/cart_section/presentation/cubit/add_to_cart/add_to_cart_cubit.dart';
import 'package:pop_course/features/cart_section/presentation/cubit/cart/cart_cubit.dart';
import 'package:pop_course/features/cart_section/presentation/cubit/remove_item_from_cart/remove_item_from_cart_cubit.dart';
import 'package:pop_course/features/home/data/datasources/create_order_data_source.dart';
import 'package:pop_course/features/home/data/datasources/edit_page_datasource.dart';
import 'package:pop_course/features/home/data/datasources/my_orders_data_source.dart';
import 'package:pop_course/features/home/data/repositories/create_order_repo_impl.dart';
import 'package:pop_course/features/home/data/repositories/edit_profile_repo_impl.dart';
import 'package:pop_course/features/home/data/repositories/my_orders_repo_impl.dart';
import 'package:pop_course/features/home/domain/repositories/create_order_repo.dart';
import 'package:pop_course/features/home/domain/repositories/edit_profile_repo.dart';
import 'package:pop_course/features/home/domain/repositories/my_orders_repo.dart';
import 'package:pop_course/features/home/domain/usecases/create_order_usecase.dart';
import 'package:pop_course/features/home/domain/usecases/edit_profile_usecase.dart';
import 'package:pop_course/features/home/domain/usecases/my_orders_usecase.dart';
import 'package:pop_course/features/home/presentation/cubit/create_order/create_order_cubit.dart';
import 'package:pop_course/features/home/presentation/cubit/edit_profile/edit_page_cubit.dart';
import 'package:pop_course/features/home/presentation/cubit/my_orders/my_orders_cubit.dart';
import 'package:pop_course/features/lesson_by_id/data/data_sources/lesson_by_id_data_source.dart';
import 'package:pop_course/features/lesson_by_id/data/data_sources/mark_finished_data_source.dart';
import 'package:pop_course/features/lesson_by_id/data/data_sources/quiz_by_id_data_source.dart';
import 'package:pop_course/features/lesson_by_id/data/data_sources/submit_quiz_data_source.dart';
import 'package:pop_course/features/lesson_by_id/data/repositories/lesson_by_id_repo_impl.dart';
import 'package:pop_course/features/lesson_by_id/data/repositories/mark_finished_repo_impl.dart';
import 'package:pop_course/features/lesson_by_id/data/repositories/quiz_by_id_repo_impl.dart';
import 'package:pop_course/features/lesson_by_id/data/repositories/submit_quiz_repo_impl.dart';
import 'package:pop_course/features/lesson_by_id/domain/repositories/lesson_by_id_repo.dart';
import 'package:pop_course/features/lesson_by_id/domain/repositories/mark_finished_repo.dart';
import 'package:pop_course/features/lesson_by_id/domain/repositories/quiz_by_id_repo.dart';
import 'package:pop_course/features/lesson_by_id/domain/repositories/submit_quiz_repo.dart';
import 'package:pop_course/features/lesson_by_id/domain/usecases/lesson_by_id_usecase.dart';
import 'package:pop_course/features/lesson_by_id/domain/usecases/mark_finished_usecase.dart';
import 'package:pop_course/features/lesson_by_id/domain/usecases/quiz_by_id_usecase.dart';
import 'package:pop_course/features/lesson_by_id/domain/usecases/submit_quiz_usecase.dart';
import 'package:pop_course/features/lesson_by_id/presentation/cubit/lesson_by_id/lesson_by_id_cubit.dart';
import 'package:pop_course/features/lesson_by_id/presentation/cubit/mark_as_finished/mark_finished_cubit.dart';
import 'package:pop_course/features/lesson_by_id/presentation/cubit/quiz_by_id/quiz_by_id_cubit.dart';
import 'package:pop_course/features/lesson_by_id/presentation/cubit/submit_quiz/submit_quiz_cubit.dart';
import 'package:pop_course/features/my_courses_section/data/datasources/my_courses_datasource.dart';
import 'package:pop_course/features/my_courses_section/data/repositories/my_courses_repo_impl.dart';
import 'package:pop_course/features/my_courses_section/domain/usecases/my_courses_usecase.dart';
import 'package:pop_course/features/my_courses_section/presentation/cubit/my_courses_cubit.dart';
import 'package:pop_course/features/splash/data/data_sources/user_info_data_sources.dart';
import 'package:pop_course/features/splash/data/repositories/user_info_repo_impl.dart';
import 'package:pop_course/features/splash/domain/repositories/user_info_repo.dart';
import 'package:pop_course/features/splash/domain/usecases/user_info_usecase.dart';
import 'package:pop_course/features/splash/presentation/cubit/user_info_cubit.dart';
import 'package:pop_course/features/view_all_courses_section/data/datasources/all_courses_datasource.dart';
import 'package:pop_course/features/view_all_courses_section/data/datasources/all_courses_search_data_source.dart';
import 'package:pop_course/features/view_all_courses_section/data/datasources/popular_courses_datasource.dart';
import 'package:pop_course/features/view_all_courses_section/data/repositories/all_courses_repo_impl.dart';
import 'package:pop_course/features/view_all_courses_section/data/repositories/all_courses_search_repo_impl.dart';
import 'package:pop_course/features/view_all_courses_section/data/repositories/popular_courses_repo_impl.dart';
import 'package:pop_course/features/view_all_courses_section/domain/repositories/all_courses_repo.dart';
import 'package:pop_course/features/view_all_courses_section/domain/repositories/all_courses_search_repo.dart';
import 'package:pop_course/features/view_all_courses_section/domain/repositories/popular_courses_repo.dart';
import 'package:pop_course/features/view_all_courses_section/domain/usecases/all_courses_search_usecase.dart';
import 'package:pop_course/features/view_all_courses_section/domain/usecases/all_courses_usecase.dart';
import 'package:pop_course/features/view_all_courses_section/domain/usecases/popular_courses_usecase.dart';
import 'package:pop_course/features/view_all_courses_section/presentation/cubit/all_courses_cubit.dart';
import 'package:pop_course/features/view_all_courses_section/presentation/cubit/popular_courses_cubit.dart';
import 'package:pop_course/features/view_all_courses_section/presentation/cubit/search_all_courses/search_all_courses_cubit.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../features/auth/login/domain/usecases/forgot_pass_usecase.dart';
import '../../features/buy_course_section/data/repositories/full_course_by_id_repo.dart';
import '../../features/buy_course_section/domain/repositories/full_course_by_id_repo.dart';
import '../../features/my_courses_section/domain/repositories/my_courses_repo.dart';
import '../helper/network/network_info.dart';

final sl = GetIt.instance;

Future<void> init() async {
  SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
  sl.registerLazySingleton<SharedPreferences>(() => sharedPreferences);

  sl.registerLazySingleton<AppPrefs>(
    () => AppPrefs(sl()),
  );

  sl.registerFactory(
    () => LoginCubit(loginUseCase: sl()),
  );

  sl.registerFactory(
    () => SignupCubit(signupUseCase: sl()),
  );

  sl.registerFactory(
    () => VerifyEmailCubit(
        verifyEmailUseCase: sl(), resendVerifyEmailUseCase: sl()),
  );

  sl.registerFactory(
    () => AllCollegesCubit(allCollegesUseCase: sl(), setFacultyUseCase: sl()),
  );

  sl.registerFactory(
    () => UserInfoCubit(userInfoUseCase: sl()),
  );

  sl.registerFactory(
    () => ForgotPassCubit(
        requestResetPassUseCase: sl(),
        verifyResetPassUseCase: sl(),
        confirmResetPassUseCase: sl()),
  );

  sl.registerFactory(
    () =>
        EditProfileCubit(changePasswordUseCase: sl(), changeDataUseCase: sl()),
  );
  sl.registerFactory(
    () => MyCoursesCubit(myCoursesUseCase: sl()),
  );
  sl.registerFactory(
    () => AllCoursesCubit(allCoursesUseCase: sl()),
  );
  sl.registerFactory(
    () => PopularCoursesCubit(popularCoursesUseCase: sl()),
  );
  sl.registerFactory(
    () => FullCourseByIdCubit(fullCourseByIdUseCase: sl()),
  );
  sl.registerFactory(
    () => CartCubit(cartUseCase: sl()),
  );
  sl.registerFactory(
    () => LessonByIdCubit(lessonByIdUseCase: sl()),
  );
  sl.registerFactory(
    () => MarkFinishedCubit(markFinishedUseCase: sl()),
  );
  sl.registerFactory(
    () => AddToCartCubit(addToCartUseCase: sl()),
  );
  sl.registerFactory(
    () => RemoveItemFromCartCubit(removeItemFromCartUsCase: sl()),
  );
  sl.registerFactory(
    () => MyOrdersCubit(myOrdersUseCase: sl()),
  );
  sl.registerFactory(
    () => CreateOrderCubit(createOrderUseCase: sl()),
  );
  sl.registerFactory(
    () => QuizByIdCubit(quizByIdUseCase: sl()),
  );
  sl.registerFactory(
    () => SubmitQuizCubit(submitQuizUseCase: sl()),
  );
  sl.registerFactory(
    () => SearchAllCoursesCubit(allCoursesSearchUseCase: sl()),
  );

  //usecase
  sl.registerLazySingleton(
    () => LoginUseCase(loginRepository: sl()),
  );
  sl.registerLazySingleton(
    () => SignupUseCase(signupRepository: sl()),
  );
  sl.registerLazySingleton(
    () => VerifyEmailUseCase(verifyEmailRepo: sl()),
  );
  sl.registerLazySingleton(
    () => ResendVerifyEmailUseCase(resendVerifyEmailRepo: sl()),
  );

  sl.registerLazySingleton(
    () => AllCollegesUseCase(allCollegesRepo: sl()),
  );
  sl.registerLazySingleton(
    () => SetFacultyUseCase(setFacultyRepo: sl()),
  );

  sl.registerLazySingleton(
    () => UserInfoUseCase(userInfoRepo: sl()),
  );

  sl.registerLazySingleton(
    () => RequestResetPassUseCase(requestResetPassRepo: sl()),
  );

  sl.registerLazySingleton(
    () => VerifyResetPassUseCase(verifyResetPassRepo: sl()),
  );

  sl.registerLazySingleton(
    () => ConfirmResetPassUseCase(confirmResetPassRepo: sl()),
  );

  sl.registerLazySingleton(
    () => ChangePasswordUseCase(changePasswordRepo: sl()),
  );

  sl.registerLazySingleton(
    () => ChangeDataUseCase(changeDataRepo: sl()),
  );
  sl.registerLazySingleton(
    () => MyCoursesUseCase(myCoursesRepo: sl()),
  );
  sl.registerLazySingleton(
    () => AllCoursesUseCase(allCoursesRepo: sl()),
  );
  sl.registerLazySingleton(
    () => PopularCoursesUseCase(popularCoursesRepo: sl()),
  );
  sl.registerLazySingleton(
    () => FullCourseByIdUseCase(fullCourseByIdRepo: sl()),
  );
  sl.registerLazySingleton(
    () => CartUseCase(cartRepo: sl()),
  );
  sl.registerLazySingleton(
    () => LessonByIdUseCase(lessonByIdRepo: sl()),
  );
  sl.registerLazySingleton(
    () => MarkFinishedUseCase(markFinishedRepo: sl()),
  );
  sl.registerLazySingleton(
    () => AddToCartUseCase(addToCartRepo: sl()),
  );
  sl.registerLazySingleton(
    () => RemoveItemFromCartUsCase(removeItemFromCartRepo: sl()),
  );
  sl.registerLazySingleton(
    () => MyOrdersUseCase(myOrdersRepo: sl()),
  );
  sl.registerLazySingleton(
    () => CreateOrderUseCase(createOrderRepo: sl()),
  );
  sl.registerLazySingleton(
    () => QuizByIdUseCase(quizByIdRepo: sl()),
  );
  sl.registerLazySingleton(
    () => SubmitQuizUseCase(submitQuizRepo: sl()),
  );
  sl.registerLazySingleton(
    () => AllCoursesSearchUseCase(allCoursesSearchRepo: sl()),
  );
  //repositories
  sl.registerLazySingleton<LoginRepository>(
    () => LoginRepoImpl(loginRemoteDataSources: sl(),),
  );
  sl.registerLazySingleton<SignupRepository>(
    () => SignupRepoImpl(signupDataRemoteSources: sl(), networkInfo: sl()),
  );
  sl.registerLazySingleton<VerifyEmailRepo>(
    () => VerifyEmailRepoImpl(verifyEmailDataSources: sl(), networkInfo: sl()),
  );
  sl.registerLazySingleton<ResendVerifyEmailRepo>(
    () => ResendVerifyRepoImpl(
        resendVerifyEmailDataSources: sl(), networkInfo: sl()),
  );

  sl.registerLazySingleton<AllCollegesRepo>(
    () => AllCollegesRepoImpl(allCollegesDataSources: sl(), networkInfo: sl()),
  );
  sl.registerLazySingleton<SetFacultyRepo>(
    () => SetFacultyRepoImpl(setFacultyDataSources: sl(), networkInfo: sl()),
  );
  sl.registerLazySingleton<UserInfoRepo>(
    () => UserInfoRepoImpl(userInfoDataSources: sl(), networkInfo: sl()),
  );

  sl.registerLazySingleton<RequestResetPassRepo>(
    () => RequestResetPassRepoImpl(
        requestResetPassRemoteDataSources: sl(), networkInfo: sl()),
  );

  sl.registerLazySingleton<VerifyResetPassRepo>(
    () => VerifyResetPassRepoImpl(
        verifyResetPassRemoteDataSource: sl(), networkInfo: sl()),
  );

  sl.registerLazySingleton<ConfirmResetPassRepo>(
    () => ConfirmResetPassRepoImpl(
        confirmResetPassDataSource: sl(), networkInfo: sl()),
  );

  sl.registerLazySingleton<ChangePasswordRepo>(
    () => ChangePasswordRepoImpl(
        changePasswordDataSource: sl(), networkInfo: sl()),
  );

  sl.registerLazySingleton<ChangeDataRepo>(
    () => ChangeDataRepoImpl(changeDataDataSource: sl(), networkInfo: sl()),
  );
  sl.registerLazySingleton<MyCoursesRepo>(
    () => MyCoursesRepoImpl(myCoursesDatasource: sl(), networkInfo: sl()),
  );
  sl.registerLazySingleton<AllCoursesRepo>(
    () => AllCoursesRepoImpl(allCoursesDataSource: sl(), networkInfo: sl()),
  );
  sl.registerLazySingleton<PopularCoursesRepo>(
    () => PopularCoursesRepoImpl(
        popularCoursesDataSource: sl(), networkInfo: sl()),
  );
  sl.registerLazySingleton<FullCourseByIdRepo>(
    () => FullCourseByIdRepoImpl(
        fullCourseByIdDataSource: sl(), networkInfo: sl()),
  );
  sl.registerLazySingleton<CartRepo>(
    () => CartRepoImpl(cartDataSource: sl(), networkInfo: sl()),
  );
  sl.registerLazySingleton<LessonByIdRepo>(
    () => LessonByIdRepoImpl(lessonByIdDataSource: sl(), networkInfo: sl()),
  );
  sl.registerLazySingleton<MarkFinishedRepo>(
    () => MarkFinishedRepoImpl(markFinishedDataSource: sl(), networkInfo: sl()),
  );
  sl.registerLazySingleton<AddToCartRepo>(
    () => AddToCartRepoImpl(addToCartDataSource: sl(), networkInfo: sl()),
  );
  sl.registerLazySingleton<RemoveItemFromCartRepo>(
    () => RemoveCartFromCartRepoImpl(
        removeItemFromCartDataSource: sl(), networkInfo: sl()),
  );
  sl.registerLazySingleton<MyOrdersRepo>(
    () => MyOrdersRepoImpl(myOrdersDataSource: sl(), networkInfo: sl()),
  );
  sl.registerLazySingleton<CreateOrderRepo>(
    () => CreateOrderRepoImpl(createOrderDataSource: sl(), networkInfo: sl()),
  );
  sl.registerLazySingleton<QuizByIdRepo>(
    () => QuizByIdRepoImpl(quizByIdDataSource: sl(), networkInfo: sl()),
  );
  sl.registerLazySingleton<SubmitQuizRepo>(
    () => SubmitQuizRepoImpl(submitQuizDataSource: sl(), networkInfo: sl()),
  );
  sl.registerLazySingleton<AllCoursesSearchRepo>(
    () => AllCoursesSearchRepoImpl(
        allCoursesSearchDataSource: sl(), networkInfo: sl()),
  );
  sl.registerLazySingleton<WhatsAppRepoImpl>(
    () => WhatsAppRepoImpl(whatsappDataSource: sl(), networkInfo: sl()),
  );
  //datasources
  sl.registerLazySingleton<LoginRemoteDataSources>(
      () => LoginDataSourcesImpl());
  sl.registerLazySingleton<SignupDataRemoteSources>(
    () => SignupRemoteDataSourcesImpl(),
  );
  sl.registerLazySingleton<VerifyEmailDataSources>(
    () => VerifyEmailDataSourcesImpl(),
  );
  sl.registerLazySingleton<ResendVerifyEmailDataSources>(
    () => ResendVerifyEmailDataSourcesImpl(),
  );
  sl.registerLazySingleton<AllCollegesDataSources>(
    () => AllCollegesDataSourcesImpl(),
  );
  sl.registerLazySingleton<SetFacultyDataSources>(
    () => SetFacultyDataSourcesImpl(),
  );
  sl.registerLazySingleton<UserInfoDataSources>(
    () => UserInfoDataSourcesImpl(),
  );
  sl.registerLazySingleton<RequestResetPassRemoteDataSource>(
    () => RequestResetPasswordDataSourceImpl(),
  );

  sl.registerLazySingleton<VerifyResetPassRemoteDataSource>(
    () => VerifyResetPassRemoteDataSourceImpl(),
  );

  sl.registerLazySingleton<ConfirmResetPassDataSource>(
    () => ConfirmResetPassDataSourceImpl(),
  );

  sl.registerLazySingleton<ChangePasswordDataSource>(
    () => ChangePasswordDataSourceImpl(),
  );
  sl.registerLazySingleton<MyCoursesDatasource>(
    () => MyCoursesDataSourceImpl(),
  );
  sl.registerLazySingleton<ChangeDataDataSource>(
    () => ChangeDataDataSourceImpl(),
  );
  sl.registerLazySingleton<AllCoursesDataSource>(
    () => AllCoursesDataSourceImpl(),
  );
  sl.registerLazySingleton<PopularCoursesDataSource>(
    () => PopularCoursesDataSourceImpl(),
  );
  sl.registerLazySingleton<FullCourseByIdDataSource>(
    () => FullCourseByIdDataSourceImpl(),
  );
  sl.registerLazySingleton<CartDataSource>(
    () => CartDataSourceImpl(),
  );
  sl.registerLazySingleton<LessonByIdDataSource>(
    () => LessonByIdDataSourceImpl(),
  );
  sl.registerLazySingleton<MarkFinishedDataSource>(
    () => MarkFinishedDataSourceImpl(),
  );
  sl.registerLazySingleton<AddToCartDataSource>(
    () => AddToCartDataSourceImpl(),
  );
  sl.registerLazySingleton<RemoveItemFromCartDataSource>(
    () => RemoveItemFromCartDataSourceImpl(),
  );
  sl.registerLazySingleton<MyOrdersDataSource>(
    () => MyOrdersDataSourceImpl(),
  );
  sl.registerLazySingleton<CreateOrderDataSource>(
    () => CreateOrderDataSourceImpl(),
  );
  sl.registerLazySingleton<QuizByIdDataSource>(
    () => QuizByIdDataSourceImpl(),
  );
  sl.registerLazySingleton<SubmitQuizDataSource>(
    () => SubmitQuizDataSourceImpl(),
  );
  sl.registerLazySingleton<AllCoursesSearchDataSource>(
    () => AllCoursesSearchDataSourceImpl(),
  );
  sl.registerLazySingleton<WhatsappDataSource>(
    () => WhatsappDataSourceImpl(),
  );
  sl.registerLazySingleton<NetworkInfo>(() => NetworkInfoImpl(sl()));
  sl.registerLazySingleton(() => InternetConnectionChecker.createInstance());
}
