import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:pop_course/core/helper/error_handler/failures.dart';
import 'package:pop_course/features/lesson_by_id/data/models/submit_quiz_model.dart';
import 'package:pop_course/features/lesson_by_id/domain/usecases/submit_quiz_usecase.dart';

part 'submit_quiz_state.dart';

class SubmitQuizCubit extends Cubit<SubmitQuizState> {
  final SubmitQuizUseCase submitQuizUseCase;

  SubmitQuizCubit({required this.submitQuizUseCase})
      : super(SubmitQuizInitial());

  void submitQuiz(
      {required String quizId,
      required List<Map<String, String>> answers}) async {
    emit(SubmitQuizLoadingState());
    final submitQuizOrFailure = await submitQuizUseCase.call(quizId, answers);
    submitQuizOrFailure.fold(
      (failure) {
        emit(SubmitQuizErrorState(failure: failure));
      },
      (response) {
        emit(SubmitQuizSuccessState(submitQuizResponse: response));
      },
    );
  }
}
