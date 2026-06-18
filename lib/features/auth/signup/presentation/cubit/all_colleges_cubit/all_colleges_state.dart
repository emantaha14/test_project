part of 'all_colleges_cubit.dart';

@immutable
sealed class AllCollegesState {}

final class AllCollegesInitial extends AllCollegesState {}

class AllCollegesSuccess extends AllCollegesState {
  final AllCollegesModel allCollegesModel;

  AllCollegesSuccess({required this.allCollegesModel});
}

class ErrorState extends AllCollegesState {
  final Failure failure;

  ErrorState({required this.failure});
}

class GetAllCollegesLoadingState extends AllCollegesState {}

class SetFacultyLoadingState extends AllCollegesState {}

class SetFacultySuccess extends AllCollegesState {
  final SetFacultyModel facultyModel;

  SetFacultySuccess({required this.facultyModel});
}
