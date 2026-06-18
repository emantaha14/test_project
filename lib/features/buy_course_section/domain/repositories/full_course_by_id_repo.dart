import 'package:dartz/dartz.dart';
import 'package:pop_course/features/buy_course_section/data/models/full_course_by_id_model.dart';

import '../../../../core/helper/error_handler/failures.dart';

abstract class FullCourseByIdRepo {
  Future<Either<Failure, FullCourseByIdModel>> getCourseById(String id);
}
