import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:pop_course/features/view_all_courses_section/data/models/all_courses_model.dart';
import 'package:pop_course/features/view_all_courses_section/domain/usecases/all_courses_usecase.dart';

import '../../../../core/helper/error_handler/failures.dart';

part 'all_courses_state.dart';

class AllCoursesCubit extends Cubit<AllCoursesState> {
  final AllCoursesUseCase allCoursesUseCase;

  AllCoursesCubit({required this.allCoursesUseCase})
      : super(AllCoursesInitial());

  void getAllCourses() async {
    emit(AllCoursesLoadingState());
    final allCoursesOrFailure = await allCoursesUseCase.call();
    allCoursesOrFailure.fold(
      (failure) {
        emit(AllCoursesErrorState(failure: failure));
      },
      (allCourses) {
        emit(AllCoursesSuccessState(allCoursesModel: allCourses));
      },
    );
  }
}
