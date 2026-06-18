part of 'full_course_by_id_cubit.dart';

@immutable
sealed class FullCourseByIdState {}

final class FullCourseByIdInitial extends FullCourseByIdState {}

final class CourseByIDSuccessState extends FullCourseByIdState {
  final FullCourseByIdModel fullCourseByIdModel;

  CourseByIDSuccessState({required this.fullCourseByIdModel});
}

final class CourseByIdErrorState extends FullCourseByIdState {
  final Failure failure;

  CourseByIdErrorState({required this.failure});
}

final class CourseByIdLoadingState extends FullCourseByIdState {}
