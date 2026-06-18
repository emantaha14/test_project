import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:pop_course/core/helper/error_handler/failures.dart';
import 'package:pop_course/features/lesson_by_id/data/models/mark_finished_model.dart';
import 'package:pop_course/features/lesson_by_id/domain/usecases/mark_finished_usecase.dart';

part 'mark_finished_state.dart';

class MarkFinishedCubit extends Cubit<MarkFinishedState> {
  final MarkFinishedUseCase markFinishedUseCase;

  MarkFinishedCubit({required this.markFinishedUseCase})
      : super(MarkFinishedInitial());

  void markLessonFinished({required String lessonId}) async {
    emit(MarkFinishedLoadingState(lessonId: lessonId));

    final markFinishedOrFailure = await markFinishedUseCase.call(lessonId);
    markFinishedOrFailure.fold(
          (failure) {
        emit(MarkFinishedErrorState(
          failure: failure,
          lessonId: lessonId,
        ));
      },
          (response) {
        emit(MarkFinishedSuccessState(
          markFinishedResponse: response,
          lessonId: lessonId,
        ));
      },
    );
  }
}