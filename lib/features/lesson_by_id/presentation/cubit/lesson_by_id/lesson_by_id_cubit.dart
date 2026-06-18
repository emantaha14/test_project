import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:pop_course/core/helper/error_handler/failures.dart';
import 'package:pop_course/features/lesson_by_id/data/models/lesson_by_id_model.dart';
import 'package:pop_course/features/lesson_by_id/domain/usecases/lesson_by_id_usecase.dart';

part 'lesson_by_id_state.dart';

class LessonByIdCubit extends Cubit<LessonByIdState> {
  final LessonByIdUseCase lessonByIdUseCase;

  LessonByIdCubit({required this.lessonByIdUseCase})
      : super(LessonByIdInitial());

  void getLessonById({required String lessonId}) async {
    emit(LessonByIdLoadingState());
    final getLessonByIdOrFailure = await lessonByIdUseCase.call(lessonId);
    getLessonByIdOrFailure.fold(
      (failure) {
        emit(LessonByIdErrorState(failure: failure));
      },
      (response) {
        emit(LessonByIdSuccessState(lessonByIdResponse: response));
      },
    );
  }
}
