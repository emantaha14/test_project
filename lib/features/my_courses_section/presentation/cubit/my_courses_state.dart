part of 'my_courses_cubit.dart';

@immutable
sealed class MyCoursesState {}

final class MyCoursesInitial extends MyCoursesState {}

final class MyCoursesSuccessState extends MyCoursesState {
  final MyCoursesModel myCourses;

  MyCoursesSuccessState({required this.myCourses});
}

final class MyCoursesErrorState extends MyCoursesState {
  final Failure failure;

  MyCoursesErrorState({required this.failure});
}

final class MyCoursesLoadingState extends MyCoursesState {}
