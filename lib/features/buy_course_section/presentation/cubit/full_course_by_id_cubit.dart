import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:pop_course/core/helper/error_handler/failures.dart';
import 'package:pop_course/features/buy_course_section/data/models/full_course_by_id_model.dart';
import 'package:pop_course/features/buy_course_section/domain/usecases/popular_courses_usecase.dart';

part 'full_course_by_id_state.dart';

class FullCourseByIdCubit extends Cubit<FullCourseByIdState> {
  final FullCourseByIdUseCase fullCourseByIdUseCase;

  FullCourseByIdCubit({required this.fullCourseByIdUseCase})
      : super(FullCourseByIdInitial());

  void getFullCourseById({required String id}) async {
    emit(CourseByIdLoadingState());
    final fullCourseByIdOrFailure = await fullCourseByIdUseCase.call(id: id);
    fullCourseByIdOrFailure.fold(
      (failure) {
        emit(CourseByIdErrorState(failure: failure));
      },
      (fullCourseById) {
        emit(CourseByIDSuccessState(fullCourseByIdModel: fullCourseById));
      },
    );
  }
}
