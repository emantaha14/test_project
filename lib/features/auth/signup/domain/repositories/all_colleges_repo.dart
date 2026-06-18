import 'package:dartz/dartz.dart';
import 'package:pop_course/core/helper/error_handler/failures.dart';
import 'package:pop_course/features/auth/signup/data/models/all_colleges_model.dart';

abstract class AllCollegesRepo{
  Future<Either<Failure, AllCollegesModel>> getAllColleges();
}