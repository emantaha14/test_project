part of 'whats_app_cubit.dart';

@immutable
sealed class WhatsAppState {}

final class WhatsAppInitial extends WhatsAppState {}

final class WhatsAppSuccessState extends WhatsAppState {
  final WhatsAppModel whatsAppModel;

  WhatsAppSuccessState({required this.whatsAppModel});
}

final class WhatsAppErrorState extends WhatsAppState {
  final Failure failure;

  WhatsAppErrorState({required this.failure});
}

final class WhatsAppLoadingState extends WhatsAppState {}
