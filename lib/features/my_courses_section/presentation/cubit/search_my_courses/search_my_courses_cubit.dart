import 'package:bloc/bloc.dart';
import 'package:pop_course/features/home/presentation/cubit/explore_courses/explore_courses_state.dart';
import 'package:pop_course/features/my_courses_section/presentation/cubit/search_my_courses/search_my_courses_state.dart';
import 'package:pop_course/features/view_all_courses_section/domain/usecases/all_courses_search_usecase.dart';

class SearchMyCoursesCubit extends Cubit<SearchMyCoursesState> {
  final AllCoursesSearchUseCase allCoursesSearchUseCase;

  SearchMyCoursesCubit({required this.allCoursesSearchUseCase})
      : super(SearchMyCoursesInitial());

  void searchMyCourses({required String allCoursesSearchQuery}) async {
    emit(SearchMyCoursesLoadingState());
    final searchMyCoursesOrFailure =
        await allCoursesSearchUseCase.call(allCoursesSearchQuery);
    searchMyCoursesOrFailure.fold(
      (failure) {
        emit(SearchMyCoursesErrorState(failure: failure));
      },
      (response) {
        emit(SearchMyCoursesSuccessState(allCoursesSearchResponse: response));
      },
    );
  }

  void resetSearch() {
    emit(SearchMyCoursesInitial());
  }
}
