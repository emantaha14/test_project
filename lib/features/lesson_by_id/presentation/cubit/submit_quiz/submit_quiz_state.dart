part of 'submit_quiz_cubit.dart';

@immutable
sealed class SubmitQuizState {}

final class SubmitQuizInitial extends SubmitQuizState {}

final class SubmitQuizSuccessState extends SubmitQuizState {
  final SubmitQuizModel submitQuizResponse;

  SubmitQuizSuccessState({required this.submitQuizResponse});
}

final class SubmitQuizErrorState extends SubmitQuizState {
  final Failure failure;

  SubmitQuizErrorState({required this.failure});
}

final class SubmitQuizLoadingState extends SubmitQuizState {}
