import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:pop_course/core/helper/constants.dart';
import 'package:pop_course/features/auth/signup/data/models/all_colleges_model.dart';
import 'package:pop_course/features/auth/signup/data/models/set_faculty_model.dart';

import '../../../../../../core/helper/error_handler/failures.dart';
import '../../../domain/usecases/all_colleges_usecase.dart';
import '../../../domain/usecases/set_faculty_usecase.dart';

part 'all_colleges_state.dart';

class AllCollegesCubit extends Cubit<AllCollegesState> {
  AllCollegesUseCase allCollegesUseCase;
  SetFacultyUseCase setFacultyUseCase;

  AllCollegesCubit(
      {required this.allCollegesUseCase, required this.setFacultyUseCase})
      : super(AllCollegesInitial());

  void getAllColleges() async {
    emit(GetAllCollegesLoadingState());
    final collegesOrFailure = await allCollegesUseCase.call();
    collegesOrFailure.fold(
      (failure) {
        // emit(ErrorState(error: mapFailureToMessage(failure)));
      },
      (colleges) {
        emit(AllCollegesSuccess(allCollegesModel: colleges));
      },
    );
  }

  void setFaculty({required String id}) async {
    emit(SetFacultyLoadingState());
    final setFacultyOrFailure = await setFacultyUseCase.call(id);
    setFacultyOrFailure.fold(
      (failure) {
        emit(ErrorState(failure: (failure)));
      },
      (setFaculty) {
        emit(SetFacultySuccess(facultyModel: setFaculty));
      },
    );
  }
}
