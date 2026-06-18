import 'package:dartz/dartz.dart';
import 'package:pop_course/core/helper/error_handler/failures.dart';
import 'package:pop_course/features/auth/signup/data/models/set_faculty_model.dart';

abstract class SetFacultyRepo{
  Future<Either<Failure, SetFacultyModel>> setFaculty(String id);
}