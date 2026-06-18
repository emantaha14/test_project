part of 'search_all_courses_cubit.dart';

@immutable
sealed class SearchAllCoursesState {}

final class SearchAllCoursesInitial extends SearchAllCoursesState {}

final class SearchAllCoursesSuccessState extends SearchAllCoursesState {
  final AllCoursesSearchModel allCoursesSearchResponse;

  SearchAllCoursesSuccessState({required this.allCoursesSearchResponse});
}

final class SearchAllCoursesErrorState extends SearchAllCoursesState {
  final Failure failure;

  SearchAllCoursesErrorState({required this.failure});
}

final class SearchAllCoursesLoadingState extends SearchAllCoursesState {}
