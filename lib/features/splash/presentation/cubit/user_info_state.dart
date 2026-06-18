part of 'user_info_cubit.dart';

@immutable
sealed class UserInfoState {}

final class UserInfoInitial extends UserInfoState {}

final class UserInfoSuccess extends UserInfoState {
  final UserInfo userInfo;

  UserInfoSuccess({required this.userInfo});
}

final class UserInfoError extends UserInfoState {
  final Failure failure;

  UserInfoError({required this.failure});
}

final class UserInfoLoading extends UserInfoState {}
