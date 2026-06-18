import 'package:bloc/bloc.dart';
import 'package:pop_course/features/home/presentation/cubit/explore_courses/explore_courses_state.dart';
import 'package:pop_course/features/view_all_courses_section/domain/usecases/all_courses_search_usecase.dart';

class ExploreCoursesCubit extends Cubit<ExploreCoursesState> {
  final AllCoursesSearchUseCase allCoursesSearchUseCase;

  ExploreCoursesCubit({required this.allCoursesSearchUseCase})
      : super(ExploreCoursesInitial());

  void exploreCourses({required String allCoursesSearchQuery}) async {
    emit(ExploreCoursesLoadingState());
    final exploreCoursesOrFailure =
        await allCoursesSearchUseCase.call(allCoursesSearchQuery);
    exploreCoursesOrFailure.fold(
      (failure) {
        emit(ExploreCoursesErrorState(failure: failure));
      },
      (response) {
        emit(ExploreCoursesSuccessState(allCoursesSearchResponse: response));
      },
    );
  }

  void resetSearch() {
    emit(ExploreCoursesInitial());
  }
}
