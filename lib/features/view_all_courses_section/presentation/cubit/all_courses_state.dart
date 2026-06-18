part of 'all_courses_cubit.dart';

@immutable
sealed class AllCoursesState {}

final class AllCoursesInitial extends AllCoursesState {}

final class AllCoursesSuccessState extends AllCoursesState {
  final AllCoursesModel allCoursesModel;

  AllCoursesSuccessState({required this.allCoursesModel});
}

final class AllCoursesErrorState extends AllCoursesState {
  final Failure failure;

  AllCoursesErrorState({required this.failure});
}

final class AllCoursesLoadingState extends AllCoursesState {}
