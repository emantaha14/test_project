part of 'lesson_by_id_cubit.dart';

@immutable
sealed class LessonByIdState {}

final class LessonByIdInitial extends LessonByIdState {}

final class LessonByIdSuccessState extends LessonByIdState {
  final LessonByIdModel lessonByIdResponse;

  LessonByIdSuccessState({required this.lessonByIdResponse});
}

final class LessonByIdErrorState extends LessonByIdState {
  final Failure failure;

  LessonByIdErrorState({required this.failure});
}

final class LessonByIdLoadingState extends LessonByIdState {}
