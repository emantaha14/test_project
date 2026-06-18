import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:pop_course/features/view_all_courses_section/data/models/all_courses_search_model.dart';
import 'package:pop_course/features/view_all_courses_section/domain/usecases/all_courses_search_usecase.dart';

import '../../../../../core/helper/error_handler/failures.dart';

part 'search_all_courses_state.dart';

class SearchAllCoursesCubit extends Cubit<SearchAllCoursesState> {
  final AllCoursesSearchUseCase allCoursesSearchUseCase;

  SearchAllCoursesCubit({required this.allCoursesSearchUseCase})
      : super(SearchAllCoursesInitial());

  void searchAllCourses({required String allCoursesSearchQuery}) async {
    emit(SearchAllCoursesLoadingState());
    final searchAllCoursesOrFailure =
        await allCoursesSearchUseCase.call(allCoursesSearchQuery);
    searchAllCoursesOrFailure.fold(
      (failure) {
        emit(SearchAllCoursesErrorState(failure: failure));
      },
      (response) {
        emit(SearchAllCoursesSuccessState(allCoursesSearchResponse: response));
      },
    );
  }

  void resetSearch() {
    emit(SearchAllCoursesInitial());
  }
}
