part of 'popular_courses_cubit.dart';

@immutable
sealed class PopularCoursesState {}

final class PopularCoursesInitial extends PopularCoursesState {}

final class PopularCoursesSuccessState extends PopularCoursesState {
  final PopularCoursesModel popularCoursesModel;

  PopularCoursesSuccessState({required this.popularCoursesModel});
}

final class PopularCoursesErrorState extends PopularCoursesState {
  final Failure failure;

  PopularCoursesErrorState({required this.failure});
}

final class PopularCoursesLoadingState extends PopularCoursesState {}
