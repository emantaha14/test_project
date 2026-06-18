import 'package:dartz/dartz.dart';
import 'package:pop_course/core/helper/error_handler/failures.dart';

import '../../data/models/all_courses_model.dart';

abstract class AllCoursesRepo {
  Future<Either<Failure, AllCoursesModel>> getAllCourses();
}
