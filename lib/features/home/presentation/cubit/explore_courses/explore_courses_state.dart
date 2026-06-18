import 'package:flutter/cupertino.dart';

import '../../../../../core/helper/error_handler/failures.dart';
import '../../../../view_all_courses_section/data/models/all_courses_search_model.dart';


@immutable
sealed class ExploreCoursesState {}

final class ExploreCoursesInitial extends ExploreCoursesState {}

final class ExploreCoursesSuccessState extends ExploreCoursesState {
  final AllCoursesSearchModel allCoursesSearchResponse;

  ExploreCoursesSuccessState({required this.allCoursesSearchResponse});
}

final class ExploreCoursesErrorState extends ExploreCoursesState {
  final Failure failure;

  ExploreCoursesErrorState({required this.failure});
}

final class ExploreCoursesLoadingState extends ExploreCoursesState {}
