part of 'quiz_by_id_cubit.dart';

@immutable
sealed class QuizByIdState {}

final class QuizByIdInitial extends QuizByIdState {}

final class QuizByIdSuccessState extends QuizByIdState {
  final QuizByIdModel quizByIdResponse;

  QuizByIdSuccessState({required this.quizByIdResponse});
}

final class QuizByIdErrorState extends QuizByIdState {
  final Failure failure;

  QuizByIdErrorState({required this.failure});
}

final class QuizByIdLoadingState extends QuizByIdState {}
