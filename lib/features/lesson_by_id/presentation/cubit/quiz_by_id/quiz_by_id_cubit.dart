import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:pop_course/core/helper/error_handler/failures.dart';
import 'package:pop_course/features/lesson_by_id/data/models/quiz_by_id_model.dart';
import 'package:pop_course/features/lesson_by_id/domain/usecases/quiz_by_id_usecase.dart';

part 'quiz_by_id_state.dart';

class QuizByIdCubit extends Cubit<QuizByIdState> {
  final QuizByIdUseCase quizByIdUseCase;

  QuizByIdCubit({required this.quizByIdUseCase}) : super(QuizByIdInitial());

  void getQuizById({required String quizId}) async {
    emit(QuizByIdLoadingState());
    final getQuizOrFailure = await quizByIdUseCase.call(quizId);
    getQuizOrFailure.fold(
      (failure) {
        emit(QuizByIdErrorState(failure: failure));
      },
      (response) {
        emit(QuizByIdSuccessState(quizByIdResponse: response));
      },
    );
  }
}
