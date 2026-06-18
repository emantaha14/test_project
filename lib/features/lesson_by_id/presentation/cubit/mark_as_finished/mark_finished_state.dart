part of 'mark_finished_cubit.dart';

abstract class MarkFinishedState {}

class MarkFinishedInitial extends MarkFinishedState {}

class MarkFinishedLoadingState extends MarkFinishedState {
  final String lessonId;

  MarkFinishedLoadingState({required this.lessonId});
}

class MarkFinishedSuccessState extends MarkFinishedState {
  final MarkFinishedModel markFinishedResponse;
  final String lessonId;

  MarkFinishedSuccessState({
    required this.markFinishedResponse,
    required this.lessonId,
  });
}

class MarkFinishedErrorState extends MarkFinishedState {
  final Failure failure;
  final String lessonId;

  MarkFinishedErrorState({
    required this.failure,
    required this.lessonId,
  });
}
