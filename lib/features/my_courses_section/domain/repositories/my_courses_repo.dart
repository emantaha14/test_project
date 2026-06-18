import 'package:dartz/dartz.dart';
import 'package:pop_course/core/helper/error_handler/failures.dart';

import '../../data/models/my_courses_model.dart';

abstract class MyCoursesRepo {
  Future<Either<Failure, MyCoursesModel>> getMyCourses();
}
