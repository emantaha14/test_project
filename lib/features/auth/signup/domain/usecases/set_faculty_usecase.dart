import 'package:dartz/dartz.dart';
import 'package:pop_course/core/helper/error_handler/failures.dart';
import 'package:pop_course/features/auth/signup/data/models/set_faculty_model.dart';
import 'package:pop_course/features/auth/signup/domain/repositories/set_faculty_repo.dart';

class SetFacultyUseCase {
  SetFacultyRepo setFacultyRepo;

  SetFacultyUseCase({required this.setFacultyRepo});

  Future<Either<Failure, SetFacultyModel>> call(String id) async {
    return await setFacultyRepo.setFaculty(id);
  }
}
