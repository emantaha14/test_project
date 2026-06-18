part of 'edit_page_cubit.dart';

@immutable
sealed class EditPageState {}

final class EditPageInitial extends EditPageState {}

final class ChangePasswordLoadingState extends EditPageState {}

final class ChangeDataLoadingState extends EditPageState {}

final class ChangePasswordSuccess extends EditPageState {
  final ChangePassword changePasswordResponse;

  ChangePasswordSuccess({required this.changePasswordResponse});
}

class ChangePasswordError extends EditPageState {
  final Failure failure;

  ChangePasswordError({required this.failure});
}

final class ChangeDataSuccess extends EditPageState {
  final ChangeData changeDataResponse;

  ChangeDataSuccess({required this.changeDataResponse});
}

class ChangeDataError extends EditPageState {
  final Failure failure;

  ChangeDataError({required this.failure});
}
