import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:pop_course/features/cart_section/data/models/whats_app_model.dart';
import 'package:pop_course/features/cart_section/data/repositories/whats_app_repo_impl.dart';

import '../../../../../core/helper/error_handler/failures.dart';

part 'whats_app_state.dart';

class WhatsAppCubit extends Cubit<WhatsAppState> {
  final WhatsAppRepoImpl whatsAppRepoImpl;

  WhatsAppCubit({required this.whatsAppRepoImpl}) : super(WhatsAppInitial());

  void getWhatsAppLink() async {
    emit(WhatsAppLoadingState());
    final getWLinkOrFailure = await whatsAppRepoImpl.getWhatsAppLink();
    getWLinkOrFailure.fold(
      (failure) {
        emit(WhatsAppErrorState(failure: failure));
      },
      (response) {
        emit(WhatsAppSuccessState(whatsAppModel: response));
      },
    );
  }
}
