import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

import '../../../../core/helper/error_handler/failures.dart';
import '../../data/models/popular_courses_model.dart';
import '../../domain/usecases/popular_courses_usecase.dart';

part 'popular_courses_state.dart';

class PopularCoursesCubit extends Cubit<PopularCoursesState> {
  final PopularCoursesUseCase popularCoursesUseCase;

  PopularCoursesCubit({required this.popularCoursesUseCase})
      : super(PopularCoursesInitial());

  void getPopularCourses() async {
    emit(PopularCoursesLoadingState());
    final popularCoursesOrFailure = await popularCoursesUseCase.call();
    popularCoursesOrFailure.fold(
      (failure) {
        emit(PopularCoursesErrorState(failure: failure));
      },
      (popularCourses) {
        emit(PopularCoursesSuccessState(popularCoursesModel: popularCourses));
      },
    );
  }
}
