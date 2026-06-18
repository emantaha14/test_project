import 'package:flutter/cupertino.dart';

import '../../../../../core/helper/error_handler/failures.dart';
import '../../../../view_all_courses_section/data/models/all_courses_search_model.dart';

@immutable
sealed class SearchMyCoursesState {}

final class SearchMyCoursesInitial extends SearchMyCoursesState {}

final class SearchMyCoursesSuccessState extends SearchMyCoursesState {
  final AllCoursesSearchModel allCoursesSearchResponse;

  SearchMyCoursesSuccessState({required this.allCoursesSearchResponse});
}

final class SearchMyCoursesErrorState extends SearchMyCoursesState {
  final Failure failure;

  SearchMyCoursesErrorState({required this.failure});
}

final class SearchMyCoursesLoadingState extends SearchMyCoursesState {}
