import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:pop_course/core/helper/error_handler/failures.dart';
import 'package:pop_course/features/my_courses_section/domain/usecases/my_courses_usecase.dart';

import '../../data/models/my_courses_model.dart';

part 'my_courses_state.dart';

class MyCoursesCubit extends Cubit<MyCoursesState> {
  final MyCoursesUseCase myCoursesUseCase;

  MyCoursesCubit({required this.myCoursesUseCase}) : super(MyCoursesInitial());

  void getMyCourses() async {
    emit(MyCoursesLoadingState());
    final getMyCoursesOfFailure = await myCoursesUseCase.call();
    getMyCoursesOfFailure.fold(
      (failure) {
        emit(MyCoursesErrorState(failure: failure));
      },
      (myCourses) {
        emit(MyCoursesSuccessState(myCourses: myCourses));
      },
    );
  }
}
